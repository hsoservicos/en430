<?php
// Executor próprio de migrations SQL — proposta para o projeto enfermagem (D2, opção C).
// Uso: php migrar.php <diretório> up | down [n] | status | check
declare(strict_types=1);

[$_, $dir, $cmd] = $argv + [null, null, 'status'];
$n = (int)($argv[3] ?? 1);
$pdo = new PDO(sprintf('pgsql:host=%s;port=%s;dbname=%s', getenv('PGHOST'), getenv('PGPORT'), getenv('PGDATABASE')),
    getenv('PGUSER'), getenv('PGPASSWORD'), [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
$pdo->exec('create table if not exists schema_migrations (versao text primary key, aplicada_em timestamptz not null default now())');

$arquivos = [];
foreach (glob($dir . '/*.up.sql') as $up) {
    $versao = basename($up, '.up.sql');
    $arquivos[$versao] = ['up' => $up, 'down' => $dir . '/' . $versao . '.down.sql'];
}
ksort($arquivos);
$aplicadas = $pdo->query('select versao from schema_migrations order by versao')->fetchAll(PDO::FETCH_COLUMN);
$pendentes = array_values(array_diff(array_keys($arquivos), $aplicadas));

$rodar = function (string $arquivo, string $versao, bool $sobe) use ($pdo): void {
    $pdo->beginTransaction();                       // o DDL do PostgreSQL é transacional
    try {
        $pdo->exec(file_get_contents($arquivo));
        $sobe
            ? $pdo->prepare('insert into schema_migrations (versao) values (?)')->execute([$versao])
            : $pdo->prepare('delete from schema_migrations where versao = ?')->execute([$versao]);
        $pdo->commit();
    } catch (Throwable $e) {
        $pdo->rollBack();
        fwrite(STDERR, "FALHOU $versao: {$e->getMessage()}\n");
        exit(1);
    }
};

switch ($cmd) {
    case 'up':
        foreach ($pendentes as $v) { $rodar($arquivos[$v]['up'], $v, true); echo "up   $v\n"; }
        break;
    case 'down':
        foreach (array_slice(array_reverse($aplicadas), 0, $n) as $v) {
            if (!is_file($arquivos[$v]['down'] ?? '')) { fwrite(STDERR, "sem .down.sql para $v\n"); exit(1); }
            $rodar($arquivos[$v]['down'], $v, false); echo "down $v\n";
        }
        break;
    case 'check':                                   // para o pipeline: falha se houver migration pendente
        echo count($pendentes) ? 'PENDENTES: ' . implode(', ', $pendentes) . "\n" : "em dia\n";
        exit(count($pendentes) ? 1 : 0);
    default:
        foreach ($arquivos as $v => $_) echo (in_array($v, $aplicadas, true) ? '[x] ' : '[ ] ') . "$v\n";
}
