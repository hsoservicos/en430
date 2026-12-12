# Proposta de Materiais — 02 Microbiologia e Parasitologia

**Data:** 2026-12-12 · **Status:** 🟪 em revisão · **CH:** 45h
**Regra:** todo material cita a fonte e a data de consulta; nenhuma figura de terceiros é reproduzida
(RM-02 §5). Ilustração obrigatória pela RM-04: **banco de imagens ainda não criado** (pendência 1).

---

## 1. Inventário por unidade

| # | Unidade | Leitura | Checklist | Caso | Flashcards | Prática |
|:-:|---------|---------|-----------|------|------------|---------|
| 1 | Introdução | 6 min | — | 1 | 8 | quadro comparativo |
| 2 | Microbiota | 5 min | — | 1 | 6 | — |
| 3 | Transmissão | 9 min | M1 (cadeia) | 2 | 12 | cadeia num caso |
| 4 | Bactérias | 8 min | — | 1 | 10 | — |
| 5 | Vírus | 8 min | — | 1 | 10 | — |
| 6 | Fungos | 5 min | — | 1 | 6 | — |
| 7 | Parasitologia | 8 min | — | 1 | 10 | esquema do ciclo |
| 8 | Resistência | 7 min | — | 2 | 8 | — |
| 9 | Prevenção | 10 min | M2 (o que comunicar), M3 (caderneta) | 3 | 12 | escolher a medida |

**Totais:** 9 leituras (66 min), 3 checklists, 13 casos curtos, 82 flashcards, 3 práticas.

## 2. Especificação dos materiais

| Tipo | Formato | Extensão | Acessibilidade | Fonte |
|------|---------|----------|----------------|-------|
| Leitura | HTML responsivo | 600–900 palavras | texto puro, sem texto em imagem | F1–F11 |
| Checklist | HTML imprimível + tela | 1 página | alto contraste, caixas ≥ 24 px | F1, F2, F6 |
| Caso | texto curto + 3 perguntas | 150–250 palavras | alternativa textual a qualquer figura | fonte da unidade |
| Flashcard | frente/verso | 1 conceito | leitor de tela compatível | fonte da unidade |
| Prática | roteiro de 1 página | passos curtos | instrução numerada | fonte + protocolo local |

**Mídia:** vídeo é opcional e só com roteiro escrito equivalente, legenda descritiva e licença.

## 3. Checklists (conteúdo mínimo)

### M1 — Cadeia de transmissão (U3)
1. Qual é o **agente**?  2. Onde ele fica (**reservatório**)?  3. Como **sai**?  4. Qual a **via**?
5. Por onde **entra**?  6. Quem é o **hospedeiro suscetível**?  7. Que medida corta cada elo?

### M2 — O que comunicar ao enfermeiro (U9)
Sinal novo de infecção · caso que lembra doença de notificação · paciente que recusa ou interrompe
antimicrobiano · acidente com material biológico · falha de EPI ou de higiene observada.
*(Lista final a validar com o enfermeiro; a lista de notificação vigente é a de F1.)*

### M3 — Conferência de caderneta de vacinação (U9)
1. Identificar o paciente.  2. Ler a caderneta.  3. Comparar com o calendário **vigente** (F6).
4. Registrar o que falta.  5. Comunicar ao enfermeiro/sala de vacina.
*(Idades e doses não são fixadas aqui: dependem do calendário do dia.)*

## 4. Produção e licenças

- Texto próprio, citando as fontes; figuras **próprias** (cadeia, ciclos) ou de banco **licenciado** (RM-04).
- Esquemas e ciclos com versão em passos numerados e `alt`.
- Responsivo de 320 px a 1920 px (RM-03).

## 5. Pendências

1. ~~Banco de imagens (RM-04)~~ **criado em 2026-12-12** (7 imagens; ver §6). Falta: revisão das figuras próprias pelo enfermeiro, ciclo do parasito em português e foto própria da caderneta de vacinação.
2. Definir a lista de agentes de U4 e U5 com o enfermeiro revisor.
3. Revisão técnica e pedagógica de todos os materiais.
4. Teste de acessibilidade com leitor de tela.

## 6. Imagens previstas (RM-04)

Banco em [`../imagens/README.md`](../imagens/README.md): 7 imagens (5 licenciadas, 2 próprias) e licenças conferidas
em 2026-12-12. Uso previsto por material:

| Material | Unidade | Imagem |
|----------|:-------:|--------|
| Leitura e checklist M1 (cadeia de transmissão) | U3 | `fig_cadeia_transmissao.svg` |
| Leitura de bactérias de interesse clínico | U4 | `gram_positivos_cocos.jpg` |
| Leitura de vírus de interesse clínico | U5 | `virus_influenza_microscopia.jpg` |
| Leitura de fungos | U6 | `fungo_candida_gram.jpg` |
| Leitura e caso de parasitologia | U7 | `vetor_aedes_aegypti.jpg`, `ciclo_ascaris.png` |
| Leitura de resistência antimicrobiana | U8 | `fig_resistencia_antimicrobiana.svg` |
| Checklist M2 e prática de higiene (U9) | U9 | reaproveita o banco da matéria 03 (higiene das mãos e cinco momentos) |

Toda imagem tem `alt` e legenda no manifesto; nenhuma informação essencial fica só na imagem (RM-03).
