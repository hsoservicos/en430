# Banco do projeto enfermagem — esquema e migrations

**Estado:** 🟪 proposta testada em banco descartável (2026-12-12). **Nenhum banco real foi criado.**
**Local provisório:** esta pasta convive com o EN_430 neste repositório; onde o código do enfermagem vai
viver segue em aberto (D5, [ADR-002](../docs/planejamento/ADR-002_ESTACIONAR_EN430_E_FOCO_NO_ENFERMAGEM.md) §5).
Ela **não entra na imagem do EN_430** (`.dockerignore`) e **não toca** o SQLite dele (ADR-001, I2).

Especificação: [`DICIONARIO_DE_DADOS.md`](../docs/planejamento/DICIONARIO_DE_DADOS.md) · pesquisa:
[`PESQUISA_PERSISTENCIA_DE_DADOS.md`](../docs/planejamento/PESQUISA_PERSISTENCIA_DE_DADOS.md).

## Conteúdo

| Caminho | O que é |
|---------|---------|
| `migrations/NNNN_nome.up.sql` e `.down.sql` | 6 migrations em SQL puro, cada uma com a reversão |
| `migrar.php` | Executor de migrations (51 linhas, só PDO): `up`, `down [n]`, `status`, `check` |
| `testes/esquema.sql` | 24 verificações do esquema, rodadas numa transação desfeita no fim |
| `seeds/gerar_curriculo_modulo1.php` | Gera o seed a partir da pesquisa do Módulo I (`--check` falha se estiver defasado) |
| `seeds/0001_curriculo_modulo1.sql` | **GERADO, não edite:** 1 curso, 6 componentes, 60 unidades, 60 objetivos (300 h) |
| `testes/seed.sql` | 7 verificações do seed (rodado duas vezes: idempotência) |
| `ci/rodar.sh`, `ci/Dockerfile` | Validação completa, a mesma do GitHub Actions (`.github/workflows/banco.yml`) |

| Migration | Cria |
|-----------|------|
| 0001 | `cursos`, `ppc_versions`, `componentes`, `unidades` e a função de carimbo de atualização |
| 0002 | `papeis` (7 semeados), `usuarios`, `turmas`, `usuario_papeis`, `matriculas` |
| 0003 | `consentimentos`, `solicitacoes_titular`, `auditoria`, `registros_acesso` |
| 0004 | `objetivos`, `conteudos`, `midias`, `fontes`, `conteudo_fontes`, `validacoes` |
| 0005 | `questoes`, `alternativas`, `tags`, `questao_tags`, `blueprints`, `avaliacoes`, `avaliacao_questao`, `respostas` |
| 0006 | `progresso`, `pseudonimos`, `eventos_aprendizagem`, `revisao_espacada` e `excluir_usuario()` |

Total: **31 tabelas**. Requer **PostgreSQL 18** (`uuidv7()` nativo) e PHP com `pdo_pgsql`.

## Como testar em banco descartável

```sh
# 1. Banco de teste (senha aleatória; sem porta publicada)
SENHA=$(head -c 24 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 24)
docker run -d --name pg18-teste -e POSTGRES_PASSWORD="$SENHA" postgres:18
docker exec pg18-teste psql -U postgres -c 'create database teste'

# 2. Aplicar, testar, desfazer
for f in banco/migrations/*.up.sql; do docker exec -i pg18-teste psql -U postgres -d teste -v ON_ERROR_STOP=1 -q < $f; done
docker exec -i pg18-teste psql -U postgres -d teste -v ON_ERROR_STOP=1 < banco/testes/esquema.sql
for f in $(ls banco/migrations/*.down.sql | sort -r); do docker exec -i pg18-teste psql -U postgres -d teste -v ON_ERROR_STOP=1 -q < $f; done

# 3. Limpar
docker rm -f pg18-teste
```

Com o executor (variáveis `PGHOST`, `PGPORT`, `PGDATABASE`, `PGUSER`, `PGPASSWORD`):

```sh
php banco/migrar.php banco/migrations status   # lista aplicadas [x] e pendentes [ ]
php banco/migrar.php banco/migrations up       # aplica as pendentes, cada uma numa transação
php banco/migrar.php banco/migrations down 1   # desfaz a última
php banco/migrar.php banco/migrations check    # saída 1 se houver pendente (para o pipeline)
```

## Validação completa (local ou CI)

```sh
PGPASSWORD=... PGHOST=127.0.0.1 PGPORT=5432 sh banco/ci/rodar.sh
```

Precisa de Docker e de um PostgreSQL 18 acessível (o script cria e apaga o banco `enfermagem_ci`; **use só
um servidor descartável**). Passos: seed em dia com a pesquisa → `check` com pendentes → subir → 24 testes →
seed duas vezes + 7 testes → descer (0 tabelas, 0 funções) → subir de novo → 24 testes. Qualquer falha aborta
com saída ≠ 0. Verificado em PostgreSQL 18.7 e PHP 8.6.0.

## O seed do currículo

Vem **somente** da pesquisa (`README` do módulo para carga horária e prioridade; `mapa_unidades.md` de cada
matéria para unidades e objetivos). Travas do gerador, todas testadas:

- as horas das unidades precisam somar a carga horária da matéria (senão, erro);
- verbo de objetivo sem nível de Bloom conhecido **falha** em vez de receber um nível por omissão;
- seed defasado em relação à pesquisa faz `--check` sair com 1 (o CI barra).

**O que o seed NÃO é:** não é conteúdo validado (as 6 matérias seguem 🟪, RM-01); não cria PPC (`ppc_versions`
vazio, Q1 indefinida), nem conteúdos, questões ou fontes; o eixo do curso é `a confirmar (CNCT)`; o nível de
Bloom é heurística pelo verbo e precisa de revisão do educador. Serve para desenvolver e testar, não para produção.

## Imagem PHP com `pdo_pgsql`

A imagem do EN_430 **não** tem `pdo_pgsql`. Procedimento **verificado** em `php:8.6-cli`:

```dockerfile
RUN apt-get update && apt-get install -y --no-install-recommends libpq-dev \
    && docker-php-ext-install pdo_pgsql \
    && apt-mark manual libpq5 \
    && apt-get purge -y --auto-remove libpq-dev && rm -rf /var/lib/apt/lists/*
```

> ⚠️ **`apt-mark manual libpq5` é obrigatório.** Sem ele, o `--auto-remove` leva a biblioteca de execução
> junto com o `libpq-dev`: a extensão compila, mas **não carrega** ("libpq.so.5: cannot open shared object file").

## Limites

- Os testes cobrem as **restrições do esquema**; não cobrem carga, desempenho nem a aplicação.
- `auditoria` e `registros_acesso` não têm rotina de descarte (decisão D7 e Q2 pendentes).
- A pseudonimização dos eventos como forma de anonimizar depende do DPO (D6).
- Não há dado real nem importação do EN_430 (ADR-002).
