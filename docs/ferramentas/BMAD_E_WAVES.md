# BMAD e Waves no en430

> Instalado em 2026-12-11 para planejar e construir as aplicações Web do projeto com agentes de IA.
> Referência: instalação do projeto `aprendizado_em_ia` (mesmas versões e o mesmo script de ligação).

## 1. O que foi instalado

| Item | Versão | Onde |
|------|--------|------|
| **BMAD Method** (módulos `core` + `bmm`) | 6.12.4 | `_bmad/` (config, módulos, catálogo `/bmad-help`) |
| Skills do BMAD | 50 (21 de compatibilidade) | `.claude/skills/bmad-*` (Claude Code) · `.agents/skills/` + `.opencode/commands/` (OpenCode) |
| **Riaworks Waves** (orquestrador) | CLI 3.6.12.4 | `.claude/skills/waves-*` (11) · `.claude/agents/waves-agent.md` · hooks em `.claude/settings.json` · `_bmad/waves/` |
| Saída dos agentes | — | `_bmad-output/planning-artifacts` e `_bmad-output/implementation-artifacts` |

**Configuração** (`_bmad/config.toml`, gerado pelo instalador; não editar à mão):

- `project_name = "en430"`.
- Idioma de conversa e de documentos: **Português (Brasil)**.
- Nível do usuário: `intermediate`.
- Conhecimento do projeto: `docs/`.

Ajustes duráveis vão em `_bmad/custom/config.toml` (equipe) ou `_bmad/custom/config.user.toml`
(pessoal, ignorado pelo git).

## 2. Como usar

**Para começar:**

- `/bmad-help` diz o próximo passo do fluxo.
- Os agentes por papel são `/bmad-agent-analyst`, `/bmad-agent-pm`, `/bmad-agent-architect`,
  `/bmad-agent-ux-designer` e `/bmad-agent-dev`.

**Fluxo típico de uma aplicação Web:**

1. **Análise:** brainstorming e brief.
2. **Planejamento:** PRD e UX.
3. **Solução:** arquitetura, épicos e histórias.
4. **Sprint planning:** gera o `sprint-status.yaml`.
5. **Implementação:** com `/bmad-build` história a história, ou com o Waves.

**Waves.** Ele executa as histórias em paralelo, em ondas.

- `/waves-master-parallelism` planeja as ondas de um épico.
- `/waves-master-tui` conduz a execução.
- No terminal, `waves run` executa o loop, depois de passar pelo `waves validate`.

## 3. Pré-requisitos antes do primeiro `waves run`

1. Rodar `claude` uma vez na raiz do projeto para aceitar a confiança na pasta e os hooks. Sessões
   abertas pelo Waves não respondem a esses diálogos.
2. Para o OpenCode, rodar `opencode auth login` uma vez nesta máquina.
3. Ter o `sprint-status.yaml`, que é criado pelo sprint planning do BMAD.
4. Ter a árvore git limpa (commit antes de rodar).
5. Rodar `waves validate --project .`, que deve terminar sem `FAIL`.

## 4. Regras do projeto que continuam valendo

O BMAD e o Waves **não substituem** as regras do en430:

- **Progresso (RM-01).** Os status e o histórico ficam em `docs/GOVERNANCA_PROGRESSO.md` e
  `pesquisas/PROGRESSO.md`.
- **Conteúdo (RM-02).** Nenhum conteúdo de enfermagem gerado por agente entra em item ou material
  sem a validação humana (enfermeiro e educador).
- **Responsividade (RM-03).** Toda tela passa pelo teste das 8 larguras.
- **Imagens (RM-04).** Toda imagem precisa de licença, legenda e `alt`.
- **Git.** Trabalho em branch, PR em rascunho, e merge feito pelo mantenedor.

## 5. Manutenção

- **Atualizar o BMAD.** O Waves exige a versão 6.12.4 ou mais nova. Antes de migrar para a 7.x,
  confirme se o Waves é compatível.

  ```bash
  npx bmad-method@6.12.4 install --directory . --action update
  sh ~/.local/bin/waves-wire-project.sh .   # sempre re-rodar depois de atualizar o BMAD
  ```

- **Não versionados.** Ficam fora do git `_bmad/render/`, `.waves/loop/{runs,cache,policy.toml}`,
  `_waves/custom/*.user.toml`, `.claude/settings.local.json` e `.claude/worktrees/`.
- **Caminho fixo nos hooks.** Os hooks de `.claude/settings.json` chamam
  `/home/hsantos/.local/bin/waves` por caminho absoluto. Em outra máquina, instale o CLI e re-rode
  o `waves-wire-project.sh`.
- **Módulo TEA.** O Test Architect não está instalado. O plugin `waves-tea` fica inerte até que
  ele seja instalado.
