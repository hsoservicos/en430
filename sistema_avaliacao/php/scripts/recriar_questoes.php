<?php
/**
 * recriar_questoes.php — LEGADO: recria a tabela com 2.803 registros
 *
 * ⚠️ Não use em instalação nova. O banco canônico tem 495 questões
 * (scripts/migrate.php, executado pelo entrypoint). Este script multiplica os
 * mesmos 495 enunciados por 5 a 7 prefixos textuais (PREFIXOS_ENUNCIADO_LEGADO):
 * não cria questões novas. Também apaga a tabela 'questoes' e muda os IDs, o que
 * invalida o histórico de avaliações já gravado.
 *
 * Mantido só para reproduzir o banco de produção antigo.
 * Uso: php scripts/recriar_questoes.php --confirmar-legado
 */

$startTime = microtime(true);

require_once __DIR__ . '/../config.php';

if (!in_array('--confirmar-legado', $argv ?? [], true)) {
    fwrite(STDERR, "recriar_questoes.php é LEGADO: gera 2.803 cópias com prefixo dos 495 enunciados,\n"
        . "apaga a tabela 'questoes' e invalida o histórico de avaliações.\n"
        . "O banco canônico (495) é criado por scripts/migrate.php.\n"
        . "Para executar mesmo assim: php scripts/recriar_questoes.php --confirmar-legado\n");
    exit(1);
}
require_once __DIR__ . '/../db.php';

echo "========================================\n";
echo "  🔄 RECRIAR QUESTÕES — LEGADO (2.803 registros, 495 enunciados)\n";
echo "========================================\n\n";

$db = getDB();
$db->exec("DROP TABLE IF EXISTS questoes");
echo "   ✅ Tabela 'questoes' removida\n";

// Recriar tabela
$db->exec("
    CREATE TABLE questoes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        modulo INTEGER NOT NULL CHECK(modulo BETWEEN 1 AND 10),
        dificuldade TEXT NOT NULL DEFAULT 'Médio' CHECK(dificuldade IN ('Fácil','Médio','Difícil')),
        texto TEXT NOT NULL,
        opcao_a TEXT NOT NULL,
        opcao_b TEXT NOT NULL,
        opcao_c TEXT NOT NULL,
        opcao_d TEXT NOT NULL,
        resposta TEXT NOT NULL CHECK(resposta IN ('A','B','C','D'))
    );
    CREATE INDEX IF NOT EXISTS idx_questoes_modulo ON questoes(modulo);
");
echo "   ✅ Tabela recriada\n\n";

$prefixos = array_merge([""], PREFIXOS_ENUNCIADO_LEGADO);

// Carregar dados das questões diretamente
require_once __DIR__ . '/questions_data.php';

// Vamos usar os arrays com prefixos para multiplicar

$modulosQuestoes = [
    1 => $questoesModulo1,
    2 => $questoesModulo2,
    3 => $questoesModulo3,
    4 => $questoesModulo4,
    5 => $questoesModulo5,
    6 => $questoesModulo6,
    7 => $questoesModulo7,
    8 => $questoesModulo8,
    9 => $questoesModulo9,
    10 => $questoesModulo10,
];

$stmt = $db->prepare("
    INSERT INTO questoes (modulo, dificuldade, texto, opcao_a, opcao_b, opcao_c, opcao_d, resposta) 
    VALUES (?, ?, ?, ?, ?, ?, ?, ?)
");

$totalInseridas = 0;
$distribuicao = ['Fácil' => 0, 'Médio' => 0, 'Difícil' => 0];
$porModulo = [];

// Ciclos variáveis por módulo para balancear ~250 questões cada
// Módulo 1 tem mais base, então mantém 5 ciclos
$ciclosPorModulo = [
    1 => 5,   // 102 base × 5 = 510
    2 => 5,   // 50  base × 5 = 250
    3 => 5,   // 50  base × 5 = 250
    4 => 6,   // 43  base × 6 = 258
    5 => 6,   // 43  base × 6 = 258
    6 => 6,   // 44  base × 6 = 264
    7 => 6,   // 45  base × 6 = 270
    8 => 6,   // 40  base × 6 = 240
    9 => 6,   // 43  base × 6 = 258
    10 => 7,  // 35  base × 7 = 245
];

$db->beginTransaction();

foreach ($modulosQuestoes as $modulo => $questoes) {
    $countModulo = 0;
    $ciclos = $ciclosPorModulo[$modulo] ?? 5;
    
    for ($ciclo = 0; $ciclo < $ciclos; $ciclo++) {
        $prefixo = $prefixos[$ciclo % count($prefixos)];
        
        foreach ($questoes as $q) {
            $dificuldade = $q[0];
            $texto = $prefixo ? $prefixo . lcfirst($q[1]) : $q[1];
            $opA = $q[2];
            $opB = $q[3];
            $opC = $q[4];
            $opD = $q[5];
            $resposta = $q[6];
            
            $stmt->execute([$modulo, $dificuldade, $texto, $opA, $opB, $opC, $opD, $resposta]);
            $totalInseridas++;
            $distribuicao[$dificuldade]++;
            $countModulo++;
        }
    }
    
    $porModulo[$modulo] = $countModulo;
    echo "   Módulo {$modulo}: {$countModulo} questões\n";
}

$db->commit();

$tempo = round(microtime(true) - $startTime, 2);

echo "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n";
echo "  ✅ RECRIAÇÃO CONCLUÍDA!\n";
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n\n";
echo "  📊 Total: {$totalInseridas} questões\n\n";
echo "  📊 Por dificuldade:\n";
foreach (['Fácil', 'Médio', 'Difícil'] as $nivel) {
    $qtd = $distribuicao[$nivel] ?? 0;
    $pct = $totalInseridas > 0 ? round($qtd * 100 / $totalInseridas, 1) : 0;
    $icon = ['Fácil' => '🟢', 'Médio' => '🟡', 'Difícil' => '🔴'][$nivel];
    echo "     {$icon} {$nivel}: {$qtd} ({$pct}%)\n";
}
echo "\n  ⏱️  Tempo: {$tempo}s\n";
