# Pesquisa — Persistência de dados do projeto enfermagem

**Data:** 2026-12-12 · **Estado:** 🟪 pesquisa assistida concluída; decisões humanas pendentes (seção 6)
**Regra aplicável:** [RM-01](../GOVERNANCA_PROGRESSO.md) · precisão e veracidade (RM-02): fonte aberta e datada;
o que não foi confirmado está marcado ⚪.
**Relacionada a:** [Infraestrutura do novo projeto](INFRAESTRUTURA_NOVO_PROJETO.md) ·
[PRD §16](PRD_APOIO_FORMACAO_TECNICA_ENFERMAGEM.md) · [Plano de expansão §5.4](EXPANSAO_CURSO_TECNICO_ENFERMAGEM.md) ·
[ADR-002](ADR-002_ESTACIONAR_EN430_E_FOCO_NO_ENFERMAGEM.md)

> **Premissa desta pesquisa:** "persistência de dados" foi lida como a **camada de dados do projeto
> enfermagem** (banco, migrations, backup, retenção). O banco do EN_430 não é reaproveitado (ADR-001, I2 e
> I7). Se a intenção era outra (por exemplo, o salvamento do progresso do estudante), a seção 4 e o
> modelo de dados já cobrem `progresso` e `respostas`.

## 1. O que o planejamento já decide

| Tema | Decisão vigente | Onde |
|------|-----------------|------|
| Banco | PostgreSQL 18, serviço `enfermagem-db`, volume próprio, sem porta pública | INFRAESTRUTURA §2 |
| Isolamento | Banco, volume, segredos e backups separados do EN_430; dados reais do EN_430 não migram | I2, I6, I7 |
| Migrations | Versionadas e idempotentes; `migrate --check` no pipeline | NFR-12; INFRA §4 |
| Cache e sessão | Redis opcional; sem ele, sessão em arquivo | INFRA §3.1 |
| Backup | `pg_dump -Fc` diário às 03:00, bucket externo, restauração completa mensal | INFRA §5 |
| RPO e RTO | RPO ≤ 24 h, RTO ≤ 4 h | NFR-11 |

## 2. Achados da pesquisa

### 2.1 PostgreSQL 18 está suportado até 2030 🟢
Cada versão principal tem suporte de 5 anos. A versão 18 saiu em 2025-09-25 e tem fim de suporte em
**2030-11-14**; o menor corrente é a **18.7**, de novembro de 2026. As versões 13 e 14 já tiveram a última
versão publicada. A decisão de usar a 18 se sustenta.
Fonte: [PostgreSQL — Versioning Policy](https://www.postgresql.org/support/versioning/) e o
[anúncio da 18.7](https://www.postgresql.org/about/news/postgresql-187-1712-1616-1520-1425-and-19-rc-2-released-3442/),
consultadas em 2026-12-12. A 19 está em release candidate; **não** adotar antes da versão final.

### 2.2 `pdo_pgsql` não está na imagem e o caminho é conhecido 🟡
A imagem atual instala só `mbstring` (`Dockerfile`, linha 21). O padrão mais repetido nas fontes é instalar
`libpq-dev` e rodar `docker-php-ext-install pdo pdo_pgsql`, em imagem Debian. A fonte é comunitária; a
documentação oficial da imagem `php` não apareceu nos resultados.
Fonte: [gist com o procedimento](https://gist.github.com/ben-albon/3c33628662dcd4120bf4) e o
[fórum do Docker](https://forums.docker.com/t/php-postgresql-in-docker-compose/104159.md).
**Prova exigida:** construir a imagem, ver `php -m` com `pdo_pgsql`, e passar o Trivy sem CVE corrigível
(o mesmo critério do PR #1). Lembrar que `libpq-dev` é pacote de build e deve sair da imagem final.

### 2.3 O Coolify faz backup agendado, mas só por dump 🟢
- O agendamento fica na página **Backups** do banco; PostgreSQL usa `pg_dump` em formato custom; o envio ao
  S3 exige o bucket já existente; a retenção local e a do S3 são separadas.
- A restauração usa **Import backup** (de arquivo, caminho no servidor ou S3) e escolhe `pg_restore` ou
  `psql`. **Ela substitui os dados do banco de destino.**
- A própria documentação diz que um backup bem-sucedido só prova que o arquivo foi criado e manda
  **restaurar numa cópia descartável** e conferir que a aplicação lê os dados.
- Dump agendado **não é recuperação em ponto no tempo**: restaura-se ao momento do último dump.
Consequência: o RPO ≤ 24 h do plano é compatível com um dump diário; qualquer meta menor exige arquivamento
de WAL, que é outra configuração.
Fonte: [Coolify — Backups](https://coolify.io/docs/databases/backups) e
[Coolify — PostgreSQL](https://coolify.io/docs/databases/postgresql), consultadas em 2026-12-12.

### 2.4 Ferramenta de migrations: testada em 2026-12-12 🟢 (ver resultado abaixo)
Duas opções conhecidas para PHP: **Phinx** (adapter para PostgreSQL; exige PHP 8.1 ou superior no ramo 0.x)
e **Doctrine Migrations** (linha 3.7 vista; depende do DBAL). **Não confirmei** a compatibilidade com
PHP 8.6 nem o suporte ao PostgreSQL 18 de nenhuma das duas, e as fontes da busca eram listagens de pacotes.
Fonte: [Phinx no GitHub](https://github.com/cakephp/phinx) e
[Doctrine Migrations no Packagist](https://packagist.org/packages/doctrine/migrations).
**Teste feito em 2026-12-12** (seção 7). Critérios do teste originais e escolher pelos critérios: roda em
PHP 8.6, aplica e desfaz uma migration no PostgreSQL 18, funciona sem framework e é pequena. A terceira
opção é um executor próprio de arquivos SQL numerados, que o projeto já pratica com `migrate.php`.

### 2.5 LGPD e menores: base legal exige análise caso a caso 🟡
O Enunciado CD/ANPD nº 1/2023 admite, para crianças e adolescentes, as hipóteses dos arts. 7º e 11 da LGPD,
desde que o **melhor interesse** prevaleça (art. 14). O guia da ANPD sobre legítimo interesse trata o uso
dessa base para esse público como residual e a veda para dados sensíveis. O texto integral do enunciado no
Diário Oficial não foi aberto, e não confirmei se houve atualização posterior.
Fonte: [ANPD — enunciado](https://www.gov.br/anpd/pt-br/assuntos/noticias/anpd-divulga-enunciado-sobre-o-tratamento-de-dados-pessoais-de-criancas-e-adolescentes)
e [Enunciado no MJ](https://bibliotecadigital.mj.gov.br/handle/1/10215), consultados em 2026-12-12.
Isso toca o modelo de dados (idade, consentimento do responsável) e depende da decisão Q1 e do DPO.

## 3. Lacunas e contradições no planejamento

| ID | Lacuna | Evidência | Efeito |
|----|--------|-----------|--------|
| P1 | **Retenção de backup contraditória:** 30 dias (INFRA §3 e NFR-10) contra 7 diários + 4 semanais + 12 mensais (INFRA §5) | `INFRAESTRUTURA_NOVO_PROJETO.md` linha 78 e §5; `PRD` NFR-10 | Custo de armazenamento e política de descarte divergem; escolher uma |
| P2 | **Duas listas de entidades:** o plano de expansão tem 14 no diagrama e só 10 com campos; o PRD lista 22 | EXPANSAO §5.4; PRD §16.1 | Sem dicionário de dados único, as migrations nascem divergentes |
| P3 | **Faltam entidades que o próprio PRD exige:** `consentimentos` (retenção e prova legal, §16.4), eventos de aprendizagem (§16.2) e registro de exportação e exclusão | PRD §16.2 e §16.4 | Direitos do titular e analytics não têm onde persistir |
| P4 | Retenção de logs de auditoria "5 anos ou obrigação legal" **sem fonte** | PRD §16.4 | Prazo precisa de base legal citada (RM-02) |
| P5 | Sem política de **anonimização** definida na prática (o PRD diz "anonimizar/excluir") | PRD §16.4 | Definir o que fica (agregado) e como não reidentificar |
| P6 | O campo `questoes_ids` em JSON do EN_430 é substituída por `avaliacao_questao`, mas **não há mapeamento** do que reaproveitar do banco canônico de 495 questões | EXPANSAO §5.4 | O conteúdo do EN_430 só entra como fonte de consulta (ADR-002); a carga inicial do banco precisa nascer da pesquisa validada |

> **Atualização de 2026-12-12:** o modelo desta seção foi detalhado no
> [dicionário de dados](DICIONARIO_DE_DADOS.md), que **resolve P2 e P3** e propõe caminho para P4 e P5.

## 4. Modelo de dados proposto para o MVP (mínimo, a validar)

Escopo do MVP: 4 componentes, formativa, autoria, LGPD (roadmap, G1). Entram só as entidades que o MVP usa.

| Grupo | Tabelas | Observação |
|-------|---------|------------|
| Currículo | `cursos`, `ppc_versions`, `componentes`, `unidades` | `ppc_versions` depende da **Q1** |
| Conteúdo | `objetivos`, `conteudos`, `fontes` (com vigência e selo RM-02), `midias` (licença RM-04) | `fontes` e `midias` carregam a governança no banco |
| Avaliação | `questoes`, `alternativas`, `tags`, `blueprints`, `avaliacoes`, `avaliacao_questao`, `respostas` | `questoes` com `status` (rascunho, em revisão, validada) e `revisor_id`: nada vai ao estudante sem validação |
| Pessoas | `usuarios`, `papeis`, `turmas`, `matriculas` | sem CPF nem dado de saúde (PRD §5.6) |
| Privacidade | `consentimentos`, `solicitacoes_titular`, `auditoria` | cobre P3 |
| Progresso | `progresso`, `eventos_aprendizagem` | pseudonimizado para analytics |

Fora do MVP: `estagios`, `checklists`, `evidencias` (R1 em diante).

## 5. Plano para implementar a persistência

1. **Fechar o dicionário de dados** (resolve P2 e P3): um só documento, com tipo, chave, índice e retenção
   de cada campo. Saída: `docs/planejamento/DICIONARIO_DE_DADOS.md`.
2. **Decidir P1 e P4** (retenção de backup e de logs), com fonte legal.
3. **Teste de ferramenta de migrations** (2.4): duas migrations (criar e alterar) com subida e descida no
   PostgreSQL 18, em PHP 8.6, para Phinx, Doctrine e o executor próprio. Escolher e registrar em ADR.
4. **Imagem com `pdo_pgsql`** (2.2), com o Trivy no CI.
5. **Serviço `enfermagem-db` no Coolify** com volume próprio e **backup agendado com envio ao S3**; restaurar
   numa cópia descartável e registrar data, tamanho e tempo (critério do G1 e da INFRA §5).
6. **Esquema do MVP** em migrations, com teste de integração e `migrate --check` no pipeline.

Os passos 3 a 6 criam recursos novos (serviço de banco, bucket, credenciais) e não devem começar sem
aprovação sua.

## 6. Decisões que dependem do mantenedor

| ID | Decisão | Opções |
|----|---------|--------|
| D1 | Retenção de backup (P1) | 30 dias simples, ou 7 + 4 + 12 |
| D2 | Ferramenta de migrations | Resultado do teste do passo 3 |
| D3 | Bucket externo de backup | Provedor e custo (hoje não existe) |
| D4 | Quem designa o DPO e valida a base legal para menores | Direção, ligada à Q1 e à Q2 |
| D5 | Onde mora o código do enfermagem | Neste repositório ou em um novo (ADR-002, §5) |

## 7. Resultado do teste das ferramentas de migrations (2026-12-12)

Teste em PHP 8.6.0 e PostgreSQL 18.7, em banco descartável, com as mesmas migrations: duas simples (criar e
alterar tabela) e o **SQL real da migration 0001** (várias instruções e uma função com `$$`).

| Critério | Executor próprio | Phinx 0.16.12 | Doctrine Migrations 3.10.0 |
|----------|:----------------:|:-------------:|:--------------------------:|
| Instala em PHP 8.6 | não precisa (só PDO) | ✅ | ✅ |
| Dependências | **nenhuma** (51 linhas) | 8 pastas de fornecedor, 6,8 MB | 6 pastas, 6,3 MB (inclui DBAL 4.6) |
| Sobe e desce | ✅ | ✅ | ✅ |
| **Roda o SQL real das 6 migrations** | ✅ nativo | ✅ via `execute()` | ❌ **falha**: "cannot insert multiple commands into a prepared statement" |
| Verificação para o pipeline | `check` (saída 1 com pendente) | `status` (saída 3 com pendente, 0 em dia) | `up-to-date` (saída 1 com pendente, 0 em dia) |
| Migration quebrada | reverte (transação por migration) | não testado | reverte todas (`all_or_nothing`) |
| Manutenção | do projeto | de terceiros | de terceiros |

**Leitura:** o esquema usa recursos nativos do PostgreSQL (função, gatilhos, coluna gerada, índice por
expressão) que são melhores escritos em SQL puro. O Doctrine força dividir o SQL em instruções soltas, o que
é frágil com funções. O Phinx funciona, mas acrescenta uma dependência de terceiros para fazer o que o
executor próprio faz em 51 linhas. **Recomendação: executor próprio** (D2), com as ressalvas de que a
equipe passa a manter esse código e de que ele não tem, hoje, trava contra execução concorrente
(`pg_advisory_lock`) nem registro de soma de verificação do arquivo. Decisão final do mantenedor.

### 7.1 Procedimento do `pdo_pgsql` — provado, com uma armadilha

`docker-php-ext-install pdo_pgsql` com `libpq-dev` funciona em `php:8.6-cli`. **Armadilha:** remover o
`libpq-dev` com `apt-get purge --auto-remove` leva junto o `libpq5` e a extensão deixa de carregar. É preciso
`apt-mark manual libpq5` antes. Com isso, a imagem fica só com a biblioteca de execução. Falta passar o Trivy
na imagem final do projeto (a imagem de teste não foi escaneada).
