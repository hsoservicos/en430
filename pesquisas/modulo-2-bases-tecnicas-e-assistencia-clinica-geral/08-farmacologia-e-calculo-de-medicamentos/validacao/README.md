# Pacote de Revisão Técnica e Pedagógica — Matéria 08 (Farmacologia e Cálculo de Medicamentos)

| Campo | Valor |
|---|---|
| **Versão do pacote** | 1.0 |
| **Preparado em** | 2026-12-11 |
| **Estado do envio** | ⛔ **Não enviado** — aguardando designação do(a) enfermeiro(a) e do(a) educador(a) |
| **Destinatários** | [enfermeiro(a) revisor(a) com inscrição ativa no COREN] · [pedagogo(a)/designer instrucional] · recomendado: [farmacêutico(a) para U5–U8] |
| **Remetente** | Humberto Santos de Oliveira — mantenedor do projeto |
| **Prazo sugerido para o parecer** | **15 dias corridos a partir do envio** (cláusula 9 do termo de adesão); risco grave em 24h |
| **Referência** | branch `pesquisas/fontes-e-validacao-mvp` (registrar o hash do commit no envio) |
| **Release** | MVP (2026-12-18 → 2027-03-12) |
| **Status da matéria** | 🟪 Em revisão — não concluída até o parecer registrado |

> Este pacote é o **envelope de envio**: reúne artefatos, ordem de leitura, perguntas que se espera
> ver respondidas e critério de conclusão. Ele **não** substitui o parecer.
>
> **Risco desta matéria:** erro de cálculo ou de dose causa dano direto ao paciente. Todo número
> deve ser conferido pelo revisor, não só o raciocínio.

---

## 1. O que vai no envio

| # | Artefato | Linhas | Papel na revisão |
|:-:|----------|:------:|------------------|
| 1 | [`../README.md`](../README.md) | 88 | Escopo, 11 unidades, bloqueios e registro |
| 2 | [`../artefatos/ficha_materia.md`](../artefatos/ficha_materia.md) | 97 | Competência, objetivos, 70h e 300 itens |
| 3 | [`../artefatos/mapa_unidades.md`](../artefatos/mapa_unidades.md) | 154 | Conteúdo, prática, evidência e erro comum por unidade |
| 4 | [`../artefatos/matriz_competencias.md`](../artefatos/matriz_competencias.md) | 71 | Competências, Bloom e limites de escopo |
| 5 | [`../artefatos/proposta_itens.md`](../artefatos/proposta_itens.md) | 130 | 300 itens especificados e exemplares |
| 6 | [`../artefatos/proposta_materiais.md`](../artefatos/proposta_materiais.md) | 78 | Materiais e atividades |
| 7 | [`../artefatos/tabela_formulas.md`](../artefatos/tabela_formulas.md) | 60 | Fórmulas de cálculo, unidades e arredondamento |
| 8 | [`../fontes/README.md`](../fontes/README.md) | 94 | 16 fontes, números fixados e links conferidos |
| 9 | [`../imagens/README.md`](../imagens/README.md) | 107 | Banco de 4 imagens (RM-04) |

**Total: 9 arquivos, 879 linhas.**

### 1.1 Situação das fontes e das unidades no envio

| Fonte | Situação em 2026-12-11 | Unidade |
|-------|------------------------|---------|
| F5 — Protocolo de medicação (Portaria 2.095/2013) | 🟢 **nove certos** conferidos no cartaz ANVISA/GGTES; ⚪ anexo integral não aberto | U4 **desbloqueada** |
| F7 — VigiMed | 🟢 fluxo conferido (medicamentos e vacinas); ⚪ responsável local depende de Q1 | U9 |
| F12 — RENAME | 🟢 RENAME 2024 é a edição mais recente no portal do MS | U8 **desbloqueada** |
| F13 — Bulário Eletrônico | 🟢 sistema conferido; abrir a bula de cada medicamento ao redigir o item | U8 |
| F8 — Lista de alta vigilância | ⚪ não há lista nacional única; depende de Q1 | U10 **bloqueada** |
| F15, F16 — Diluição e manual da bomba | ⚪ dependem de Q1 e do equipamento | U6, U7 **bloqueadas** |

**Decisão a confirmar:** a pesquisa adota os **nove certos** da ANVISA (paciente, medicamento, via,
hora, dose, documentação/registro, razão/orientação, forma e resposta). O Parecer COFEN 11/2026
cita "13 certos" de um artigo de 2025. Pela hierarquia de fontes da RM-02, a lista oficial prevalece.

### 1.2 O que **não** está no pacote

- Os **300 itens** existem como especificação, não como questões redigidas.
- U6, U7 e U10 (74 itens) têm só exemplares de formato, porque dependem de fontes institucionais.
- Os **materiais** estão propostos, não produzidos.

---

## 2. Ordem de leitura sugerida

| Etapa | Ler | Tempo | Pergunta que orienta |
|:-----:|-----|:-----:|----------------------|
| 1 | `README.md` | 10 min | O escopo e os bloqueios estão claros? |
| 2 | `ficha_materia.md` | 15 min | Objetivos observáveis e no nível do técnico? |
| 3 | `mapa_unidades.md` | 40 min | As 11 unidades cobrem a ementa? |
| 4 | `tabela_formulas.md` | 20 min | **Toda** fórmula, unidade e regra de arredondamento está correta? |
| 5 | `proposta_itens.md` | 30 min | Os gabaritos dos exemplares conferem? |
| 6 | `matriz_competencias.md` | 15 min | Os limites de escopo do técnico estão corretos? |
| 7 | `fontes/README.md` | 20 min | Normas vigentes e números fixados conferem? |

**Total estimado: 2h30.**

---

## 3. Perguntas para o(a) enfermeiro(a) revisor(a)

Responder com **concordo / ajustar / discordar** e justificativa curta.

1. **Certos (U4):** a lista de nove certos da ANVISA deve ser a referência do curso?
2. **Cálculo (U5):** as fórmulas e os exemplos estão corretos? A regra de arredondamento é segura?
3. **Gotejamento (U7):** os fatores de equipo (macro e microgotas) estão corretos?
4. **Vias (U3):** sítios, volumes máximos e calibres de agulha estão corretos para adulto?
5. **Classes (U8):** os nomes seguem a DCB e a RENAME 2024? Algum efeito ou RAM está sem bula?
6. **Farmacovigilância (U9):** o fluxo VigiMed e o papel do Núcleo de Segurança do Paciente estão
   corretos para o técnico?
7. **Limite de escopo:** algum item leva o técnico a alterar dose, trocar via ou administrar sem
   prescrição?
8. **Checagem:** a regra "checar imediatamente após administrar" (Parecer COFEN 11/2026) deve
   entrar em U4?

## 4. Perguntas para o(a) educador(a)/designer instrucional

1. A progressão de dificuldade do cálculo (U5) é adequada a quem não domina regra de três?
2. Os itens de cálculo pedem unidade e conferência, não só o número?
3. A carga de 70h é executável com três unidades dependentes de fonte institucional?
4. Há barreira de acessibilidade (notação matemática, tabelas) que exclua estudantes?

---

## 5. Critério de parecer

| Resultado | Efeito |
|-----------|--------|
| **Aprovado sem ressalva** | Matéria pode ir para ✅ após registro do parecer e liberação de U6, U7 e U10 (Q1) |
| **Aprovado com correções** | Permanece 🟪 até as correções serem aplicadas e registradas |
| **Rejeitado** | Volta a 🟦 com plano de correção e novo prazo |

Registrar o parecer como **linha nova** no histórico da matéria e em `pesquisas/PROGRESSO.md`,
conforme a RM-01 (append-only). Não alterar para ✅ sem o registro.

## 6. Limitações declaradas

- A pesquisa foi assistida por IA; **não** houve validação humana ainda.
- O anexo integral do protocolo de medicação (2013) não foi aberto; a lista de certos vem do
  cartaz oficial da ANVISA.
- A Portaria GM/MS 6.324/2024 (RENAME 2024) foi citada por fonte secundária e não foi aberta.
- O parecer avalia **especificação**, não produto final.

## 7. Como devolver

1. Abrir issue ou pull request citando **arquivo + seção** (ex.: `tabela_formulas.md`, linha da fórmula).
2. Anexar o parecer com os achados classificados (alto/médio/baixo) e a decisão.
3. Registrar a devolutiva no histórico da matéria, sem apagar linhas anteriores.
