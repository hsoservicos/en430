# ADR-002 — EN_430 estacionado; foco na elaboração do projeto enfermagem

| Campo | Valor |
|-------|-------|
| **Data da decisão** | 2026-12-11 |
| **Decidido por** | Humberto Santos de Oliveira — mantenedor do projeto |
| **Estado** | ✅ Aprovada |
| **Relacionada a** | [ADR-001](INFRAESTRUTURA_NOVO_PROJETO.md) (infraestrutura isolada; EN_430 estacionado) · [PROGRESSO_PLANEJAMENTO](PROGRESSO_PLANEJAMENTO.md) |
| **Substitui** | nada; **reafirma e amplia** o ADR-001 |

---

## 1. Contexto

- O **EN_430** (`https://en430.appservice.tec.br`, Coolify app `2iweyqxekxmminhiwgyv5bvk`) é o
  sistema de avaliação da disciplina *Introdução à Enfermagem*: 495 questões, 10 módulos, 195 testes.
  Está **estacionado desde 2026-11-23** (auto-deploy desligado, etiqueta `estacionado`).
- O **projeto enfermagem** é o produto novo de apoio à formação do Técnico em Enfermagem
  (PRD, roadmap de 44 semanas, MVP com as matérias 03, 05, 07 e 08, release R1 com 01, 04 e 10).
  Já tem pesquisa de 6 das 17 matérias, mockups publicados em
  `https://enfermagem.appservice.tec.br/`, infraestrutura isolada e as ferramentas BMAD e Waves
  instaladas para elaborar as aplicações Web.
- Em 2026-12-11 o EN_430 recebeu manutenção corretiva (imagem sem CVEs, segredos sem valor padrão,
  banco canônico e sorteio sem questão repetida). Isso mostrou que o estacionamento precisava de uma
  **fronteira escrita** do que ainda pode mudar.

## 2. Decisão

1. **O EN_430 fica estacionado.** Continua no ar, **sem evolução funcional**, sem exclusão e sem
   compartilhar banco, volume, credenciais ou pipeline com o projeto enfermagem.
2. **O esforço de elaboração passa a ser do projeto enfermagem:** planejamento, pesquisa,
   validação de conteúdo, design e desenvolvimento das aplicações Web, com o BMAD e o Waves.
3. O EN_430 passa a ter **apenas manutenção**, nos limites da seção 3.

## 3. O que o EN_430 pode receber

| Permitido (manutenção) | Não permitido |
|------------------------|---------------|
| Correção de vulnerabilidade (Trivy, CVE, base da imagem, dependências) | Novos recursos, telas ou módulos |
| Segurança: segredos, autenticação, cabeçalhos, HTTPS, senha mínima | Novas questões, novos conteúdos ou novas matérias |
| Disponibilidade: erro que derruba ou degrada o serviço, backup, volume | Redesign ou mudança de identidade visual |
| Privacidade (LGPD): consentimento, retenção, exclusão de conta | Reaproveitar o banco, o volume ou os segredos no projeto novo |
| Erro de funcionamento que cause resultado incorreto ao estudante | Religar o auto-deploy |

**Como mudar o EN_430:** PR em rascunho, teste, entrada no CHANGELOG e deploy **manual**
(`coolify deploy uuid 2iweyqxekxmminhiwgyv5bvk`), registrado no `ESTADO_ATUAL.md`. Qualquer outra
mudança exige um novo registro que revogue este.

## 4. Consequências

- **Tempo e agentes** (BMAD, Waves, pesquisa) são aplicados ao projeto enfermagem; o EN_430 deixa
  de competir por prioridade.
- **O que continua rodando no EN_430:** o workflow semanal *Segurança da imagem* (Trivy) e o
  `/politica-de-privacidade`. Alerta vermelho no Trivy é manutenção permitida.
- **Pendências do EN_430 que seguem como manutenção** (não são metas de produto):
  - *Always Use HTTPS* na Cloudflare (S3);
  - remover a `SECRET_KEY` sem uso do Coolify;
  - elevar a senha mínima de estudante (hoje 4 caracteres);
  - P3 (testes dependem do layout do repositório), de baixa prioridade.
- **Materiais do EN_430** (`materiais/`, PDFs, base de questões): servem de **fonte de consulta** à
  pesquisa do projeto enfermagem, nunca de conteúdo pronto. Vale a RM-02: nada entra em item sem
  fonte aberta, datada e validação humana.

## 5. O que esta decisão não resolve

- **Onde fica o código do projeto enfermagem:** hoje ele convive neste repositório
  (`pesquisas/`, `mockups/`, `_bmad/`). Mover para repositório próprio, ou repontar o app do mock
  para a `master`, continua em aberto (ver `ESTADO_ATUAL.md` §12).
- As **questões abertas Q1 a Q8** do [PROGRESSO_PLANEJAMENTO](PROGRESSO_PLANEJAMENTO.md), em
  especial **Q1** (qual PPC/instituição) e **Q6** (validação por enfermeiros).
- O **envio dos pacotes de validação** do MVP (03, 05, 07, 08), que depende de designar os
  revisores.

## 6. Reversão

Reativar a evolução do EN_430 exige um novo ADR que cite este, com justificativa e escopo. Enquanto
isso, o estado vigente é o desta decisão.
