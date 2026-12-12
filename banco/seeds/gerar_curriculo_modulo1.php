<?php
// Gera banco/seeds/0001_curriculo_modulo1.sql a partir da pesquisa do Módulo I (somente leitura).
// Uso: php banco/seeds/gerar_curriculo_modulo1.php           -> grava o arquivo
//      php banco/seeds/gerar_curriculo_modulo1.php --check   -> falha (saída 1) se o arquivo estiver defasado
// Fonte: pesquisas/modulo-1-.../README.md (CH e prioridade) e <matéria>/artefatos/mapa_unidades.md.
// SEED DE TESTE: não é conteúdo validado. Todas as matérias seguem 🟪 (RM-01); nada vai a ✅ sem parecer humano.
declare(strict_types=1);

$raiz   = dirname(__DIR__, 2);
$modulo = $raiz . '/pesquisas/modulo-1-fundamentos-basicos-e-saude-coletiva';
$saida  = __DIR__ . '/0001_curriculo_modulo1.sql';

// Nível de Bloom a partir do verbo do objetivo. Heurística declarada: o educador revisa.
// Verbo novo sem classificação FALHA a geração, em vez de receber um nível por omissão.
const BLOOM = [
    'identificar' => 'lembrar', 'reconhecer' => 'lembrar', 'localizar' => 'lembrar',
    'explicar' => 'entender', 'descrever' => 'entender', 'relacionar' => 'entender', 'diferenciar' => 'entender',
    'distinguir' => 'entender', 'associar' => 'entender', 'classificar' => 'entender', 'comparar' => 'entender',
    'ordenar' => 'entender', 'sintetizar' => 'entender', 'delimitar' => 'entender',
    'aplicar' => 'aplicar', 'executar' => 'aplicar', 'demonstrar' => 'aplicar', 'segregar' => 'aplicar',
    'posicionar' => 'aplicar', 'usar' => 'aplicar', 'escolher' => 'aplicar',
];
const FALHA = 1;
function falhar(string $msg): never { fwrite(STDERR, "ERRO: $msg\n"); exit(FALHA); }
function lit(string $s): string { return "'" . str_replace("'", "''", trim(preg_replace('/\s+/u', ' ', $s))) . "'"; }

// 1) Componentes: README do módulo
$readme = file_get_contents($modulo . '/README.md') ?: falhar('README do módulo ilegível');
preg_match_all('/^\| \d+ \| (\d{2}) \| \[(.+?)\]\((.+?)\) \| (\d+)h \| (\d+) \| (Alta|Média) \|/mu', $readme, $m, PREG_SET_ORDER);
if (count($m) !== 6) falhar('esperava 6 matérias no README do módulo, achei ' . count($m));
$componentes = [];
foreach ($m as $l) {
    $componentes[$l[1]] = ['nome' => $l[2], 'pasta' => rtrim($l[3], '/'), 'ch' => (int)$l[4], 'itens' => (int)$l[5],
                           'prio' => $l[6] === 'Alta' ? 'alta' : 'media', 'unidades' => []];
}
ksort($componentes);

// 2) Unidades e objetivos: mapa de unidades de cada matéria
foreach ($componentes as $cod => &$c) {
    $arq = "$modulo/{$c['pasta']}/artefatos/mapa_unidades.md";
    $txt = is_file($arq) ? file_get_contents($arq) : falhar("sem mapa de unidades em {$c['pasta']}");
    foreach (preg_split('/\R(?=## U\d+ )/u', $txt) as $bloco) {
        if (!preg_match('/^## U(\d+) — (.+?)(?: · | \()(\d+(?:[.,]\d)?)h/u', $bloco, $h)) continue;
        if (!preg_match('/\*\*Objetivo:\*\*\s*(.+?)(?:\R\s*\R|\R- |\R##|\z)/su', $bloco, $o)) falhar("U{$h[1]} de $cod sem objetivo");
        $obj   = trim(preg_replace('/\s+/u', ' ', $o[1]));
        $verbo = strtolower(preg_replace('/[^\p{L}]/u', '', explode(' ', $obj)[0]));
        $bloom = BLOOM[$verbo] ?? falhar("verbo '$verbo' (U{$h[1]} de $cod) sem nível de Bloom: classifique em BLOOM");
        $c['unidades'][(int)$h[1]] = ['titulo' => trim($h[2]), 'horas' => (float)str_replace(',', '.', $h[3]), 'objetivo' => $obj, 'bloom' => $bloom];
    }
    ksort($c['unidades']);
    $soma = array_sum(array_column($c['unidades'], 'horas'));
    if (abs($soma - $c['ch']) > 0.001) falhar("matéria $cod: unidades somam {$soma}h, README diz {$c['ch']}h");
}
unset($c);

// 3) SQL idempotente
$sql  = "-- GERADO por banco/seeds/gerar_curriculo_modulo1.php a partir da pesquisa do Módulo I. NÃO EDITE À MÃO.\n";
$sql .= "-- SEED DE TESTE: currículo do Módulo I (6 matérias) para o banco de desenvolvimento. Não é conteúdo validado;\n";
$sql .= "-- as matérias seguem 🟪 (RM-01) e o PPC/instituição (Q1) não está definido (ppc_versions fica vazio).\n";
$sql .= "-- Idempotente: pode rodar mais de uma vez.\n\n";
$sql .= "insert into cursos (id, nome, eixo, carga_horaria)\n  values ('e4300000-0000-7000-8000-000000000001', 'Técnico em Enfermagem', 'a confirmar (CNCT)', 1200)\n  on conflict (id) do nothing;\n\n";
$sql .= "insert into componentes (curso_id, codigo, nome, carga_horaria, modulo, prioridade)\nvalues\n";
$linhas = [];
foreach ($componentes as $cod => $c) $linhas[] = sprintf("  ('e4300000-0000-7000-8000-000000000001', %s, %s, %d, 1, %s)", lit($cod), lit($c['nome']), $c['ch'], lit($c['prio']));
$sql .= implode(",\n", $linhas) . "\non conflict (codigo) do nothing;\n\n";
$sql .= "insert into unidades (componente_id, ordem, titulo, horas)\nselect c.id, v.ordem, v.titulo, v.horas\nfrom (values\n";
$linhas = [];
foreach ($componentes as $cod => $c) foreach ($c['unidades'] as $n => $u) $linhas[] = sprintf("  (%s, %d, %s, %s::numeric)", lit($cod), $n, lit($u['titulo']), rtrim(rtrim(number_format($u['horas'], 1, '.', ''), '0'), '.'));
$sql .= implode(",\n", $linhas) . "\n) as v(codigo, ordem, titulo, horas)\njoin componentes c on c.codigo = v.codigo\non conflict (componente_id, ordem) do nothing;\n\n";
$sql .= "-- Nível de Bloom derivado do verbo do objetivo (heurística); revisar com o educador.\n";
$sql .= "insert into objetivos (unidade_id, ordem, texto, bloom)\nselect u.id, 1, v.texto, v.bloom\nfrom (values\n";
$linhas = [];
foreach ($componentes as $cod => $c) foreach ($c['unidades'] as $n => $u) $linhas[] = sprintf("  (%s, %d, %s, %s)", lit($cod), $n, lit($u['objetivo']), lit($u['bloom']));
$sql .= implode(",\n", $linhas) . "\n) as v(codigo, ordem_unidade, texto, bloom)\njoin componentes c on c.codigo = v.codigo\njoin unidades u on u.componente_id = c.id and u.ordem = v.ordem_unidade\non conflict (unidade_id, ordem) do nothing;\n";

if (in_array('--check', $argv, true)) {
    if (!is_file($saida) || file_get_contents($saida) !== $sql) { fwrite(STDERR, "seed DEFASADO: rode php banco/seeds/gerar_curriculo_modulo1.php\n"); exit(1); }
    echo "seed em dia\n"; exit(0);
}
file_put_contents($saida, $sql);
$tu = array_sum(array_map(fn($c) => count($c['unidades']), $componentes));
printf("gerado %s: %d componentes, %d unidades, %d objetivos, %dh\n", basename($saida), count($componentes), $tu, $tu, array_sum(array_column($componentes, 'ch')));
