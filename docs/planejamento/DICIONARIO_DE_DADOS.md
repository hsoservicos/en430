# Dicionário de dados — projeto enfermagem (proposta para o MVP)

**Data:** 2026-12-12 · **Estado:** 🟪 proposta; decisões humanas pendentes (seção 8)
**Resolve:** lacunas P2 (duas listas de entidades) e P3 (faltam consentimentos e eventos) e propõe
caminho para P4 e P5 de [`PESQUISA_PERSISTENCIA_DE_DADOS.md`](PESQUISA_PERSISTENCIA_DE_DADOS.md).
**Base:** [PRD §13.4 e §16](PRD_APOIO_FORMACAO_TECNICA_ENFERMAGEM.md) ·
[Plano de expansão §5.4](EXPANSAO_CURSO_TECNICO_ENFERMAGEM.md) · [ADR-002](ADR-002_ESTACIONAR_EN430_E_FOCO_NO_ENFERMAGEM.md)

> **Nada aqui cria banco.** É um documento de projeto. As colunas estão em notação enxuta (`nome tipo
> restrições`) e viram migrations só depois das decisões D1 a D10. O banco do EN_430 não é reaproveitado e
> os 495 itens dele **não são importados** (ADR-001 I7 e ADR-002): o conteúdo entra pela pesquisa validada.

## 1. Convenções

| Tema | Regra proposta | Fonte |
|------|----------------|-------|
| Banco | PostgreSQL 18 | [Versioning Policy](https://www.postgresql.org/support/versioning/), suporte até 2030-11-14 |
| Chave primária | `uuid default uuidv7()`: a 18 traz a função nativa, com valores **ordenáveis no tempo** | [Release notes 18](https://www.postgresql.org/docs/18/release-18.html), consultadas em 2026-12-12 |
| Datas | `timestamptz` em UTC; exibição em America/Fortaleza | INFRA §5 |
| Nomes | `snake_case` em português; tabelas no plural | consistência com o PRD §16.1 |
| Enumerações | `text` com `check`, não `enum` do banco (alterar um `enum` é mais custoso) | decisão de projeto |
| Auditoria de linha | toda tabela tem `criado_em` e `atualizado_em`; as que mudam de estado têm `versao int` | NFR-12 |
| Exclusão | dado pessoal é **excluído ou anonimizado**, nunca "apagado lógico" | LGPD arts. 15, 16 e 18 |
| Senha | só o hash gerado pelo PHP (`password_hash`); nunca texto | PRD NFR-04 |
| Proibido coletar | CPF, dado de saúde, biometria | PRD §5.6 |

## 2. Mapa das entidades (reconcilia PRD §16.1 e plano de expansão §5.4)

| Grupo | Tabelas no MVP | Vêm de | Novas nesta proposta |
|-------|----------------|--------|----------------------|
| Currículo | `cursos`, `ppc_versions`, `componentes`, `unidades` | PRD e expansão | — |
| Conteúdo | `objetivos`, `conteudos`, `midias` | PRD e expansão | `fontes`, `conteudo_fontes` |
| Avaliação | `questoes`, `alternativas`, `tags`, `questao_tags`, `blueprints`, `avaliacoes`, `avaliacao_questao`, `respostas` | PRD e expansão | — |
| Governança | — | PRD §11.2 (revisão) | `validacoes` |
| Pessoas | `usuarios`, `papeis`, `usuario_papeis`, `turmas`, `matriculas` | PRD | `usuario_papeis` |
| Privacidade | `auditoria` | PRD | `consentimentos`, `solicitacoes_titular`, `registros_acesso` |
| Aprendizado | `progresso` | PRD e expansão | `eventos_aprendizagem`, `pseudonimos`, `revisao_espacada` |

**Fora do MVP** (R1 em diante): `estagios`, `checklists`, `evidencias`, `portfolio`.
**Coluna `unidades.objetivos` do plano de expansão** vira a tabela `objetivos` (um objetivo por linha), que a
matriz de competências exige para rastrear objetivo → item.

## 3. Currículo

```text
cursos(id, nome text, eixo text, carga_horaria int, ativo bool)
ppc_versions(id, curso_id→cursos, instituicao text, versao text, vigente_de date, vigente_ate date?,
             documento_ref text)                    -- depende da Q1; sem PPC definido, fica vazio
componentes(id, curso_id→cursos, codigo text unique, nome text, carga_horaria int, periodo int,
            modulo int, prioridade text check in(alta,media), ementa text)
unidades(id, componente_id→componentes, ordem int, titulo text, horas numeric(4,1),
         unique(componente_id, ordem))
```

## 4. Conteúdo e conhecimento (governança RM-02 e RM-04 no banco)

```text
objetivos(id, unidade_id→unidades, ordem int, texto text, bloom text check in(lembrar,entender,aplicar,analisar,avaliar,criar))
conteudos(id, unidade_id→unidades, tipo text check in(leitura,caso,checklist,flashcard,pratica,video),
          titulo text, corpo text, status text check in(rascunho,em_revisao,validado,publicado,retirado),
          versao int, autor_id→usuarios)
midias(id, tipo text, arquivo_ref text, alt text not null, autor text, licenca text not null,
       fonte_url text, sha256 text, consultada_em date)      -- RM-04: sem licença e sem alt, não entra
fontes(id, rotulo text, titulo text, orgao text, data_ato date, link text,
       selo text check in(verde,amarelo,azul,branco), vigencia_conferida_em date, nota text)
conteudo_fontes(conteudo_id→conteudos, fonte_id→fontes, trecho_ref text, primary key(conteudo_id, fonte_id))
validacoes(id, alvo_tipo text check in(conteudo,questao,materia), alvo_id uuid, revisor_id→usuarios,
           papel text check in(enfermeiro,educador,psicologo), resultado text check in(aprovado,com_correcoes,reprovado),
           parecer text, emitida_em timestamptz, prazo_em date)
```

- **`fontes.selo` e `vigencia_conferida_em`** levam a legenda 🟢🟡🔵⚪ da RM-02 para o dado: um item só vai a
  `publicado` se todas as suas fontes tiverem `vigencia_conferida_em` recente.
- **`validacoes`** registra o parecer humano que a RM-01 exige para sair de 🟪; sem registro, sem publicação.
- **`midias.alt` e `midias.licenca` são `not null`**: a regra RM-04 vira restrição do banco.

## 5. Avaliação

```text
questoes(id, unidade_id→unidades, objetivo_id→objetivos, tipo text check in(multipla_escolha,associacao,ordenacao,resposta_curta),
         enunciado text, dificuldade text check in(facil,media,dificil), bloom text, sensivel bool default false,
         norma_versao text, status text check in(rascunho,em_revisao,validada,publicada,retirada),
         versao int, autor_id→usuarios, revisor_id→usuarios)
alternativas(id, questao_id→questoes, ordem int, texto text, correta bool, feedback text)
tags(id, nome text unique);  questao_tags(questao_id→questoes, tag_id→tags, primary key(...))
blueprints(id, componente_id→componentes, nome text, regras jsonb)   -- distribuição por unidade, nível e dificuldade
avaliacoes(id, usuario_id→usuarios, blueprint_id→blueprints, tipo text check in(formativa,somativa,diagnostica),
           status text check in(em_andamento,finalizada,anulada), nota numeric(5,2)?, tentativa int,
           iniciada_em timestamptz, finalizada_em timestamptz?)
avaliacao_questao(avaliacao_id→avaliacoes, questao_id→questoes, ordem int, pontos numeric(4,2),
                  primary key(avaliacao_id, questao_id))
respostas(id, avaliacao_id, questao_id, alternativa_id→alternativas?, texto_resposta text?, correta bool?,
          tempo_ms int, respondida_em timestamptz, foreign key(avaliacao_id, questao_id)→avaliacao_questao)
```

- **`questoes.norma_versao`** e **`sensivel`** vêm dos metadados que as propostas de itens já exigem.
- **A chave composta de `avaliacao_questao`** impede a **mesma questão duas vezes na mesma prova**, o erro
  P1 que o EN_430 teve (`unique(avaliacao_id, questao_id)` já é a chave primária).
- **Enunciado duplicado:** como o EN_430 também repetia a mesma pergunta com prefixos, `questoes` deve ter um
  `enunciado_chave text` normalizado com índice único por componente.
- **`respostas.alternativa_id` e `texto_resposta`** são exclusivos conforme o `tipo`; resposta curta é corrigida
  por humano com rubrica e ganha `nota` própria (ponto aberto D9).

## 6. Pessoas, privacidade e aprendizado

```text
usuarios(id, nome text, email text, senha_hash text, instituicao text?, menor_de_idade bool,
         responsavel_consentimento_id→consentimentos?, ativo bool, ultimo_acesso_em timestamptz?,
         criado_em, excluido_em timestamptz?)
         -- unique index em lower(email); sem CPF, sem data de nascimento completa
papeis(id, nome text check in(estudante,professor,revisor,preceptor,coordenacao,admin,dpo))
usuario_papeis(id, usuario_id→usuarios, papel_id→papeis, turma_id→turmas?)
               -- unique index em (usuario_id, papel_id, coalesce(turma_id, '00000000-0000-0000-0000-000000000000'))
turmas(id, componente_id→componentes?, nome text, instituicao text, periodo text, ativa bool)
matriculas(id, usuario_id→usuarios, turma_id→turmas, situacao text check in(ativa,concluida,cancelada), desde date)

consentimentos(id, usuario_id→usuarios, finalidade text, base_legal text, versao_politica text,
               concedido bool, concedido_em timestamptz, revogado_em timestamptz?, evidencia text)
solicitacoes_titular(id, usuario_id→usuarios?, tipo text check in(acesso,correcao,exclusao,portabilidade,revogacao),
                     aberta_em, prazo_em, concluida_em timestamptz?, resultado text)
auditoria(id, quem uuid?, papel text, acao text, alvo_tipo text, alvo_id uuid, antes jsonb?, depois jsonb?, em timestamptz)
registros_acesso(id, usuario_id→usuarios?, ip inet, em timestamptz, rota text)

progresso(id, usuario_id→usuarios, unidade_id→unidades, estado text check in(nao_iniciada,em_andamento,concluida),
          percentual smallint, dominio numeric(4,3)?, atualizado_em)  -- unique(usuario_id, unidade_id)
pseudonimos(usuario_id→usuarios primary key, pseudonimo uuid unique)
eventos_aprendizagem(id, pseudonimo uuid, tipo text, unidade_id→unidades?, questao_id→questoes?, valor jsonb, em timestamptz)
revisao_espacada(id, usuario_id→usuarios, questao_id→questoes, proxima_em date, intervalo_dias int, acertos_seguidos int)
```

### 6.1 Eventos de aprendizagem (PRD §16.2) e o que cada um grava

| Evento | Tabela | Observação |
|--------|--------|-----------|
| Início e fim de unidade; feedback visto | `eventos_aprendizagem` | pseudonimizado |
| Resposta, tempo e tentativa | `respostas` | identificado, ligado à conta |
| Erro reincidente; domínio atualizado | `progresso.dominio` e `revisao_espacada` | alimenta a revisão espaçada |
| Simulado concluído | `avaliacoes` | |
| Consentimento; exportação; exclusão | `consentimentos` e `solicitacoes_titular` | prova legal |

### 6.2 Analytics sem identificar (PRD §16.3)

`eventos_aprendizagem` usa `pseudonimo`, não `usuario_id`. A tabela `pseudonimos` guarda o elo. **Na
exclusão da conta o elo é apagado**: os eventos continuam existindo, mas **não apontam mais para ninguém**.
É uma proposta de projeto, a validar pelo DPO (D6): a LGPD trata anonimização e eliminação como saídas
para o fim do tratamento, e a anonimização só vale se não houver como reidentificar.

## 7. Retenção e descarte por tabela

| Tabela | Retenção proposta | Descarte | Base |
|--------|-------------------|----------|------|
| `usuarios`, `matriculas`, `usuario_papeis` | conta ativa + 24 meses | excluir; anonimizar o que a lei obrigar a guardar | PRD §16.4; LGPD art. 16 |
| `respostas`, `avaliacoes`, `progresso`, `revisao_espacada` | enquanto a conta existir | excluir com a conta | PRD §16.4 |
| `eventos_aprendizagem` | prazo a definir (D8) | já anônimo após a exclusão | PRD §16.3 |
| `consentimentos`, `solicitacoes_titular` | enquanto necessário à prova legal | manter a prova | PRD §16.4 |
| `registros_acesso` (IP, data e hora) | **6 meses**, se o projeto estiver sujeito | excluir ao fim do prazo | Marco Civil, art. 15 (ver abaixo) |
| `auditoria` (ação sobre dados) | **5 anos no PRD, sem base legal citada** | anonimizar | ⚪ D7 |
| Conteúdo, fontes, mídias, validações | permanente | `retirado` em vez de excluir | RM-01 (histórico append-only) |

**Sobre o prazo dos registros de acesso (lacuna P4).** O art. 15 do Marco Civil da Internet manda o provedor
de aplicações **constituído como pessoa jurídica, que exerça a atividade de forma organizada, profissional e
com fins econômicos**, guardar os registros de acesso por **6 meses**, sob sigilo; e diz que autoridades podem
pedir guarda por mais tempo. A **aplicabilidade a este projeto depende de ele ter fins econômicos** (Q2) e a
interpretação do alcance é disputada. O texto **não fundamenta** os 5 anos do PRD, que falam de **auditoria
de ações**, outro conceito. Fontes: [Lei 12.965/2014 (Planalto)](https://www.planalto.gov.br/ccivil_03/_ato2011-2014/2014/lei/l12965.htm)
e [LGPD, arts. 15, 16 e 18 (resumo da ANPD)](https://www.gov.br/anpd/pt-br/acesso-a-informacao/perguntas-frequentes/perguntas-frequentes/6-direitos-dos-titulares-de-dados/6-6-2013-em-quais-situacoes),
consultadas em 2026-12-12; texto integral não reaberto.

## 8. Decisões pendentes e próximos passos

| ID | Decisão | Recomendação |
|----|---------|--------------|
| D1 | Retenção de backup (30 dias ou 7+4+12; mesma D1 da pesquisa) | 7 diários + 4 semanais + 12 mensais, **desde que** o prazo de exclusão da LGPD seja tratado (backup de conta excluída expira no ciclo) |
| D2 | Ferramenta de migrations | **executor próprio** (`banco/migrar.php`); teste em 2026-12-12 na pesquisa, §7 |
| D3 | Bucket de backup | decidir provedor e custo |
| D4 | DPO e base legal para menores | direção; ligar à Q1 e à Q2 |
| D5 | Onde mora o código do projeto enfermagem (herdada da pesquisa de persistência) | decisão do mantenedor; ver ADR-002, §5 |
| D6 | Pseudonimização como forma de anonimizar (§6.2) | validar com o DPO |
| D7 | Prazo e base legal da `auditoria` | jurídico; não adotar 5 anos sem fonte |
| D8 | Prazo dos `eventos_aprendizagem` | definir na ROPA |
| D9 | Nota das respostas curtas (rubrica) | decidir junto à coordenação |
| D10 | `uuidv7()` como chave padrão | recomendado; alternativa é `bigint identity` |

**Próximos passos:** (1) validar este dicionário com o desenvolvimento e o DPO; (2) ~~escrever o esquema SQL~~
**feito em `banco/migrations/`** (31 tabelas, 24 testes verdes em PostgreSQL 18.7); (3) ~~testar as ferramentas~~
**feito** (pesquisa, §7); (4) só então abrir o serviço no Coolify (precisa da sua aprovação).
