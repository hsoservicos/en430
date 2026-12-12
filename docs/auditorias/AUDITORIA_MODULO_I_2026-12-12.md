# Auditoria do Módulo I — Fundamentos Básicos e Saúde Coletiva

**Data:** 2026-12-12 · **Escopo:** `pesquisas/modulo-1-fundamentos-basicos-e-saude-coletiva/` (6 matérias)
**Método:** leitura dos README, fichas, fontes, propostas de itens, bancos de imagens e pacotes de
validação, com contagem e soma dos números declarados. Regras de referência: RM-01, RM-02, RM-04.
**Natureza:** auditoria documental. Nenhuma fonte foi reaberta na web nesta rodada.

## 1. Resumo

O Módulo I tem **4 de 6 matérias com artefatos produzidos (🟪)** e **0 de 6 concluídas (✅)**.
Os números internos das quatro propostas de itens fecham. O que impede o avanço é humano:
nenhum pacote de validação foi enviado, e o da matéria 01 passou do prazo sem ter saído.

## 2. Números

| Indicador | Valor | Fonte |
|-----------|-------|-------|
| Matérias com artefatos (🟪) | 4 de 6 (01, 03, 04, 05) | README do módulo |
| Matérias concluídas (✅) | **0 de 6** | README do módulo, critério 1 |
| Carga horária coberta por matérias com artefatos | 205 h de 300 h (68,3%) | 60 + 45 + 50 + 50 |
| Itens **especificados** (distribuição por unidade, Bloom e tipo) | 950 de 1.350 (70,4%) | 300 + 200 + 250 + 200 |
| Itens **escritos** | apenas os exemplos (4 a 5 por matéria) | `proposta_itens.md` |
| Matérias sem nenhum artefato | 02 e 06 (só `.gitkeep`), 400 itens e 95 h | árvore de arquivos |
| Imagens licenciadas (RM-04) | 26 (01: 8 · 03: 8 · 04: 6 · 05: 4) | `imagens/README.md` |
| Pacotes de validação enviados | **0 de 4** | `validacao/README.md` |

**Itens especificados não são itens produzidos.** O avanço de 70,4% mede o plano de itens, não
questões prontas para o estudante.

## 3. Consistência interna (verificada por soma)

| Matéria | Total | Unidade | Dificuldade | Bloom | Aplicar + Analisar (meta ≥ 30%) |
|---------|:-----:|:-------:|:-----------:|:-----:|:-------------------------------:|
| 01 | 300 | fecha | fecha | 88+104+82+26 = 300 | 36% ✅ |
| 03 | 200 | fecha | fecha | 58+68+56+18 = 200 | 37% ✅ |
| 04 | 250 | fecha | fecha | 70+85+65+30 = 250 | 38% ✅ |
| 05 | 200 | fecha | fecha | 55+70+50+25 = 200 | 37,5% ✅ |

## 4. Achados

| ID | Sev. | Achado | Ação sugerida |
|----|:----:|--------|---------------|
| M1 | Alta | **Nenhum pacote foi enviado** (⛔ nas quatro matérias). O da 01 tinha prazo de parecer em **2026-12-06**, hoje vencido; o prazo só corre a partir do envio e o commit de referência (`018887e`) está defasado | Designar enfermeiro e educador; regerar o pacote da 01 com o commit atual; contar os 15 dias do envio |
| M2 | Alta | **A matéria 01 não passou pela conferência de fontes da RM-02**: sem selo de vigência, consulta de 2026-11-21, e dois itens com "verificar link" (F3 e F17). As 03, 04 e 05 foram conferidas | Reconferir as 18 fontes da 01 (vigência e link) antes de enviar |
| M3 | Média | `01/artefatos/proposta_itens.md` diz "especificação **aprovada** para produção", mas a matéria é 🟪 e sem parecer. Contradiz a RM-01 | Trocar por "especificação 🟪 (revisão humana pendente)", como nas outras três |
| M4 | Média | Fontes ainda sem vigência fechada: **03 F11** (NR-1; consolidado de 2025 retorna 404, capítulo 1.5 em vigor desde 26/05/2026) · **03 F3** (consulta pública ANVISA 1.371/2025) · **04 F16** (Portaria 10.994/2026) · **05 F8 e F9** (Código de Ética de 2017 e a minuta em discussão) | Reconferir antes de gerar itens dessas unidades; item de F9 só quando a minuta for aprovada |
| M5 | Média | **Matérias 02 e 06 não iniciadas.** A 06 não tem pré-requisito; a 02 depende da 01 e da 03, ambas já em revisão. O módulo só fecha com as duas | Iniciar com confirmação do mantenedor (protocolo) |
| M6 | Média | **Critérios de conclusão do módulo: 0 de 4 atendidos.** O de "fontes primárias registradas e datadas em cada matéria" fica sujeito ao M2 | Atualizar o README do módulo ao concluir cada matéria |
| M7 | Baixa | A matéria 05 tem o menor banco de imagens (4) para 200 itens e conteúdo com figuras históricas; sem imagens em 02 e 06 | Ampliar na elaboração dos materiais (RM-04) |
| M8 | Baixa | Painel de `PROGRESSO.md` mostra "35,3%" para 6/17; a regra C4 (não arredondar para cima) pede 35,2% | Corrigir na próxima atualização |
| M9 | Info | Várias imagens são CC BY-SA (obrigam atribuição e mesma licença na obra derivada) | Manter o inventário RM-04 atualizado e a atribuição visível nos materiais |

## 5. O que está sólido

- Quatro conjuntos completos de artefatos (ficha, mapa de unidades, matriz de competências, proposta
  de itens e de materiais), com distribuições que somam e metas de Bloom atendidas.
- Fontes das 03, 04 e 05 conferidas pela RM-02, com os pontos em aberto declarados.
- Pacotes de validação prontos para as quatro matérias (basta designar os revisores).
- A 01 tem ainda a revisão técnico-pedagógica: 16 achados, todos tratados, 0 bloqueantes.

## 6. Caminho para retomar e concluir o módulo

1. **Destravar a validação (mantenedor):** designar revisores e enviar os pacotes. Sem parecer, o
   módulo não passa de 🟪.
2. **Pôr a 01 no padrão das demais:** reconferir fontes (M2) e corrigir o status (M3).
3. **Pesquisar a 02 Microbiologia e Parasitologia** (dependências atendidas) e depois a **06
   Psicologia e Humanização** (sem dependência), cada uma com confirmação explícita.
4. **Fechar as fontes em aberto** (M4) ao iniciar a produção dos itens das unidades afetadas.

**Decisão em aberto:** a próxima matéria do projeto como um todo é a **09 Nutrição** (pré-requisito
da 10, a única do R1 sem pesquisa). Concluir o Módulo I (02 e 06, ambas de prioridade Média) e abrir
o Módulo II competem pela mesma capacidade; a escolha é do mantenedor.
