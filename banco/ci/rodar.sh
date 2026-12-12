#!/bin/sh
# Valida o esquema do banco do projeto enfermagem: sobe, testa, semeia, desce e sobe de novo.
# Usado pelo GitHub Actions (.github/workflows/banco.yml) e localmente. Requer Docker e um PostgreSQL 18
# acessível em PGHOST:PGPORT. NÃO imprime a senha. Uso: PGPASSWORD=... sh banco/ci/rodar.sh
set -eu

RAIZ=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
: "${PGHOST:=127.0.0.1}" "${PGPORT:=5432}" "${PGUSER:=postgres}"
: "${PGPASSWORD:?defina PGPASSWORD}"
export PGHOST PGPORT PGUSER PGPASSWORD
DB=${BANCO_CI_DB:-enfermagem_ci}
IMG=en430-banco-ci

php_run() { docker run --rm --network host -e PGHOST -e PGPORT -e PGUSER -e PGPASSWORD -e "PGDATABASE=$DB" \
              -v "$RAIZ":/repo:ro -w /repo "$IMG" php "$@"; }
psql_run() { docker run --rm -i --network host -e PGPASSWORD postgres:18 \
              psql -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" -v ON_ERROR_STOP=1 -q "$@"; }
psql_db() { psql_run -d "$DB" "$@"; }
tabelas() { psql_db -tA -c "select count(*) from information_schema.tables where table_schema='public' and table_name <> 'schema_migrations'" | tr -d ' \r'; }
passo() { printf '\n== %s\n' "$1"; }
# Roda um arquivo de teste e EXIGE a marca de sucesso na saída; do contrário mostra o fim da saída e aborta.
teste() {
  _saida=$(psql_db < "$1" 2>&1) || { printf '%s\n' "$_saida" | tail -8; echo "ERRO: $1 falhou"; exit 1; }
  printf '%s\n' "$_saida" | grep -q "$2" || { printf '%s\n' "$_saida" | tail -8; echo "ERRO: sem a marca '$2' em $1"; exit 1; }
  echo "$(printf '%s\n' "$_saida" | grep -c 'ok   ·') verificações ok"
}

passo "Imagem PHP 8.6 com pdo_pgsql"
docker build -q -t "$IMG" "$RAIZ/banco/ci" >/dev/null
php_run -r 'if (!extension_loaded("pdo_pgsql")) { fwrite(STDERR, "pdo_pgsql NÃO carregou\n"); exit(1); } echo PHP_VERSION, " com pdo_pgsql\n";'

passo "Seed em dia com a pesquisa (--check)"
php_run banco/seeds/gerar_curriculo_modulo1.php --check

passo "Banco novo"
psql_run -d postgres -c "drop database if exists $DB" -c "create database $DB"
psql_db -tA -c "select version()" | cut -c1-40

passo "check antes: deve haver migrations pendentes (saída 1)"
if php_run banco/migrar.php banco/migrations check; then echo "ERRO: esperava pendentes"; exit 1; fi

passo "Subir as migrations"
php_run banco/migrar.php banco/migrations up
php_run banco/migrar.php banco/migrations check
N=$(tabelas); echo "tabelas: $N"; [ "$N" = 31 ] || { echo "ERRO: esperava 31 tabelas"; exit 1; }

passo "Testes do esquema (24 verificações)"
teste "$RAIZ/banco/testes/esquema.sql" "TODOS OS TESTES PASSARAM"

passo "Seed do currículo, duas vezes (idempotência)"
psql_db < "$RAIZ/banco/seeds/0001_curriculo_modulo1.sql"
psql_db < "$RAIZ/banco/seeds/0001_curriculo_modulo1.sql"
teste "$RAIZ/banco/testes/seed.sql" "SEED OK"

passo "Descer tudo e conferir banco vazio"
php_run banco/migrar.php banco/migrations down 6
N=$(tabelas); echo "tabelas: $N"; [ "$N" = 0 ] || { echo "ERRO: sobraram tabelas"; exit 1; }
F=$(psql_db -tA -c "select count(*) from pg_proc p join pg_namespace n on n.oid=p.pronamespace where n.nspname='public'" | tr -d ' \r')
[ "$F" = 0 ] || { echo "ERRO: sobraram $F funções"; exit 1; }

passo "Subir de novo e repetir os testes"
php_run banco/migrar.php banco/migrations up
teste "$RAIZ/banco/testes/esquema.sql" "TODOS OS TESTES PASSARAM"

passo "Limpeza"
psql_run -d postgres -c "drop database $DB"
printf '\nTUDO OK\n'
