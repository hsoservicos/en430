# Retomada — onde paramos (2026-12-12, fim da sessão)

**Leia primeiro:** [`PROGRESSO.md`](PROGRESSO.md) (painel) · [`RECURSOS_VISUAIS.md`](RECURSOS_VISUAIS.md) (imagens) ·
[`../docs/GOVERNANCA_PROGRESSO.md`](../docs/GOVERNANCA_PROGRESSO.md) (RM-01).
Este arquivo é um **ponto de retomada**: não substitui o `PROGRESSO.md`, que é a fonte de verdade.

## 1. Momento atual

| Item | Situação |
|------|----------|
| EN_430 (produção) | **Estacionado** (ADR-002); só manutenção. Produção em `53e5944` |
| Foco | **Projeto enfermagem** (PostgreSQL 18, infra isolada, ADR-001) |
| `master` | `4e85433`: PRs #1 a #17 mesclados; workflows "Banco de dados" e "Segurança da imagem" verdes |
| Banco | 6 migrations, `banco/migrar.php`, 24 + 7 testes, seed do currículo do Módulo I, CI (`banco/ci/rodar.sh`). **Coolify/PostgreSQL real: não criado** |
| Pesquisa | **9 de 17** matérias com artefatos (🟪), **0 concluídas (✅)**, 0 pareceres humanos, **0 pacotes enviados** |
| Imagens | 9 bancos, 60 imagens (38 licenciadas + 22 próprias), 49 pares matéria-unidade |

## 2. PRs abertos (rascunho; o merge é do mantenedor)

| PR | Conteúdo | Observação |
|----|----------|------------|
| **#18** | Módulo I: bancos de imagens e pacotes de validação de 02 e 06 | Base `master` |
| **#19** | Matéria 09: fontes, ficha, mapa, matriz, 150 itens, materiais, 10 figuras e pacote de validação | **Empilhado no #18**. Após mesclar o #18, trocar a base do #19 para `master` |

Ordem: mesclar #18 → trocar base do #19 → mesclar #19.

## 3. Matéria 09 (feita nesta sessão)

- 14 fontes; textos lidos: RDC 503/2021 (parcial), anexo da Res. COFEN 453/2014, Voto 075/2021, lista Anvisa de 2022, Nota Técnica CFN 165/2026.
- **Achado central:** a RDC 503 (art. 238) põe a administração da NE com o **enfermeiro**; o técnico atua **por delegação** (COFEN 453). A matéria ensina o limite; a matriz §4 tem o quadro "quem faz o quê".
- **Portaria 272/1998 (TNP):** situação incerta (revogada pela RDC 454/2020; restabelecimento proposto no Voto 075/2021; o ato **não foi aberto**). Não citar requisitos dela.
- A Norma do COFEN cita a RDC 63/2000 (revogada) e tem faixas de osmolaridade inconsistentes: **não repetir esses números**.
- Sem IMC, metas glicêmicas nem tempo de infusão: fontes não localizadas.
- Imagens: 10 SVGs próprios; 2 fotos de bomba enteral descartadas por marca em destaque. Erro meu achado e corrigido (art. 268: devolver a NE e registro pelo enfermeiro).
- Status 🟪 = artefatos + imagens + pacote **não enviado**. Não é validação.

## 4. Próximos passos (em ordem sugerida)

1. **Mesclar #18 e #19** (mantenedor). Depois, atualizar `docs/ESTADO_ATUAL.md` (ainda reflete 2026-12-11).
2. **Designar revisores e enviar os pacotes** (nenhum foi enviado): 01 a 09; a 06 exige psicólogo(a); a 09 exige enfermeiro de terapia nutricional e nutricionista. Registrar o hash do `master` no envio. Prazo: 15 dias corridos **a contar do envio real**.
3. **Fontes da 09 a abrir:** a RDC que restabeleceu a Portaria 272/1998; a diretriz BRASPEN de enfermagem (só resumo lido); o conteúdo do Guia Alimentar; IDDSI; Lei 8.234/1991; Portaria MS 343/2005; IMC de adultos e idosos (o PDF do SISVAN de 2011 só trata de crianças; a página oficial indica atualização em 2023).
4. **Seguir a pesquisa:** matéria **10 (Clínica Médica)**, que depende de 07, 08 e 09, ou concluir o Módulo I. Abrir o banco de imagens **junto** com a pesquisa (regra do catálogo).
5. **Itens:** só redigir os 1.350 itens previstos do Módulo I **depois** dos pareceres.
6. **Banco real:** criar o serviço PostgreSQL no Coolify só com aprovação do mantenedor e as decisões **D1 (retenção de backup), D3 (bucket), D4 (DPO e base legal para menores), D5 (onde mora o código), D6 (pseudonimização), D7 (prazo da `auditoria`), D8 (prazo dos `eventos_aprendizagem`)**. Ver a tabela de decisões em [`../docs/planejamento/DICIONARIO_DE_DADOS.md`](../docs/planejamento/DICIONARIO_DE_DADOS.md) e a pesquisa de persistência.
7. **Decisão pendente:** o que fazer com a branch `mock/landing-enfermagem` (recomendação: apontar o app do Coolify para `master`).
8. **BMAD no checkout principal:** `git pull`, `sh ~/.local/bin/waves-wire-project.sh .`, abrir `claude` uma vez na raiz.

## 5. Regras que valem na próxima sessão

- Nenhum status passa de 🟪 sem parecer humano; percentuais nunca arredondam para cima (C4); histórico é append-only (RM-01).
- Fonte só recebe 🟢 com texto aberto, datado e vigência conferida (RM-02).
- Imagem: licença aceita, sem paciente identificável, sem marca em destaque, figuras de IA só como esquema rotulado (RM-04).
- Sem merge, sem push na `master`, sem ação externa ou destrutiva sem autorização; sudo só com aprovação (CLAUDE.md global).

## 6. Ferramentas e armadilhas

- PDFs oficiais: o agente de leitura não os lê. Baixar com `curl` e extrair com `pdftotext -layout` num contêiner Alpine (`apk add poppler-utils`, como root).
- SVG: `rsvg-convert` num contêiner Alpine como root, devolvendo a posse com `chown`. A API do Commons dá 429 em rajada: espaçar os pedidos.
- O gerador de figuras e os scripts de imagem ficaram na pasta temporária da sessão e **não** estão no repositório. Se for preciso refazer as figuras, escrever outro gerador ou editar os SVG.
- `php:8.6-cli` não tem `mbstring`.

## 7. Registro

| Data | Ação |
|------|------|
| 2026-12-12 | Ponto de retomada criado ao fim da sessão (matéria 09 em 🟪; #18 e #19 abertos em rascunho) |
