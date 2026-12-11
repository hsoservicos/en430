# Pacote de Revisão Técnica e Pedagógica — Matéria 07 (Fundamentos e Semiotécnica)

| Campo | Valor |
|---|---|
| **Versão do pacote** | 1.0 |
| **Preparado em** | 2026-12-11 |
| **Estado do envio** | ⛔ **Não enviado** — aguardando designação do(a) enfermeiro(a) e do(a) educador(a) |
| **Destinatários** | [enfermeiro(a) revisor(a) com inscrição ativa no COREN] · [pedagogo(a)/designer instrucional] |
| **Remetente** | Humberto Santos de Oliveira — mantenedor do projeto |
| **Prazo sugerido para o parecer** | **15 dias corridos a partir do envio** (cláusula 9 do termo de adesão); risco grave em 24h |
| **Referência** | branch `pesquisas/fontes-e-validacao-mvp` (registrar o hash do commit no envio) |
| **Release** | MVP (2026-12-18 → 2027-03-12) |
| **Status da matéria** | 🟪 Em revisão — não concluída até o parecer registrado |

> Este pacote é o **envelope de envio**: reúne artefatos, ordem de leitura, perguntas que se espera
> ver respondidas e critério de conclusão. Ele **não** substitui o parecer.

---

## 1. O que vai no envio

| # | Artefato | Linhas | Papel na revisão |
|:-:|----------|:------:|------------------|
| 1 | [`../README.md`](../README.md) | 88 | Escopo, 12 unidades, critérios e registro |
| 2 | [`../artefatos/ficha_materia.md`](../artefatos/ficha_materia.md) | 110 | Competência, objetivos, 12 unidades, 120h e 400 itens |
| 3 | [`../artefatos/mapa_unidades.md`](../artefatos/mapa_unidades.md) | 177 | Conteúdo, prática, evidência e erro comum por unidade |
| 4 | [`../artefatos/matriz_competencias.md`](../artefatos/matriz_competencias.md) | 74 | Competências, Bloom e limites de escopo |
| 5 | [`../artefatos/proposta_itens.md`](../artefatos/proposta_itens.md) | 146 | 400 itens especificados (37% aplicar + analisar) |
| 6 | [`../artefatos/proposta_materiais.md`](../artefatos/proposta_materiais.md) | 115 | Checklists de procedimento, fichas e casos |
| 7 | [`../fontes/README.md`](../fontes/README.md) | 107 | 21 fontes com vigência e links conferidos |
| 8 | [`../imagens/README.md`](../imagens/README.md) | 74 | Banco de 7 imagens (RM-04) |

**Total: 8 arquivos, 891 linhas.**

### 1.1 Situação das fontes no envio

| Fonte | Situação em 2026-12-11 |
|-------|------------------------|
| F6 — Portaria 529/2013 (PNSP) | 🟢 texto original aberto; ⚪ redação consolidada (PC nº 5/2017) se algum item citar artigo |
| F7 — Protocolos Básicos do MS | 🟢 Portaria 2.095/2013 aberta; ⚪ Portaria 1.377/2013 e o texto de cada protocolo usado |
| F17 — Diretriz de coberturas | ⚪ não localizada; o limite de escopo passa a vir de F20 |
| F18 — Manual de coleta do laboratório | ⚪ depende de Q1 (instituição) |
| F19 — Checagem e registro | 🔵 resolvida: **não há resolução COFEN própria**. Base: Res. 736/2024 (F3) e Pareceres COFEN 14/2024 e 11/2026 |
| F20 — Res. COFEN 787/2025 (nova) | 🟢 lesões cutâneas; revoga a Res. 567/2018 |

**Atenção para U7 e U10:** pela Res. COFEN 787/2025, selecionar, indicar e prescrever cobertura é
do **enfermeiro** (art. 4º). O técnico executa o cuidado "conforme prescrição e supervisão do
enfermeiro". A matriz já trata "escolher cobertura sem prescrição" como erro (U10). O revisor deve
confirmar que nenhum item pede ao técnico que escolha a cobertura.

### 1.2 O que **não** está no pacote

- Os **400 itens** existem como especificação, não como questões redigidas.
- A **deduplicação** dos 2.803 registros do banco atual (~495 enunciados únicos) não foi feita.
- Os **materiais** estão propostos, não produzidos.

---

## 2. Ordem de leitura sugerida

| Etapa | Ler | Tempo | Pergunta que orienta |
|:-----:|-----|:-----:|----------------------|
| 1 | `README.md` | 10 min | O escopo corresponde ao que se espera do técnico? |
| 2 | `ficha_materia.md` | 20 min | Objetivos observáveis e no nível certo? |
| 3 | `mapa_unidades.md` | 50 min | As 12 unidades cobrem a ementa? As técnicas estão corretas? |
| 4 | `matriz_competencias.md` | 15 min | Os limites de escopo do técnico estão corretos? |
| 5 | `proposta_itens.md` | 30 min | A distribuição mede o que os objetivos prometem? |
| 6 | `proposta_materiais.md` | 25 min | Os checklists são executáveis em laboratório e estágio? |
| 7 | `fontes/README.md` | 20 min | Normas vigentes e links oficiais? |

**Total estimado: 2h50.**

---

## 3. Perguntas para o(a) enfermeiro(a) revisor(a)

Responder com **concordo / ajustar / discordar** e justificativa curta.

1. **Processo de Enfermagem (U1):** o papel do técnico na Res. COFEN 736/2024 está correto (checar
   prescrição e anotar; a Evolução é do enfermeiro)?
2. **Sinais vitais (U2):** valores de referência, manguito e técnica de PA (Diretriz SBC 2020)
   estão corretos para adulto?
3. **Lesão por pressão (U7):** estágios e prevenção estão corretos? Algum item leva o técnico a
   estadiar ou prescrever cobertura sozinho?
4. **Curativos (U10):** a técnica é segura e respeita a Res. COFEN 787/2025?
5. **Sondagens (U9):** técnica, fixação e cuidados com SVD seguem o Protocolo ANVISA 2025 (ITU-AC)?
   Que procedimentos de sondagem são privativos do enfermeiro?
6. **Coleta de exames (U11):** sem manual de laboratório (F18), o conteúdo genérico é seguro?
7. **Segurança do paciente (U12):** quais protocolos do MS devem ser citados (F7)?
8. **Checagem:** a regra "checar imediatamente, não no fim do plantão" (Parecer 11/2026) deve
   entrar nos itens?

## 4. Perguntas para o(a) educador(a)/designer instrucional

1. Os objetivos são observáveis e avaliáveis no nível do técnico?
2. A progressão U1–U12 respeita os pré-requisitos (01, 03, 05)?
3. A distribuição de Bloom (37% aplicar + analisar) é adequada para 120h?
4. Os checklists servem como evidência em laboratório e estágio?
5. Há barreira de acessibilidade ou linguagem que exclua estudantes?

---

## 5. Critério de parecer

| Resultado | Efeito |
|-----------|--------|
| **Aprovado sem ressalva** | Matéria pode ir para ✅ após registro do parecer e da deduplicação |
| **Aprovado com correções** | Permanece 🟪 até as correções serem aplicadas e registradas |
| **Rejeitado** | Volta a 🟦 com plano de correção e novo prazo |

Registrar o parecer como **linha nova** no histórico da matéria e em `pesquisas/PROGRESSO.md`,
conforme a RM-01 (append-only). Não alterar para ✅ sem o registro.

## 6. Limitações declaradas

- A pesquisa foi assistida por IA; **não** houve validação humana ainda.
- Os anexos dos protocolos do MS (2013) não foram abertos; só as portarias de aprovação.
- F17 (diretriz de coberturas) e F18 (laboratório) continuam ⚪.
- O parecer avalia **especificação**, não produto final.

## 7. Como devolver

1. Abrir issue ou pull request citando **arquivo + seção** (ex.: `mapa_unidades.md`, U9).
2. Anexar o parecer com os achados classificados (alto/médio/baixo) e a decisão.
3. Registrar a devolutiva no histórico da matéria, sem apagar linhas anteriores.
