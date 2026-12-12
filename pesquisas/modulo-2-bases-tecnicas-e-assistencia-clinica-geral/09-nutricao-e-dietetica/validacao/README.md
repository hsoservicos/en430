# Pacote de Revisão Técnica e Pedagógica — Matéria 09 (Nutrição e Dietética)

| Campo | Valor |
|---|---|
| **Versão do pacote** | 1.0 |
| **Preparado em** | 2026-12-12 |
| **Estado do envio** | ⛔ **Não enviado** — aguardando designação dos revisores |
| **Destinatários** | [enfermeiro(a) com atuação em terapia nutricional] · [nutricionista, de preferência com experiência hospitalar e em disfagia] · [pedagogo(a)/designer instrucional] |
| **Remetente** | Humberto Santos de Oliveira — mantenedor do projeto |
| **Prazo sugerido para o parecer** | **15 dias corridos a contar do envio real** (cláusula 9 do termo de adesão); risco grave em 24 h. Não há data fixa |
| **Referência** | commit do `master` no momento do envio (registrar o hash no envio) |
| **Status da matéria** | 🟪 Em revisão — não concluída até o parecer registrado |

> Este pacote é o **envelope de envio**: reúne artefatos, ordem de leitura, perguntas que se espera ver respondidas e
> critério de conclusão. Ele **não** substitui o parecer.

> **O ponto mais sensível desta matéria é a divisão de atribuições** entre enfermeiro, técnico, nutricionista e
> médico. A RDC 503/2021 diz que o **enfermeiro** é responsável pela administração da nutrição enteral (art. 238); a
> Norma do COFEN fala em participação do técnico **por delegação**. A matéria ensina o **limite**, e é aí que o
> parecer mais importa.

---

## 1. O que vai no envio

| # | Artefato | Linhas | Papel na revisão |
|:-:|----------|:------:|------------------|
| 1 | [`../README.md`](../README.md) | 84 | Escopo, unidades, entregáveis e registro |
| 2 | [`../artefatos/ficha_materia.md`](../artefatos/ficha_materia.md) | 130 | Competência, 9 objetivos, limites, riscos e **6 perguntas em aberto (§8)** |
| 3 | [`../artefatos/mapa_unidades.md`](../artefatos/mapa_unidades.md) | 154 | Conteúdo, prática, evidência e erro comum por unidade |
| 4 | [`../artefatos/matriz_competencias.md`](../artefatos/matriz_competencias.md) | 71 | Competências, Bloom e o **quadro "quem faz o quê" (§4)**, centro da matéria |
| 5 | [`../artefatos/proposta_itens.md`](../artefatos/proposta_itens.md) | 104 | 150 itens especificados, distribuição e regras de qualidade |
| 6 | [`../artefatos/proposta_materiais.md`](../artefatos/proposta_materiais.md) | 119 | Materiais, 5 checklists (M1–M5), modelo da tabela de dietas, casos e mapa de imagens |
| 7 | [`../fontes/README.md`](../fontes/README.md) | 85 | 14 fontes com vigência, a situação da Portaria 272/1998 e 5 problemas nos próprios textos |
| 8 | [`../imagens/README.md`](../imagens/README.md) | 113 | Manifesto de 10 figuras próprias (as figuras ficam em `../imagens/*.svg`) |
| 9 | [`../imagens/*.svg`](../imagens/) | 415 | 10 figuras próprias em SVG (texto legível em editor) |

**Total: 9 itens (8 arquivos de texto + 10 figuras), 860 linhas de texto e 415 de SVG** (contadas em 2026-12-12).
Para conferir as figuras, abrir os `.svg` no navegador.

### 1.1 O que **não** está no pacote

- Os **150 itens** existem como especificação, não como questões redigidas.
- Os **materiais** estão propostos, não produzidos. A **tabela de dietas** é um modelo em branco: depende do
  **manual de dietas do serviço**.
- **Nenhuma fonte desta matéria recebeu selo 🟢.** Os textos da RDC 503/2021, da Norma do COFEN, do Voto 075/2021 e da
  Nota Técnica do CFN foram **lidos** (em parte), mas a **vigência atual** não foi conferida na base oficial.
- **Não foram abertas**: a RDC que restabeleceu a Portaria 272/1998, a diretriz BRASPEN (só resumo), o Guia
  Alimentar (conteúdo), a IDDSI, a Lei 8.234/1991 e a Portaria MS 343/2005.
- **Sem pontos de corte de IMC** de adultos e idosos, sem metas glicêmicas e sem tempo máximo de infusão: as fontes
  não foram localizadas e a matéria **não inventa números**.
- As figuras foram feitas com assistência de IA e **não** têm revisão humana.

Se o parecer for favorável, a etapa seguinte é produzir itens e materiais, com **nova rodada** de validação antes do
uso por estudantes.

---

## 2. Ordem de leitura sugerida

| Etapa | Ler | Tempo | Pergunta que orienta |
|:-----:|-----|:-----:|----------------------|
| 1 | `README.md` | 10 min | O escopo corresponde ao que se espera do técnico? |
| 2 | `artefatos/ficha_materia.md` | 25 min | Competência e objetivos estão observáveis e no nível certo? |
| 3 | `artefatos/mapa_unidades.md` | 35 min | As 9 unidades cobrem a ementa sem lacuna nem excesso? |
| 4 | `artefatos/matriz_competencias.md` | 20 min | O quadro de atribuições está correto e é executável no serviço? |
| 5 | `artefatos/proposta_itens.md` | 25 min | A distribuição mede o que os objetivos prometem? |
| 6 | `artefatos/proposta_materiais.md` | 20 min | Os checklists estão na ordem certa e são executáveis em 40 h? |
| 7 | `fontes/README.md` | 30 min | As normas estão vigentes e os links são oficiais? |
| 8 | `imagens/README.md` | 20 min | As figuras ensinam o certo e respeitam o limite do técnico? |

**Total estimado: 3h05** (estimativa por proporção do tamanho; ajustar após a primeira leitura real).
Quem tiver pouco tempo deve ler **primeiro** a `matriz_competencias.md` §4 e a `ficha_materia.md` §8.

---

## 3. Perguntas para o(a) enfermeiro(a) de terapia nutricional

Responder com **concordo / ajustar / discordar** e justificativa curta. As perguntas 1 a 4 são **as lacunas que as
fontes lidas não resolvem**.

1. **Suspender a dieta:** em que situações o protocolo do serviço autoriza o técnico a **interromper a dieta enteral**
   antes de comunicar (vômito, suspeita de aspiração, tosse)? A matéria hoje ensina só **observar, registrar e comunicar**.
2. **Instalar e conferir a sonda:** o técnico pode **instalar** a NE e **conferir** a posição da sonda, por delegação? Que
   métodos de conferência o serviço adota? (A RDC cita a confirmação e o encaminhamento à radiografia pelo enfermeiro.)
3. **Nutrição parenteral:** o papel do técnico na **conexão, na troca de equipo e na bomba** é permitido no serviço? A
   matéria hoje limita o técnico a cuidados gerais, comunicar e registrar.
4. **Passos de administração (M2):** a ordem dos oito passos está correta e **nenhum passo** foi posto na mão do técnico
   sem delegação? Falta algum cuidado frequente (lavagem da sonda, posição da cabeceira)?
5. **Quem faz o quê:** o quadro da matriz §4 reflete a prática e as duas normas? A divergência entre a RDC 503 (art.
   238) e a Norma do COFEN está bem tratada?
6. **Complicações (U7):** a lista de complicações da TNE e da TNP e a conduta "observar, registrar, comunicar" estão
   completas e seguras? Algo exige **interromper a dieta imediatamente**?
7. **Recebimento e conservação (U8):** a conferência e a faixa de 2 a 8 °C (RDC 503, art. 269) correspondem à prática?
   A figura da U8 foi corrigida pelo art. 268 (devolver e registrar em livro próprio): está correta?
8. **Figuras:** `fig_refeicao_segura`, `fig_complicacoes_comunicar` e `fig_passos_administracao_ne` podem ir ao
   estudante? O que corrigir?
9. **Fontes:** alguma norma citada está desatualizada ou em revisão sem a ressalva devida?

## 4. Perguntas para o(a) nutricionista

1. **Dietas (U3):** a lista de tipos usuais (livre, branda, pastosa, líquida, hipossódica, para diabéticos) e o aviso de
   que **nomes e critérios variam por serviço** estão corretos? O modelo da tabela de dietas serve ao seu serviço?
2. **Consistência e disfagia (U4):** o papel do técnico (oferecer o prescrito, observar sinais, **não alterar a
   consistência nem espessar**) está de acordo com a Nota Técnica do CFN e com a prática?
3. **IDDSI:** a matéria cita a IDDSI só como referência. Isso é adequado? Qual terminologia os estágios usam?
4. **Nutrientes e avaliação (U1 e U2):** o conteúdo está correto e sem simplificação perigosa? O que o técnico mede e
   registra está de acordo com a triagem do serviço?
5. **Faixas de IMC e triagem:** que fonte e que faixas o serviço usa para adultos e idosos? (A matéria não fixou valores.)
6. **Educação alimentar (U9):** o limite "o técnico reforça, não cria orientação" está claro? Falta alguma orientação de
   alta que o técnico possa reforçar com segurança?
7. **Limite de escopo:** algum objetivo ou item exige prescrever dieta, escolher fórmula, calcular necessidade ou
   alterar consistência?

## 5. Perguntas para o(a) educador(a)/designer instrucional

1. Os objetivos são observáveis e avaliáveis no nível do técnico?
2. A progressão das unidades respeita os pré-requisitos (01, 07 e 08, ainda sem parecer humano)?
3. A distribuição de Bloom (Aplicar + Analisar 41,3%) é adequada para 40 h?
4. Os checklists e casos são evidências viáveis em sala ou estágio, inclusive em laboratório sem a bomba real?
5. Há barreira de acessibilidade ou de linguagem nas figuras (texto pequeno, contraste, leitor de tela)?
6. A carga de 9 unidades é executável na carga horária?

---

## 6. Critério de parecer

| Resultado | Efeito |
|-----------|--------|
| **Aprovado sem ressalva** | Matéria pode ir para ✅ após registro do parecer e conferência dos links das fontes |
| **Aprovado com correções** | Permanece 🟪 até as correções serem aplicadas e registradas |
| **Rejeitado** | Volta a 🟦 com plano de correção e novo prazo |

Registrar o parecer como **linha nova** no histórico da matéria e em `pesquisas/PROGRESSO.md`, conforme a RM-01
(append-only). Não alterar para ✅ sem o registro.

## 7. Limitações declaradas

- A pesquisa foi assistida por IA; **não** houve validação humana ainda.
- Os textos de F1, F2, F4 e F5 foram lidos por extração de PDF, **em parte** (artigos de enfermagem da RDC 503;
  anexo do COFEN; Voto 075/2021; Nota Técnica 165/2026). **Vigência atual não conferida.**
- **Portaria 272/1998 (TNP):** revogada pela RDC 454/2020, com restabelecimento proposto no Voto 075/2021 e tratada
  como vigente numa lista de 2022; o ato que formalizou **não foi aberto**. O revisor deve confirmar a situação.
- A **Norma do COFEN cita a RDC 63/2000 (revogada em 2021)** e tem faixas de osmolaridade que se sobrepõem; a matéria
  não repete esses números.
- Os **pré-requisitos 01, 07 e 08** estão em 🟪, sem parecer humano.
- Não há itens redigidos nem materiais produzidos; o parecer avalia **especificação**, não produto final.

## 8. Como devolver

1. Abrir issue ou pull request citando **arquivo + seção** (ex.: `matriz_competencias.md`, §4).
2. Anexar o parecer com os achados classificados (alto/médio/baixo) e a decisão.
3. Registrar a devolutiva no histórico da matéria, sem apagar linhas anteriores.
