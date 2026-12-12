# 📍 Estado Atual do Projeto — EN_430

**Atualizado em:** 2026-12-11
**Versão:** 2.2.0
**Branch de produção:** `master`
**Situação do EN_430:** 🅿️ **estacionado — apenas manutenção** (decisão de 2026-12-11, [ADR-002](planejamento/ADR-002_ESTACIONAR_EN430_E_FOCO_NO_ENFERMAGEM.md)); o esforço de elaboração está no **projeto enfermagem**.

Este documento é a fonte de verdade sobre a condição atual do repositório.
Substitui métricas e procedimentos de documentos históricos (auditorias e guias antigos).

> **Governança:** a medição, o registro e a auditoria de todo progresso seguem a regra máxima
> [**RM-01 — Governança de Progresso**](GOVERNANCA_PROGRESSO.md), que prevalece sobre este e
> qualquer outro documento em matéria de método. Nenhum número aqui vale sem fonte e data.

---

## 1. Produto publicado

| Item | Valor |
|------|-------|
| **URL** | <https://en430.appservice.tec.br> |
| **Plataforma** | Docker + Coolify (projeto `en430`) |
| **Build** | `Dockerfile` na raiz, contexto = repositório completo |
| **Porta** | 80 (Apache + PHP 8.6) |
| **Banco** | SQLite em volume persistente `/data/avaliacao.db` |
| **Health check** | `GET /` → 200 |
| **Status** | `running:healthy` · **estacionado**: só manutenção de segurança, disponibilidade, privacidade e erro crítico ([ADR-002](planejamento/ADR-002_ESTACIONAR_EN430_E_FOCO_NO_ENFERMAGEM.md)) |
| **Deploy** | **manual** (auto-deploy desligado desde 2026-11-23; app estacionado): `coolify deploy uuid 2iweyqxekxmminhiwgyv5bvk` |
| **Commit publicado** | `53e5944` (deploy de 2026-12-11, ver §10) |

**Rotas principais:**

| Rota | Descrição |
|------|-----------|
| `/` | Home do sistema de avaliação |
| `/login` · `/cadastro` | Acesso do estudante |
| `/painel` | Painel do estudante autenticado |
| `/materiais/html/index_estudos.html` | Central de Estudos (HTML + PDFs) |

**Navegação entre estudo e avaliação:**

- Home do sistema → botão **📚 Materiais de Estudo**.
- Central de Estudos → botão **📝 Ir para o Sistema de Avaliação**.
- Login → botão **← Voltar ao início** e link **📚 Materiais de estudo**.

---

## 2. Base de apoio (não publicada)

`aprendizado_em_ia/` é um **repositório Git independente**
(`hsoservicos/aprendizado_em_ia`) usado como base de estudos e apoio ao
desenvolvimento de novos projetos.

- **Não é publicado no Coolify.**
- O projeto e a aplicação `aprendizado-em-ia` foram **removidos da instância Coolify**.
- Não participa do build nem do runtime do sistema de avaliação.
- Está ignorado pelo Git do `en430` (`.gitignore`).
- Foi a **referência** da instalação do BMAD e do Waves no `en430` (mesmas versões e mesmo script de
  ligação; ver §11).

---

## 3. Estrutura do repositório

```text
en430/
├── index.html                  # Portal dos materiais
├── README.md                   # Visão geral + início rápido
├── CHANGELOG.md                # Histórico de versões
├── Dockerfile                  # Imagem de produção (contexto = raiz)
├── .dockerignore / .editorconfig / .gitattributes / .gitignore
│
├── docs/
│   ├── ESTADO_ATUAL.md         # Este documento
│   ├── README.md               # Índice da documentação e padrões
│   ├── GOVERNANCA_PROGRESSO.md # RM-01 (RM-02, RM-03 e RM-04 em arquivos próprios)
│   ├── ementa.md               # Matriz curricular do curso técnico
│   ├── planejamento/           # PRD, plano de expansão, roadmap e infraestrutura do novo projeto
│   ├── deploy/                 # COOLIFY.md (oficial) + guias legados Apache/XAMPP
│   ├── auditorias/             # Auditorias (incl. a geral de 2026-12-11) e evidências RM-03
│   ├── ferramentas/            # BMAD_E_WAVES.md
│   ├── juridico/               # Termos, Política de Privacidade e aviso de dados
│   ├── referencias/            # Ementa e anotações da disciplina
│   └── arquivo/                # Artefatos históricos
│
├── pesquisas/                  # Pesquisa por matéria (17): ficha, artefatos, fontes, imagens, validação
├── mockups/                    # Mock do novo projeto: apresentação, design system e privacidade
├── _bmad/ · _bmad-output/      # BMAD 6.12.4 (+ Waves) e saída dos agentes
├── .claude/ · .agents/ · .opencode/   # 61 skills, agente e hooks do Waves
│
├── materiais/
│   ├── html/                   # 12 materiais interativos
│   └── pdf/                    # 16 PDFs
│
├── scripts/                    # Instaladores + verificar_links.py
├── sistema_avaliacao/          # Aplicação PHP + documentação técnica
└── aprendizado_em_ia/          # Repo independente (base de apoio, ignorado)

# Linhas de trabalho: `master` (aplicação, produção, ferramentas) e `mock/landing-enfermagem`
# (pesquisa, governança, mockups; publica /mockups). Sincronizadas em 2026-12-11 (§12).
```

---

## 4. Números atuais

### 4.1 Banco de questões — 495

Fonte: `sistema_avaliacao/php/scripts/questions_data.php`, carregado por `migrate.php` (executado
pelo `entrypoint.sh` em volume novo). Correção P2 de 2026-12-11.

> O banco de produção atual tem **2.803 registros**: os mesmos 495 enunciados copiados de 5 a 7
> vezes com prefixos textuais pelo script legado `recriar_questoes.php`. O sorteio trata cada cópia
> como a mesma questão (`chaveEnunciado()`), então nenhuma prova repete enunciado.

| Módulo | Tema | Fácil | Médio | Difícil | Total |
|:------:|:-----|:----:|:-----:|:-------:|:-----:|
| 1 | Fundamentos — Teoria das Necessidades Básicas | 48 | 24 | 30 | **102** |
| 2 | Processo de Enfermagem (SAE) | 30 | 10 | 10 | **50** |
| 3 | Terminologias e Sinais Vitais | 29 | 11 | 10 | **50** |
| 4 | Administração de Medicamentos — Vias Enterais | 23 | 11 | 9 | **43** |
| 5 | Administração de Medicamentos — Vias Parenterais | 21 | 13 | 9 | **43** |
| 6 | Assepsia, Antissepsia e Higiene do Paciente | 21 | 13 | 10 | **44** |
| 7 | Curativos, Feridas e Coberturas | 22 | 13 | 10 | **45** |
| 8 | Oxigenoterapia e Cateterismos | 18 | 11 | 11 | **40** |
| 9 | Exames, Coletas, Medidas, Crioterapia e Termoterapia | 18 | 13 | 12 | **43** |
| 10 | Admissão, Alta, Contenção e Processo Pós-Morte | 15 | 10 | 10 | **35** |
| | **Total** | **245** | **129** | **121** | **495** |

### 4.2 Testes

| Item | Valor |
|------|-------|
| Casos de teste | **195** (contagem de `public function test*` em `tests/*.php`, 2026-12-11; antes 192) |
| Asserções | **951** (execução do PHPUnit em PHP 8.6.0, 2026-12-11, 0 falhas; antes 693 — os testes de sorteio repetem 50 vezes) |
| Framework | PHPUnit 11.x |
| Arquivos | `AuthTest`, `AvaliacaoTest`, `DatabaseTest`, `FunctionsUtilTest`, `FrontControllerTest`, `FrontControllerDatabaseTest`, `InatividadeTest`, `IntegrationTest` |

### 4.3 Outros

| Item | Valor |
|------|-------|
| Questões por avaliação | Até 20, aleatórias, **sem repetir enunciado** na mesma prova (correção P1, 2026-12-11; antes evitava só o ID) |
| Módulos | 10 |
| Materiais HTML / PDF | 12 / 16 |
| Links locais verificados | 676 (0 quebrados em 2026-11-21) |

---

## 5. O que mudou nesta sessão

- Reorganização do repositório em `docs/`, `materiais/` e `scripts/`, com links atualizados.
- Auditoria de referências cruzadas e criação do verificador `scripts/verificar_links.py`.
- Padrões de projeto: `.editorconfig`, `.gitattributes`, `.dockerignore` e `.gitignore` corrigido
  (padrões com comentário inline não funcionavam).
- Remoção de 1.738 arquivos gerados do versionamento (`vendor/`, `reports/`, `coverage-detail/`, cache).
- Dockerfile movido para a raiz, com contexto do repositório e cópia dos materiais para `/materiais/`.
- Integração dos materiais ao sistema com botões de navegação e retorno no login.
- Correção do `APP_DB_PATH` em `config.php`, `migrate.php` e `backup.sh` para o volume `/data`.
- Documentação do deploy real no Coolify (`docs/deploy/COOLIFY.md`).
- Remoção do projeto/app `aprendizado-em-ia` da instância Coolify.
- Novo build, publicação e validação dos endpoints em produção.

---

## 6. Verificações realizadas

| Verificação | Resultado |
|-------------|-----------|
| `scripts/verificar_links.py` | 0 links quebrados |
| `docker build` (contexto raiz) | sucesso |
| Container com volume `/data` | banco criado e servido |
| Home, login, materiais e PDF | HTTP 200 |
| Deploy Coolify | `finished` / `running:healthy` |
| App `aprendizado-em-ia` no Coolify | removido |

> A suíte PHPUnit não foi executada nesta sessão porque o host não possui PHP
> instalado; a sintaxe foi validada com `php -l` em container e o build/teste
> funcional da aplicação foi concluído. O número de casos (158) é a contagem
> dos métodos de teste versionados.

---

## 7. Publicação da frente de conteúdo e governança (2026-11-21)

Sincronização no GitHub para acesso por professores, revisores e gestão educacional.

| Commit | Conteúdo |
|--------|----------|
| `3886720` | Correção da base normativa do CNCT (CNE/CEB nº 2/2020) e da natureza da carga de estágio |
| `018887e` | Frente de pesquisas: 4 módulos, 17 fichas de matéria, 4 campos de estágio e os 7 entregáveis da matéria 01 (🟪 em revisão) |
| `9783094` | RM-01 — regra máxima de gestão, controle e auditoria do progresso |

**Novos artefatos publicados:**

- `pesquisas/` — 76 arquivos (fichas, registros de fontes e artefatos).
- `docs/GOVERNANCA_PROGRESSO.md` — regra RM-01, vinculada a este documento, ao `README.md`,
  ao `docs/README.md` e ao `pesquisas/PROGRESSO.md`.
- Guia de colaboração para validação em `pesquisas/README.md`, seção 6.
- `docs/juridico/` — Termo de Confidencialidade e Sigilo, Termo de Adesão do Professor Validador,
  Política de Privacidade e Aviso de Tratamento de Dados (todos v1.0), com registro de emissão e
  parâmetros fixados (multa, canais, prazos).
- `pesquisas/.../01-.../validacao/` — pacote de envio da matéria 01 ao primeiro professor
  validador; envio pendente de designação, prazo do parecer 2026-12-06.

| Verificação | Resultado |
|-------------|-----------|
| `scripts/verificar_links.py` | 845 arquivos, 785 links locais, 0 quebrados |
| `git status` | árvore limpa após os commits |
| `git push origin master` | `607b6a1..9783094` aceito |

> **Estado das matérias:** 0 concluídas, 1 em revisão (matéria 01), 16 com escopo proposto.
> A validação técnica por enfermeiro e pedagógica é pré-requisito para publicar conteúdo
> (RM-01, seção 6).

---

## 8. Consentimento, privacidade e exclusão de conta (2026-11-21)

Implementação dos itens abertos da política de privacidade no sistema de avaliação.

| Item | Implementação |
|------|---------------|
| **Checkbox de consentimento** | Obrigatório no cadastro (`views/cadastro.php`); sem ele a conta não é criada |
| **Registro do aceite** | Colunas `estudantes.consentimento_em` e `estudantes.consentimento_versao`; versão em `CONSENTIMENTO_VERSAO` (`config.php` = 1.0) |
| **Rota pública da política** | `/politica-de-privacidade` renderiza `docs/juridico/POLITICA_DE_PRIVACIDADE.md` (copiado para `politica.md` na imagem Docker) |
| **Exclusão pelo titular** | `/excluir-conta`: senha + confirmação textual `EXCLUIR`; apaga conta e avaliações em transação e registra `exclusao_conta_titular` em `admin_log` |
| **Bancos existentes** | `ensureSchemaUpgrades()` adiciona as colunas em tempo de conexão (o entrypoint só migra quando o banco não existe) |
| **Navegação** | Links "Política de Privacidade" e "Excluir minha conta" no painel do estudante |

| Verificação | Resultado |
|-------------|-----------|
| Sintaxe (`php -l`, PHP 8.4) | 12 arquivos alterados/criados, sem erro |
| PHPUnit | **180 testes, 469 asserções, 0 falhas** (consentimento, política, exclusão, reconsentimento e inatividade) |
| Renderização da política | 14.109 bytes de Markdown → 13 tabelas, 37 parágrafos, HTML escapado |

### 8.1. Reconsentimento na mudança de versão

| Item | Implementação |
|------|---------------|
| **Detecção** | `precisaReconsentimento()` compara `consentimento_versao` com `CONSENTIMENTO_VERSAO`; contas sem versão (anteriores ao registro) também reconsentem |
| **Bloqueio** | `/painel`, `/progresso`, `/nova-avaliacao` e `/avaliacao` redirecionam para `/reconsentimento` até o aceite |
| **Aceite** | `/reconsentimento` mostra versão anterior × vigente, exige o checkbox e regrava data + versão |
| **Auditoria** | `consentimento_atualizado` em `admin_log`, com `versao_anterior` e `versao` |
| **Direitos preservados** | `/excluir-conta`, `/politica-de-privacidade` e `/logout` continuam acessíveis sem o aceite |

### 8.2. Retenção de contas inativas (Política, item 8.2)

| Item | Implementação |
|------|---------------|
| **Detecção** | `ultimo_acesso_em` (gravado no login) ou `data_cadastro`, sem acesso há `INATIVIDADE_MESES` = 24 |
| **Aviso** | E-mail com prazo, link de acesso e canal de privacidade; registro em `notificacoes_email` e em `estudantes.inatividade_aviso_em` |
| **Carência** | `INATIVIDADE_GRACA_DIAS` = 30; novo acesso no período cancela o aviso e mantém a conta |
| **Exclusão** | Conta + avaliações, em transação, auditada como `exclusao_conta_inativa` em `admin_log` |
| **Execução** | `php scripts/rotina_inativas.php [--dry-run]`, para cron/Coolify |
| **Painel** | Seção "Retenção de contas inativas" no admin: a avisar, em carência, elegíveis, última execução e últimos avisos |
| **Segurança** | Com `MAIL_TRANSPORT=log` (padrão) nada é entregue e **nenhuma conta é excluída**, porque a exclusão exige `inatividade_aviso_em` gravado |

> **Pendências que seguem abertas:** criar os aliases de e-mail (`privacidade@`, `juridico@`,
> `seguranca@`) e configurar um transporte real de e-mail (`MAIL_TRANSPORT=mail` ou provedor)
> para que os avisos de inatividade sejam entregues.

### 8.3. Imagem Docker validada (2026-11-22)

Build local e execução em container (`en430:teste`, 768 MB), com volume `/data` novo, exercitando
as rotas por HTTP antes do deploy.

| Rota / verificação | Resultado |
|---|---|
| `GET /` · `/cadastro` · `/login` · `/admin-login` | 200 |
| `GET /politica-de-privacidade` | 200 · 19,8 KB · 13 tabelas renderizadas |
| `POST /cadastro` sem aceite | 200 com erro de consentimento; conta não criada |
| `POST /cadastro` com aceite | 302 → `/login`; `consentimento_versao=1.0` e `consentimento_em` gravados |
| `GET /painel` · `/progresso` · `/excluir-conta` | 200 (logado) |
| `GET /painel` com versão `0.9` | 302 → `/reconsentimento` |
| `POST /reconsentimento` | 302 → `/painel`; banco em `1.0`; log `consentimento_atualizado` |
| `POST /excluir-conta` | 302 → `/`; conta removida; log `exclusao_conta_titular` |
| `GET /admin` | 200 com seção "Retenção de contas inativas (24 meses)" |
| Rotina `rotina_inativas.php` no container | dry-run e execução: 1 candidata (25 meses), aviso `simulado`, 0 exclusões |
| `GET /politica.md` · `/scripts/*.php` | 403 |
| Healthcheck do container | `healthy` |
| PHPUnit | 180 testes, 469 asserções, 0 falhas |

**Defeitos encontrados e corrigidos nesta validação:**

1. **O build da imagem falhava** — `.dockerignore` excluía `docs/`, e o `COPY` da política derrubava o
   build. Corrigido com exceção explícita (`docs/**` + `!docs/juridico/POLITICA_DE_PRIVACIDADE.md`).
   Toda publicação desde a criação da rota `/politica-de-privacidade` estava sem imagem nova.
2. **`/scripts/*.php` era servido por HTTP** — o shebang aparecia como texto e o `403` do guarda de
   CLI não era aplicado. Adicionado `RewriteRule ^scripts/ - [F,L]` ao `.htaccess` e removido o
   shebang do script (executado como `php script.php`).

### 8.4. Segurança do stack (2026-11-22)

Relatório completo: [`docs/auditorias/RELATORIO_SEGURANCA_STACK_2026-11-22.md`](auditorias/RELATORIO_SEGURANCA_STACK_2026-11-22.md).

| Item | Situação |
|---|---|
| PHP | **8.6.0** — migração concluída em 22/11/2026 (antes: 8.4.28); suporte de segurança até 31/12/2030 |
| Apache | **2.4.71** — corrige o RCE crítico CVE-2026-119618 (`mod_http2`, que não está carregado) |
| SAPI | `mod_php` — sem PHP-FPM/CGI, o que exclui CVE-2026-129289 e CVE-2026-129292 |
| Hardening aplicado | `expose_php=Off`, `display_errors=Off` com log em stderr, sessão `HttpOnly` + `use_strict_mode`, `upload_progress=0`, `ServerTokens Prod`, bloqueio de `.xml/.ini/.sh/.sql` por HTTP |
| Compatibilidade | suíte completa em PHP 8.6.0: **180 testes, 469 asserções, 0 falhas e 0 depreciações**; metadados dos testes em attributes (`#[RunInSeparateProcess]`) e `curl_close()` removido |
| Varredura de imagem | `.github/workflows/trivy.yml` — build + Trivy (HIGH/CRITICAL corrigíveis) em push/PR na `master` e semanalmente |
| Varredura de imagem (2026-12-11) | Execuções agendadas de 23/11, 30/11 e 07/12 falharam (135 CVEs corrigíveis no CI de 07/12; 195 na medição local). Correção mesclada na `master` em 2026-12-11 (PR #1, `43d98e8`): toolchain e cabeçalhos de C removidos após compilar o mbstring + `apt-get upgrade`; Trivy local **0** HIGH/CRITICAL corrigíveis, PHPUnit 180/469 sem falhas. **Produção ainda roda a imagem de 22/11** até o deploy manual |
| Segredo do admin (2026-12-11) | Branch `fix/segredos-sem-fallback`: `ADMIN_SECRET` só do ambiente (sem fallback; mínimo 12 caracteres; `hash_equals`); `SECRET_KEY` removida (não era usada); `POST /admin` não autentica mais (sem CSRF/rate limiting). PHPUnit 186/485 sem falhas. **Produção ainda roda o código antigo**; exige `ADMIN_SECRET` definido no Coolify antes do deploy — conferido em 2026-12-11: variável de runtime presente, 32 caracteres, diferente do antigo padrão |
| Deploy | **em produção roda PHP 8.6.0** desde o redeploy de 22/11/2026 (`0cf5ed2`); rotas novas publicadas (ver 8.5) |
| HTTPS na aplicação | `.htaccess` envia HSTS; `requisicaoSegura()` lê `CF-Visitor`/`X-Forwarded-Proto` para marcar o cookie `Secure`. O redirect HTTP→HTTPS fica na borda (Cloudflare), porque o Apache recebe sempre HTTP do túnel |

### 8.5. Verificação de produção, Coolify e Cloudflare (2026-11-22)

Checagem dos serviços de publicação após o endurecimento e a migração para PHP 8.6.

| Serviço / item | Verificação | Resultado |
|---|---|---|
| Coolify | `coolify app get 2iweyqxekxmminhiwgyv5bvk` | `running:healthy`; app `en430.git:master…`, build `dockerfile`, porta 80 |
| Coolify | deploy forçado (`mhtajrncxkmn8oci2e6izkri`) | `finished` no commit `0cf5ed2` (22/11) |
| Coolify | `http://localhost:8000` | HTTP 302 (painel ativo) |
| Produção | `php -v` no container | **PHP 8.6.0** (ZTS); `expose_php=Off`, por isso não há `X-Powered-By` |
| Produção | rotas novas | `/politica-de-privacidade` **200**; `/excluir-conta` e `/reconsentimento` **302 → /login** (exigem sessão), rotas publicadas |
| Cloudflare | DNS (`en430.appservice.tec.br`) | A/AAAA da Cloudflare; NS `kallie`/`kirk.ns.cloudflare.com` |
| Cloudflare | certificado de borda | Google Trust Services `WE1`, `CN=appservice.tec.br`, válido até 11/01/2027 |
| Cloudflare Tunnel | `cloudflared` (systemd) | ativo; **4 conexões HA**, `ready`, borda GRU |
| Cloudflare Tunnel | métricas `:20241` | 4 conexões ativas; erros recentes só para `cpainel` (regra 2), nenhum para `en430` |
| Borda | cabeçalhos | CSP, `X-Frame-Options`, `nosniff` e `Referrer-Policy` presentes |
| Borda | HTTPS | `https://` responde **200** com `Strict-Transport-Security: max-age=31536000; includeSubDomains` e cookie `PHPSESSID` com `secure`; `http://` ainda responde **200** sem redirect (toggle *Always Use HTTPS* pendente) |

**Conclusões e pendências:**

1. **Deploy resolvido:** o redeploy forçado publicou o commit `0cf5ed2`; produção confirmada em PHP 8.6.0
   e com as rotas de LGPD no ar (política 200; exclusão/reconsentimento 302 para login sem sessão).
2. **HTTPS parcialmente forçado:** o HSTS é enviado pelo `.htaccess` e o cookie de sessão usa `Secure`
   quando `CF-Visitor`/`X-Forwarded-Proto` indicam HTTPS. O redirect HTTP→HTTPS **não** pode ser feito
   no Apache: atrás do túnel ele recebe HTTP mesmo para visitantes em HTTPS e o redirect gera loop
   (constatado em 22/11 e revertido). Falta ativar *Always Use HTTPS* no painel da Cloudflare — a API
   não foi usada por falta de token.
3. **Cloudflare saudável:** DNS, certificado e túnel (4 conexões) operando; a falha registrada em
   `localhost:8000` é da aplicação `cpainel`, não do EN_430.

---

## 9. Deploy de 2026-12-11 — imagem sem CVEs corrigíveis e segredo do admin

Publicação manual dos PRs [#1](https://github.com/hsoservicos/en430/pull/1) (imagem Docker) e
[#2](https://github.com/hsoservicos/en430/pull/2) (segredos), após a
auditoria geral de 2026-12-11 (achados S1 e S2).
Esta seção **supera** as observações "produção ainda roda a imagem de 22/11" e "produção ainda roda
o código antigo" registradas nas linhas de 2026-12-11 da §8.4, que ficam como histórico (RM-01, P4).

| Item | Valor |
|------|-------|
| Commit publicado | `7a873c2` — merge do PR #2 sobre `43d98e8` (merge do PR #1) |
| Deploy Coolify | `a9e6u50lmpo4kldjtxxrhvue` → `finished`; app `running:healthy` |
| `ADMIN_SECRET` | variável de runtime presente no app, 32 caracteres, diferente do antigo padrão (conferido sem exibir o valor) |
| `SECRET_KEY` | segue definida no Coolify, mas **não é mais lida** pelo código; pode ser removida |

| Verificação em produção | Resultado |
|---|---|
| `GET /`, `/login`, `/cadastro`, `/admin-login`, `/politica-de-privacidade`, `/materiais/html/index_estudos.html` | 200 |
| `GET /politica.md` · `/scripts/migrate.php` | 403 |
| Cabeçalhos | HSTS, CSP e `X-Frame-Options` presentes |
| Painel admin | habilitado: senha errada → "incorreta" (não "indisponível") |
| Imagem publicada (`2iweyqxekxmminhiwgyv5bvk:7a873c2…`) | PHP 8.6.0; 0 pacotes de toolchain (`-dev`, gcc, make, autoconf) |
| Trivy 0.77.0 na imagem publicada (HIGH/CRITICAL corrigíveis) | **0** (antes: 195 na medição local; 135 no CI de 07/12) |
| CI `Segurança da imagem` | sucesso nos PRs #1 e #2 |

**Pendências que seguem abertas:** *Always Use HTTPS* na Cloudflare para `en430` (HTTP ainda
responde 200 sem redirect) e remoção da `SECRET_KEY` sem uso no Coolify.

---

## 10. Deploy de 2026-12-11 — banco canônico de 495 questões e sorteio sem repetição

Publicação manual dos PRs [#7](https://github.com/hsoservicos/en430/pull/7) (P1) e
[#8](https://github.com/hsoservicos/en430/pull/8) (P2 e complemento do P1) e do
[#9](https://github.com/hsoservicos/en430/pull/9) (BMAD e Waves, sem efeito no runtime).
Esta seção **supera** o "Commit publicado `7a873c2`" da §9, que fica como histórico.

| Item | Valor |
|------|-------|
| Commit publicado | `53e5944` — merge do PR #9 sobre `e6d2856` (PR #8) |
| Deploy Coolify | `3ewtonqw4qtgtvt2vwdtfzzy` → `finished`; app `running:healthy` |
| Diagnóstico do P2 | os 2.803 registros são os 495 enunciados copiados de 5 a 7 vezes com prefixos (`recriar_questoes.php`); **495 é o banco canônico** |
| Banco de produção | **não alterado** (segue com 2.803 registros); o sorteio trata a cópia com prefixo como o mesmo enunciado |
| Script legado | `recriar_questoes.php` só executa com `--confirmar-legado` |

| Verificação | Resultado |
|---|---|
| `GET /`, `/login`, `/cadastro`, `/admin-login`, `/politica-de-privacidade` | 200 |
| `GET /scripts/migrate.php` | 403 |
| Home | "495 questões" |
| PHPUnit na imagem publicada (`2iweyqxekxmminhiwgyv5bvk:53e5944…`) | 195 testes, 951 asserções, 0 falhas |
| Sorteio com banco de 2.803 registros simulado | 0 de 200 provas com questão repetida (antes: 50 de 200) |
| CI `Segurança da imagem` na `master` | sucesso em `53e5944` |

---

## 11. Ferramentas de desenvolvimento e mock (2026-12-11)

| Item | Valor |
|------|-------|
| **BMAD Method** | 6.12.4 (`core` + `bmm`), em Português (Brasil); 50 skills; guia em [`ferramentas/BMAD_E_WAVES.md`](ferramentas/BMAD_E_WAVES.md) |
| **Riaworks Waves** | CLI 3.6.12.4; 11 skills, `waves-agent` e 5 hooks `waves relay` em `.claude/settings.json`. `waves validate` ok, exceto o `sprint-status.yaml` (nasce no sprint planning) |
| Pendência de ativação | no checkout principal: `sh ~/.local/bin/waves-wire-project.sh .` (a política local fica fora do git) e abrir o `claude` uma vez na raiz |
| **Mock publicado** | <https://enfermagem.appservice.tec.br/>; app `ey4wpwwencsnvj9xluoxnyjj`, branch `mock/landing-enfermagem`, base `/mockups`; deploy `hy90e7jcgeaubrrjgy1lpxk1` no commit `6b48763` (correção de rolagem do PR #5; teste M1 24/24 no site publicado) |
| **Webhook do GitHub** | id `723834612` (evento `push`) → `https://cpainel.appservice.tec.br/webhooks/source/github/events/manual`; segredo trocado e gravado no Coolify. Auto-deploy ligado no mock e desligado no EN_430. **Ainda não validado com push real**: conferir no próximo merge na branch do mock |
| Segredos de webhook do app do mock | os quatro (GitHub, GitLab, Bitbucket, Gitea) foram trocados em 2026-12-11 |

---

## 12. Sincronização de 2026-12-11 e pendências

> **Decisão de 2026-12-11 ([ADR-002](planejamento/ADR-002_ESTACIONAR_EN430_E_FOCO_NO_ENFERMAGEM.md)):** o EN_430 fica estacionado e o foco passa à
> elaboração do projeto enfermagem. As pendências do EN_430 abaixo (HTTPS, `SECRET_KEY`, senha mínima,
> P3) são **manutenção**, não metas de produto.

**Posição em 2026-12-12.** A `master` está em `13516b7` (PRs #10, #11 e #12 integrados). O commit
**publicado em produção segue `53e5944`**: os três PRs só trouxeram documentos e nenhum deploy foi
necessário. Entraram a sincronização com a linha do mock, o
[ADR-002](planejamento/ADR-002_ESTACIONAR_EN430_E_FOCO_NO_ENFERMAGEM.md), a
[auditoria do Módulo I](auditorias/AUDITORIA_MODULO_I_2026-12-12.md) e a
[pesquisa de persistência de dados](planejamento/PESQUISA_PERSISTENCIA_DE_DADOS.md).

**Linhas de trabalho.** `master` e `mock/landing-enfermagem` tinham se afastado em `353b7fe` (13
commits em cada uma; achado G4 da auditoria). O merge da frente de pesquisa, governança e mockups
na `master` fecha essa divergência; a branch do mock, porém, **não contém** os commits da `master`
(aplicação, banco, BMAD e Waves) até receber um merge de volta ou ser repontada para a `master`.

**PRs desta rodada (todos integrados):** #1 imagem Docker · #2 segredos · #3 `ESTADO_ATUAL` · #4
fontes do MVP e pacotes de validação · #5 rolagem do mock · #6 relatório da auditoria · #7 P1 · #8
P2 · #9 BMAD e Waves.

**Achados da auditoria** (detalhe na seção 6.1 de `auditorias/AUDITORIA_GERAL_ANDAMENTO_2026-12-11.md`):
S1, S2, P1, P2, G1, G3, R1 e R2 corrigidos; V1 parcial.

| Pendência | Responsável |
|-----------|-------------|
| Designar enfermeiro e educador e **enviar os 4 pacotes do MVP** (03, 05, 07, 08); nenhuma matéria vai a ✅ sem o parecer | mantenedor |
| Definir **Q1** (instituição): libera U6, U7 e U10 da 08 e as fontes F8 e F18 | mantenedor |
| *Always Use HTTPS* na Cloudflare para `en430` (S3) | mantenedor |
| Remover a `SECRET_KEY` sem uso do Coolify | mantenedor |
| Senha mínima de estudante (4 caracteres) | desenvolvimento |
| Validar o webhook do mock com o próximo push real | desenvolvimento |
| Decidir entre merge de volta `master` → mock ou repontar o app do mock para a `master` | mantenedor |
| Demais achados abertos: P3, G2, G4 (parcial), G5–G8 | desenvolvimento |
| Módulo I: reconferir as 18 fontes da matéria 01 (RM-02) e corrigir o status da proposta de itens; pesquisar 02 e 06 | desenvolvimento |
| Persistência: decidir D1 a D5 (retenção de backup, ferramenta de migrations, bucket, DPO, onde mora o código) e fechar o dicionário de dados | mantenedor e desenvolvimento |
| Próxima matéria do projeto: 09 Nutrição (libera a 10, do R1) ou concluir o Módulo I | mantenedor |
| BMAD no checkout principal: `git pull`, `sh ~/.local/bin/waves-wire-project.sh .` e abrir o `claude` na raiz | mantenedor |
