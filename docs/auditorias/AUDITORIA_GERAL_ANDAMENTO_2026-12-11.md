# 🧭 Auditoria Geral de Andamento — 2026-12-11

**Data:** 2026-12-11 · **Escopo:** repositório completo (produto, deploy, pesquisa, planejamento,
mockups, governança) · **Base auditada:** `origin/mock/landing-enfermagem` @ `2717784` e
`origin/master` @ `353b7fe`
**Regras aplicadas:** [RM-01](../GOVERNANCA_PROGRESSO.md), [RM-02](../RM-02_PRECISAO_DIDATICA_E_VERACIDADE.md),
[RM-03](../RM-03_RESPONSIVIDADE.md) e [RM-04](../RM-04_ILUSTRACAO_E_RECURSOS_VISUAIS.md)
**Natureza:** auditoria completa de consistência (RM-01 §8 e §10). Este documento registra
achados e **não** declara progresso nem altera estado de item. As correções cabem aos
responsáveis de cada fonte de verdade (RM-01 §12), no prazo da RM-01 §10.

---

## 1. Resumo executivo

| Frente | Situação verificada | Veredito |
|--------|--------------------|:--------:|
| Sistema de avaliação (produção) | No ar, testes verdes, hardening ativo | 🟢 estável, com dívida de segurança |
| Segurança da imagem (CI) | Trivy falha há 3 semanas: 135 CVEs corrigíveis | 🔴 ação imediata |
| Pesquisa curricular | 6 / 17 matérias com artefatos (35,2%); 0 / 17 concluídas | 🟡 produção ok, validação parada |
| Validação humana | 0 pacotes enviados; prazos de 06/12 e 08/12 vencidos | 🔴 caminho crítico parado |
| Planejamento (gates) | 0 / 6 gates; 0 / 8 questões decididas; plano de 15 dias vencido | 🔴 Fundação atrasada |
| Mockups (novo projeto) | Publicados e com `noindex`; 2 páginas violam a RM-03 | 🟡 corrigir antes de evoluir |
| Governança (RM-01) | Painéis consistentes nas contagens; atualizações e cadência em atraso | 🟡 não conforme em 8 pontos |

**Leitura geral:** a execução técnica é sólida e verificável (testes, links e contagens
reproduzidos). O andamento está **parado há 18 dias**: o último commit é de 2026-11-23 e,
desde então, venceram o plano de 15 dias (2026-12-08), os prazos de parecer da validação
(2026-12-06 e 2026-12-08) e hoje vence o G0-C. Os bloqueios são **decisões humanas**
(designar validadores, decidir Q1–Q8) e **não** trabalho técnico.

---

## 2. Método e evidências reproduzidas

| # | Verificação | Comando / fonte | Resultado em 2026-12-11 |
|:-:|-------------|-----------------|-------------------------|
| E1 | Suíte PHPUnit | `phpunit --no-coverage` na imagem de produção `2iweyqxekxmminhiwgyv5bvk:353b7fe` (PHP 8.6.0), em cópia isolada com `sistema_avaliacao/php` + `docs/juridico` | **180 testes, 469 asserções, 0 falhas** |
| E2 | Métodos de teste versionados | `grep "public function test" tests/*.php` | **180** em 8 arquivos |
| E3 | Links relativos | `python3 scripts/verificar_links.py` | 904 arquivos, **957** links, **0 quebrados** |
| E4 | Produção EN_430 | `curl` em `/`, `/politica-de-privacidade`, `/scripts/…`, `/politica.md` | 200 · 200 · 403 · 403; HSTS, CSP, `X-Frame-Options` presentes |
| E5 | HTTP → HTTPS no EN_430 | `curl http://en430.appservice.tec.br/` | **200 sem redirect** |
| E6 | Mock do novo projeto | `curl` em `/`, `/design-system/`, `/politica-de-privacidade/`, `http://` | 200 · 200 · 200 · 301 → HTTPS; `noindex` nas 3 páginas |
| E7 | Varredura Trivy (CI) | `gh run list` / `gh run view 47891372580 --log-failed` | **falha** em 23/11, 30/11 e 07/12; `Total: 135 (HIGH: 133, CRITICAL: 2)` |
| E8 | Banco gerado pela migração | `php scripts/migrate.php` em banco descartável | **495** registros, 495 enunciados distintos |
| E9 | Artefatos de pesquisa | `ls artefatos/` + `fontes/README.md` por matéria | 01=7 · 03=6 · 04=6 · 05=6 · 07=6 · 08=7 (confere com o painel) |
| E10 | Banco de imagens | `find pesquisas -path '*/imagens/*' ! -name '*.md'` | **37** arquivos (23 jpg, 10 png, 4 svg) |
| E11 | Responsividade (RM-03 M1) | `chrome-headless-shell` nas 8 larguras de M2, `scrollWidth` × `innerWidth` | ver achado **R1** |
| E12 | Divergência entre branches | `git log master..mock/landing-enfermagem` | 6 commits, 119 arquivos, +8.082 linhas só na branch do mock |

> **Não verificado:** contagem de questões no banco de **produção** (leitura do volume `/data`
> não autorizada nesta sessão) e variáveis de ambiente do app no Coolify (se `SECRET_KEY` e
> `ADMIN_SECRET` estão definidos). Ambos ficam como pendência de verificação (seção 6).

---

## 3. Achados

Severidade: **Alta** = risco de segurança, de dado ou de decisão errada; **Média** = não
conformidade com regra RM ou defeito funcional; **Baixa** = inconsistência documental.

### 3.1. Segurança e produto

| ID | Sev. | Achado | Evidência |
|:--:|:----:|--------|-----------|
| **S1** | Alta | **Varredura Trivy falhando há 3 semanas sem registro.** A base `php:8.6-apache` acumulou 135 CVEs corrigíveis (133 HIGH, 2 CRITICAL), entre elas OpenSSL (`libssl3t64`, CVE-2026-107494/124709), zstd (CVE-2026-124851) e `linux-libc-dev` (CRITICAL CVE-2026-139281). A imagem em produção é de 22/11 e carrega esses pacotes. Nenhum documento registra as falhas. | E7 |
| **S2** | Alta | **Segredos com fallback no código** (`config.php:18-19`): `SECRET_KEY` e `ADMIN_SECRET` têm valores padrão versionados em repositório. O admin compara senha em texto (`handlers.php:562,590`) e a senha mínima de estudante é 4 caracteres (`functions.php:547`). É o achado F1 da auditoria do planejamento; a **ação 6** segue ⬜. | código-fonte |
| **S3** | Média | **HTTP do EN_430 sem redirect**: *Always Use HTTPS* na Cloudflare pendente desde 2026-11-22 (ESTADO_ATUAL §8.5). HSTS mitiga após a primeira visita, mas o primeiro acesso em HTTP fica exposto. O mock já redireciona (301). | E5 |
| **P1** | Média | **Questão repetida na mesma prova.** O sorteio evita repetição por ID de registro (`handlers.php:241-270`), não por enunciado. Com ~5,7 cópias prefixadas por enunciado, a chance estimada de ao menos um enunciado repetido numa prova de 20 itens é de ~32%. O filtro de "não respondidas" também trata a variação prefixada como questão nova. | código-fonte + E8 |
| **P2** | Média | **Deploy com volume novo sobe com 495 questões, não 2.803**: o `entrypoint.sh` executa só `migrate.php`; os 2.803 registros dependem de `recriar_questoes.php`, que não está no fluxo automático nem no `docs/deploy/COOLIFY.md` como passo obrigatório. | E8, `docker/entrypoint.sh` |
| **P3** | Baixa | Os testes dependem do layout do repositório (`../../docs/juridico/…`): fora dele, 2 testes falham (`testPoliticaMarkdownDisponivelNoRepositorio` e um de rota da política). Não afeta produção, mas a suíte não é autocontida. | E1 (execução isolada inicial: 180 testes, 2 falhas) |

### 3.2. Governança e consistência (RM-01)

| ID | Sev. | Achado | Regra |
|:--:|:----:|--------|:-----:|
| **G1** | Alta | **`ESTADO_ATUAL.md` desatualizado** (última data 2026-11-22). Afirma "Deploy automático a cada push na `master`", mas o auto-deploy foi desativado em 2026-11-23 (CHANGELOG e PROGRESSO_PLANEJAMENTO ação 2). Também não registra o projeto Coolify `enfermagem` nem o mock publicado. | P2, P3, §8 |
| **G2** | Alta | **"2.803 questões" apresentado como número de itens** em `README.md` e `ESTADO_ATUAL.md` §4.1, quando há 495 enunciados únicos + prefixos textuais. O PRD e o plano de expansão já reconhecem isso; as fontes de verdade do produto, não. | C1, C6, proibição 5 e 7 |
| **G3** | Média | **Mesmo indicador com valores diferentes:** README diz 158 testes; ESTADO_ATUAL §4.2 diz 180 (correto, E2). ESTADO_ATUAL §4.2 lista 7 arquivos de teste e omite `InatividadeTest`; §4.3 diz 676 links verificados (hoje 957). | P2, proibição 7 |
| **G4** | Média | **Trabalho de conteúdo e governança vive só na branch do mock.** RM-02, RM-03, RM-04, pesquisas 03–08 e os painéis atualizados (6 commits, 119 arquivos) não estão na `master`. A `master` ainda mostra o painel de pesquisa antigo, e há duas "fontes de verdade" conforme a branch. | P2, §3 |
| **G5** | Média | **Cadência da RM-01 não cumprida:** nenhuma revisão semanal registrada em 30/11 e 07/12; nenhuma linha de histórico após 2026-11-23 em nenhum painel. | §8 |
| **G6** | Média | **G0-C (vence hoje) com critério reinterpretado sem decisão registrada.** O critério de saída exige banco, segredos e backup; o painel adia 3 dos 9 itens "para o G1 por decisão de escopo", sem registro da direção. Pela RM-01, o G0-C não pode passar a ✅ nesta data. | proibição 12, §13 |
| **G7** | Baixa | `pesquisas/RECURSOS_VISUAIS.md`: linha da matéria 03 declara **7 imagens (6 + 1 própria)**; há **8 (6 + 2 próprias)**. As linhas somam 36, mas o total declarado (37) está correto. O histórico do catálogo termina em "33 imagens" e não registra o banco da 08. | C5, P5 |
| **G8** | Baixa | `README.md` desatualizado na estrutura: não lista `pesquisas/`, `mockups/`, `docs/juridico/` nem as RM-02/03/04. | §6 (documento) |

### 3.3. Pesquisa e validação de conteúdo

| ID | Sev. | Achado | Evidência |
|:--:|:----:|--------|-----------|
| **V1** | Alta | **Validação humana parada.** Os 3 pacotes (01, 03, 04) estão "⛔ Não enviado", sem validador designado. Os prazos de parecer (2026-12-06 para 01; 2026-12-08 para 03 e 04) venceram sem envio e sem linha de histórico. Sem validação nenhuma matéria chega a ✅ (RM-01 §6), então **o avanço concluído permanece 0 / 17 (0,0%)**. | `pesquisas/**/validacao/README.md` |
| **V2** | Média | **Bloqueios sem dono e data.** A matéria 08 tem 5 unidades bloqueadas por fontes institucionais e a 07 tem a deduplicação bloqueada por falta de acesso ao banco. O painel registra o bloqueio, mas sem dono e sem data de revisão, como exige a RM-01 §4. | `pesquisas/PROGRESSO.md` §1 e §4 |
| **V3** | Baixa | Matérias 05, 07 e 08 em 🟪 ainda **sem pacote de validação** (01, 03 e 04 têm). | E9 |

### 3.4. Mockups e RM-03

| ID | Sev. | Achado | Evidência |
|:--:|:----:|--------|-----------|
| **R1** | Média | **Violação do critério M1 (sem rolagem horizontal)**. `/design-system/` tem 357 px de conteúdo a 320 px (URL longa em `<strong>` e tabela de exemplo). `/politica-de-privacidade/` tem 391 px a 320 e 360 px (URL e `privacidade@enfermagem.appservice.tec.br` sem quebra). A landing passa nas 8 larguras. Correção provável: `overflow-wrap: anywhere` em `a`/`strong` e tabela dentro de contêiner com `overflow-x: auto`. | E11 |
| **R2** | Média | **Sem registro de evidência da RM-03** para as 3 páginas publicadas: a RM-03 exige teste nas 8 larguras, zoom de 200% e registro (data, larguras e resultado). Só existe a instrução "Testar em 320, 360, 390…" dentro da página. | busca por `1920`/`scrollWidth` no repositório |

---

## 4. Andamento por frente (números com base explícita)

| Indicador | Valor verificado | Fonte |
|-----------|-----------------|-------|
| Matérias concluídas | 0 / 17 (0,0%) | `pesquisas/PROGRESSO.md` + V1 |
| Matérias com artefatos (🟪) | 6 / 17 (35,2%) | E9 |
| Campos de estágio iniciados | 0 / 4 (0,0%) | `pesquisas/PROGRESSO.md` §7 |
| Pacotes de validação enviados | 0 / 3 (0,0%) | V1 |
| Gates aprovados | 0 / 6 (0,0%) | `PROGRESSO_PLANEJAMENTO.md` §2 |
| Questões abertas decididas | 0 / 8 (0,0%) | idem §3 |
| Ações do plano de 15 dias concluídas | 2 / 6 (33,3%), prazo 2026-12-08 vencido | idem §4 |
| Checklist G0-C | 6 / 9 (66,6%), prazo 2026-12-11 | idem §5 |
| Testes automatizados | 180 / 180 passando (100,0%) | E1 |
| Links relativos | 957 / 957 íntegros (100,0%) | E3 |
| Enunciados únicos no banco do produto | 495 (2.803 registros com variação) | E8 |
| Imagens licenciadas ou próprias | 37 (33 + 4) | E10 |

> Correção de base (C4): o painel de pesquisa declara "6 / 17 (35,3%)". Pela regra C4 da RM-01
> (uma casa, sem arredondar para cima), 6 / 17 = 35,29… → **35,2%**. O mesmo vale para o
> checklist G0-C: 6 / 9 = **66,6%**.

**Risco de cronograma:** G0-A e G0-B vencem em **2026-12-18** e dependem de Q1–Q3 e Q6, todas 🟨.
A ação 3 (direção nomear donos e datas) não foi iniciada. Sem decisão até essa data, a Fundação
atrasa e, pelo roadmap único (§6 do painel de planejamento), o MVP inteiro desloca junto.

---

## 5. Pontos fortes confirmados

- Suíte automatizada íntegra em PHP 8.6.0 (180 testes, 469 asserções, 0 falhas) e links 100%.
- Produção com HSTS, CSP, bloqueio de `scripts/` e da política em Markdown, e cookie `Secure`.
- Isolamento real entre EN_430 (estacionado) e o novo projeto (app e domínio próprios).
- Contagens de artefatos dos painéis **conferem** com o disco (E9), e o total de imagens confere (E10).
- O planejamento já identifica corretamente a inflação do banco de questões (495 × 2.803).
- Rastreabilidade de fontes (RM-02) e de licenças de imagem (RM-04) com hash e vigência.

---

## 6. Recomendações priorizadas

| Prior. | Ação | Achados | Dono sugerido (RM-01 §12) |
|:------:|------|:-------:|---------------------------|
| 1 | Reconstruir a imagem com pacotes atualizados (`apt-get upgrade` ou base atualizada) e remover `linux-libc-dev` da camada final; rodar Trivy até passar e fazer um **deploy manual consciente** (o app está estacionado). Registrar no ESTADO_ATUAL. | S1 | Tech lead |
| 2 | Designar validador(a) para 01, 03 e 04, ou registrar ⛔ com dono e nova data para cada pacote. | V1, V2 | Direção / coordenação |
| 3 | Decidir Q1, Q2, Q3 e Q6 (ou registrar o adiamento do G0-A/B) antes de 2026-12-18. | G6, cronograma | Direção |
| 4 | Remover os fallbacks de segredo, falhar sem `SECRET_KEY`/`ADMIN_SECRET` no ambiente e elevar a senha mínima (ação 6, com teste). Conferir as variáveis no Coolify. | S2 | Tech lead |
| 5 | Atualizar `ESTADO_ATUAL.md` e `README.md`: auto-deploy desligado, projeto `enfermagem`, 495 enunciados / 2.803 registros, 180 testes, 8 arquivos de teste, 957 links. | G1, G2, G3, G8 | Tech lead |
| 6 | Integrar à `master` o conteúdo de pesquisa e governança (RM-02/03/04, painéis), separando-o do código do mock, ou declarar formalmente a branch como fonte de verdade. | G4 | Tech lead + responsável de conteúdo |
| 7 | Sortear por enunciado-base (agrupar variações) e incluir `recriar_questoes.php`, ou a deduplicação, no fluxo de deploy. | P1, P2 | Tech lead |
| 8 | Corrigir o transbordo a 320/360 px no mock e registrar a evidência da RM-03 (8 larguras e zoom de 200%). | R1, R2 | Front-end |
| 9 | Ativar *Always Use HTTPS* na Cloudflare para `en430.appservice.tec.br`. | S3 | Tech lead |
| 10 | Corrigir a linha 03 de `RECURSOS_VISUAIS.md`, os percentuais (C4) e retomar a revisão semanal. | G5, G7 | Responsável de conteúdo |

**Prazo de correção das divergências documentais (RM-01 §10):** até 5 dias úteis → **2026-12-18**.

---

## 6.1 Status dos achados após a auditoria (atualizado em 2026-12-11)

O texto das seções 1 a 6 registra o estado **no momento da auditoria** e não foi alterado. Esta
tabela registra o que mudou depois, no mesmo dia.

| Achado | Status | Evidência |
|--------|--------|-----------|
| S1 — Trivy falhando | ✅ Corrigido e publicado | PR #1 (merge `43d98e8`, `master`): imagem sem toolchain, Trivy 0 HIGH/CRITICAL |
| S2 — Segredos com fallback | ✅ Corrigido e publicado | PR #2 (merge `7a873c2`, `master`): sem valor padrão, `hash_equals`, admin desativado sem `ADMIN_SECRET` (≥ 12 caracteres); deploy verificado. A senha mínima de estudante (4) segue aberta |
| G1, G3 — `ESTADO_ATUAL` desatualizado | ✅ Corrigido | PR #3 (merge `d9fc2a8`, `master`): deploy manual, commit publicado, 186 testes / 485 asserções |
| R1, R2 — Rolagem horizontal e evidência RM-03 | ✅ Corrigido e publicado | PR #5 (merge `6b48763`): 30/30 OK local e 24/24 OK no site publicado após deploy manual; evidência em `EVIDENCIA_RM-03_MOCKUPS_2026-12-11.md` |
| V1 — Validação humana parada | 🟦 Parcial | PR #4 (merge `7b5e475`): 13 fontes ⚪ do MVP conferidas e pacotes 05, 07 e 08 criados; **nenhum pacote enviado** e validador ainda não designado |
| S3, P1, P2, P3, G2, G4–G8 | ⬜ Abertos | Sem alteração |

**Achado novo (N1, média):** o app do mock no Coolify não tem integração nem webhook do GitHub. O
merge na `mock/landing-enfermagem` **não** publica sozinho; os deploys foram manuais. A
documentação que dizia "auto-deploy" estava errada.

## 7. Controle

| Data | Item | Etapa | Resultado |
|------|------|-------|-----------|
| 2026-12-11 | Repositório completo | Auditoria geral | 19 achados (5 altos, 10 médios, 4 baixos) em 4 frentes; evidências E1–E12 reproduzidas; nenhum estado alterado |
| 2026-12-11 | Achados S1, S2, G1, G3, R1, R2, V1 | Acompanhamento | Seção 6.1 adicionada: 6 achados corrigidos (PRs #1, #2, #3, #5), V1 parcial (PR #4) e achado novo N1 (deploy do mock não automático) |
