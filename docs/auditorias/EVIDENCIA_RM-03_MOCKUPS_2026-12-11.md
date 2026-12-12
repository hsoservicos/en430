# 📐 Evidência RM-03 — Mockups do novo projeto (2026-12-11)

**Regra:** [RM-03 — Responsividade](../RM-03_RESPONSIVIDADE.md), §4 (portão de verificação)
**Objeto:** `mockups/index.html`, `mockups/design-system/index.html`,
`mockups/politica-de-privacidade/index.html` (publicados em `https://enfermagem.appservice.tec.br/`)
**Origem:** achados R1 e R2 da auditoria geral de 2026-12-11

---

## 1. Defeitos encontrados e corrigidos

| Página | Defeito (antes) | Causa | Correção |
|--------|-----------------|-------|----------|
| Design System | Página com 357 px a 320 px | URL longa em `<strong>` na faixa `.mockbar` | `.mockbar, a, .url { overflow-wrap: anywhere }` |
| Design System | Cards com 301 px onde cabiam 280 (320 px) | `.g2/.g3` em `1fr` abaixo de 680 px: o mínimo da trilha é o conteúdo | `grid-template-columns: minmax(0, 1fr)` |
| Design System | Campos vazando da coluna em todas as larguras; a 1024+ o select "Módulo" invadia o campo "Turma" | `.form-grid` e `.campo` com trilha `1fr`/`auto` presa à largura intrínseca de `input`/`select` | `.form-grid` e `.campo` em `minmax(0, 1fr)`; campos com `width: 100%; min-width: 0` |
| Política | Página com 391 px a 320, 360 **e 390** px | URL em `<strong>` (faixa e parágrafo `.lead`) e e-mails em texto simples em `td` e `.lead` | `.url` na URL; `td, .lead { overflow-wrap: break-word }` |

> Correção de registro: a auditoria de 2026-12-11 (achado R1) apontou falha da Política só a 320
> e 360 px; a medição a 390 px também falhava (391/390).

## 2. Resultado após a correção

Método: `chrome-headless-shell` (Chromium 1255), página local, carregamento completo. Em cada
largura: `document.documentElement.scrollWidth ≤ innerWidth` (M1), nenhum elemento folha além da
borda e nenhum elemento com conteúdo transbordando (`scrollWidth > clientWidth` com
`overflow-x: visible`), exceto dentro de `.tabela-scroll`, que rola por desenho.

| Página | 320 | 360 | 390 | 414 | 768 | 1024 | 1280 | 1920 | 640¹ | 960¹ |
|--------|:---:|:---:|:---:|:---:|:---:|:----:|:----:|:----:|:----:|:----:|
| Landing (`/`) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Design System | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Política | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |

**Total:** 30 / 30 combinações sem transbordo (0 falhas). Antes: 3 / 24 falhas pelo critério M1 (DS
a 320; Política a 320, 360 e 390) e transbordo interno no formulário do DS em 6 larguras.

¹ Viewport equivalente a zoom de 200% em monitor de 1280 e 1920 px (RM-03 §4, item 3).

Conferência visual por captura (320 e 1280 px): URL e e-mail quebram dentro da coluna; formulário
em uma coluna a 320 px e em duas a 1280 px, com os campos contidos nas trilhas.

## 3. Portão da RM-03 §4

| Item | Situação |
|------|----------|
| 1. Teste nas 8 larguras com evidência | ✅ este registro |
| 2. Checagem de `scrollWidth` | ✅ em todas as larguras |
| 3. Zoom 200% e reflow a 320 px | ✅ por viewport equivalente (640/960) e a 320 px |
| 4. Teste de teclado (Tab/Shift+Tab) | ⬜ pendente |
| 5. Registro da evidência | ✅ este documento |
| 6. Revisão visual humana em celular real ou emulador | ⬜ pendente |

**Estado das três páginas:** 🟪 (RM-01) até os itens 4 e 6.

## 4. Observações fora do critério M1 (não corrigidas aqui)

- A 320 px, o cabeçalho (marca, menu e "Voltar ao início") encosta na borda esquerda da tela; já
  ocorria antes desta correção.
- A 1024+ px, no formulário do DS, o campo "Telefone" fica mais baixo que "E-mail" porque a linha
  da grade estica para o texto de ajuda do e-mail; já ocorria antes.
