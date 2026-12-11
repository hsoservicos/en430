# 08 — Farmacologia e Cálculo de Medicamentos

| Campo | Valor |
|-------|-------|
| Módulo | II — Bases Técnicas e Assistência Clínica Geral |
| Carga horária de referência | 70h |
| Itens-alvo | 300 |
| Prioridade | Alta |
| Cobertura atual no projeto | 🟪 parcial reaproveitável (conteúdo dos módulos 4 e 5 do banco atual) |
| Pré-requisitos | 01, 03, 07 |
| Status | 🟪 Em revisão (7 entregáveis + banco de imagens; fontes de alta vigilância e diluição dependem de Q1; pacote de validação em `validacao/`) |

## 1. Escopo na ementa

> "Farmacocinética e farmacodinâmica; vias de administração (oral, sublingual, tópica,
> intradérmica, subcutânea, intramuscular, endovenosa); os 'certos' da administração segura;
> cálculo de dosagem, diluição, rediluição, gotejamento de soro e regra de três; classes
> terapêuticas principais e reações adversas."

Matéria de **alto risco**: erro de dose é evento adverso grave. Itens de cálculo precisam de
unidade, arredondamento e conferência explícitos.

## 2. Unidades propostas

| # | Unidade | Aulas | Itens | Assuntos | Ampliação necessária |
|:-:|---------|:-----:|:-----:|----------|----------------------|
| 1 | Farmacocinética | 6 | 24 | Absorção, distribuição, metabolismo, excreção | Aplicação ao horário e via |
| 2 | Farmacodinâmica | 5 | 18 | Receptor, agonista, antagonista, dose-resposta | Efeito esperado x adverso |
| 3 | Vias de administração | 9 | 36 | Oral, sublingual, tópica, ID, SC, IM, EV | Técnica e sítios |
| 4 | Os "certos" | 7 | 30 | Nove certos (ANVISA): paciente, medicamento, via, hora, dose, registro, orientação, forma, resposta; dupla checagem | Desbloqueada em 2026-12-11 (F5 🟢) |
| 5 | Cálculo de doses | 12 | 56 | Regra de três, unidades, transformações | Progressão de dificuldade |
| 6 | Diluição e rediluição | 6 | 30 | Concentração, solvente, reconstituição | **Bloqueada por F15** |
| 7 | Gotejamento e infusão | 6 | 30 | Gotas/min, mL/h, bomba de infusão | **Fator do equipo + F16** |
| 8 | Classes terapêuticas | 9 | 34 | Analgésicos, antibióticos, anti-hipertensivos, hipoglicemiantes, etc. | Desbloqueada em 2026-12-11 (RENAME 2024; bula conferida por item) |
| 9 | Reações adversas e interações | 5 | 18 | RAM, notificação, interação medicamentosa | Farmacovigilância (F7) |
| 10 | Medicamentos de alta vigilância | 3 | 14 | Potencial de dano, dupla checagem, rotulagem | **Bloqueada por F8** |
| 11 | Administração segura e descarte | 2 | 10 | Preparo, assepsia, descarte de perfurocortante | NR-32 e PGRSS |
| **Total** | | **70** | **300** | | |

## 3. Perguntas de pesquisa

1. Quais são os "certos" na formulação atualmente recomendada e como avaliá-los?
2. Qual é a lista vigente de medicamentos potencialmente perigosos e como ensiná-la?
3. Quais erros de cálculo são mais frequentes e como evitá-los em itens de avaliação?
4. Quais classes o técnico administra com mais frequência e quais exigem monitorização?
5. Como notificar reação adversa (farmacovigilância/ANVISA) na prática?

## 4. Fontes prioritárias

- **ANVISA** — bulário eletrônico, farmacovigilância, medicamentos de alta vigilância.
- **MS** — Protocolo de segurança na prescrição, uso e administração de medicamentos.
- **COFEN** — resoluções sobre administração de medicamentos e checagem.
- **ISMP Brasil** — lista de medicamentos potencialmente perigosos.
- **Literatura de farmacologia** para síntese.

## 5. Entregáveis

- [x] `fontes/README.md` — 16 fontes com status de vigência; 6 pendentes.
- [x] `artefatos/ficha_materia.md` — competência, 12 objetivos, 11 unidades, riscos.
- [x] `artefatos/mapa_unidades.md` — 11 unidades ampliadas com objetivo, aplicação e erro comum.
- [x] `artefatos/matriz_competencias.md` — Bloom 84/102/84/30; A+An = 38%.
- [x] `artefatos/proposta_itens.md` — 300 itens especificados, 114 de cálculo, 9 exemplares.
- [x] `artefatos/proposta_materiais.md` — caderno de 120 problemas, 5 estações de simulação.
- [x] `artefatos/tabela_formulas.md` — fórmulas conferidas por cálculo próprio.
- [x] `imagens/README.md` — **4 imagens licenciadas** (RM-04).


## 6. Critérios de conclusão

- [x] 11 unidades mapeadas e ampliadas.
- [x] Itens de cálculo com unidade, arredondamento e conferência.
- [x] Objetivos observáveis por unidade.
- [x] Competências e pré-requisitos declarados.
- [x] 300 itens-alvo especificados.
- [x] Materiais e recursos indicados.
- [x] Banco de imagens licenciadas criado (RM-04).
- [x] Riscos de desatualização anotados.
- [ ] F5, F7, F8, F12, F13, F15 e F16 conferidas. **Parcial em 2026-12-11:** F5, F7, F12 e F13 conferidas; F8, F15 e F16 dependem da instituição (Q1).
- [ ] Validação por enfermeiro e educador.


## 7. Registro de execução

| Data | Etapa | Resultado |
|------|-------|-----------|
| 2026-11-21 | Ficha criada | Escopo proposto; aguardando confirmação para iniciar a pesquisa |
| 2026-11-23 | Pesquisa | 7 entregáveis + banco de imagens; U4, U6, U7, U8 e U10 marcadas como bloqueadas até as fontes pendentes |
| 2026-12-11 | Fontes | F5 (nove certos, cartaz ANVISA/GGTES), F7 (VigiMed), F12 (RENAME 2024) e F13 (Bulário) conferidas; U4 e U8 desbloqueadas; U6, U7 e U10 seguem bloqueadas por Q1; pacote de validação criado |
