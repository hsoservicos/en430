# Proposta de Itens — 06 Psicologia Aplicada à Saúde e Humanização

**Total:** 200 itens únicos · **Status:** especificação 🟪 (revisão humana pendente)
**Regra:** nenhum item exige psicoterapia, diagnóstico de transtorno, escolha de analgésico ou comunicação de
prognóstico (RM-02 §4; matriz §4). Nenhum item julga a pessoa nem usa sofrimento como espetáculo.

---

## 1. Distribuição por unidade

| # | Unidade | Itens | % |
|:-:|---------|:-----:|:-:|
| 1 | Psicologia e saúde | 16 | 8% |
| 2 | Desenvolvimento humano | 18 | 9% |
| 3 | Humanização (PNH) | 26 | 13% |
| 4 | Relação profissional-paciente-família | 30 | 15% |
| 5 | Adoecimento e hospitalização | 22 | 11% |
| 6 | Dor | 22 | 11% |
| 7 | Morte e luto | 24 | 12% |
| 8 | Sofrimento psíquico e estigma | 22 | 11% |
| 9 | Cuidado com o cuidador | 20 | 10% |
| | **Total** | **200** | **100%** |

Peso maior em U4 e U3 porque concentram a prática relacional e a política que o técnico aplica.

## 2. Distribuição por nível de Bloom

| Bloom | Itens | % |
|-------|:-----:|:-:|
| Lembrar | 52 | 26% |
| Entender | 70 | 35% |
| Aplicar | 54 | 27% |
| Analisar | 24 | 12% |
| **Aplicar + Analisar** | **78** | **39%** ✅ (meta ≥ 30%) |

Fecha com a progressão da `matriz_competencias.md` (blocos A/B/C = 60/98/42).

## 3. Distribuição por dificuldade

| Dificuldade | Itens | % | Critério |
|-------------|:-----:|:-:|----------|
| Fácil | 80 | 40% | Conceito ou identificação direta |
| Média | 90 | 45% | Aplicação a um caso curto |
| Difícil | 30 | 15% | Análise de conduta ou de linguagem |

## 4. Distribuição por tipo de item

**Por tipo de resposta** (eixos exclusivos, somam 200):

| Tipo | Itens | Formato |
|------|:-----:|---------|
| Múltipla escolha (A–D) | 150 | Uma correta inequívoca, 3 distratores plausíveis |
| Associação de colunas | 10 | Fase da vida ↔ necessidade; diretriz da PNH ↔ exemplo |
| Ordenação | 6 | Etapas de um roteiro de escuta ou da avaliação da dor |
| Caso de comunicação com resposta curta | 34 | Situação fictícia + resposta justificada, **corrigida por humano com rubrica** |

**Por estímulo** (recorte transversal dos 150 itens de múltipla escolha — não somar):

| Estímulo | Itens | Descrição |
|----------|:-----:|-----------|
| Texto puro | 100 | Enunciado conceitual |
| Caso clínico curto | 44 | Situação fictícia de unidade de internação |
| Figura | 6 | Escala de dor própria, com `alt` e pergunta de interpretação |

## 5. Metadados obrigatórios por item

```yaml
componente: "06"
unidade: U6
objetivo: "Aplicar a escala do serviço, registrar e comunicar"
bloom: aplicar
dificuldade: media
tipo: multipla_escolha
fonte: F6            # apoio acadêmico; fonte oficial pendente
norma_versao: "escala do serviço; fonte consultada em 2026-12-12"
sensivel: true       # exige aviso prévio e revisão por psicólogo(a)
revisor: <enfermeiro com registro ativo>
status: rascunho | revisado | publicado
versao: 1
```

`sensivel: true` é obrigatório nas unidades U4 a U9.

## 6. Exemplos por nível

### Exemplo 1 — Lembrar (fácil) · U3

**Enunciado:** Qual das alternativas é uma diretriz da Política Nacional de Humanização?
A) Acolhimento.  B) Alta hospitalar antecipada.  C) Visita sem horário em qualquer caso.  D) Redução de equipe.

**Gabarito:** A
**Feedback:** O acolhimento é diretriz da PNH: receber a pessoa, escutá-la e responsabilizar-se pelo
cuidado. As demais alternativas não são diretrizes da política.
**Fonte:** F1 (a conferir no texto vigente).

### Exemplo 2 — Entender (fácil) · U4

**Enunciado:** Ao conversar com um paciente ansioso antes de um exame, qual atitude favorece a escuta?
A) Responder logo "não é nada".
B) Fazer perguntas abertas e dar tempo para a resposta.
C) Mudar de assunto.
D) Explicar o exame sem ouvi-lo.

**Gabarito:** B
**Feedback:** Perguntas abertas e atenção ao tempo da pessoa mostram que ela foi ouvida. Minimizar o que
sente ou desviar o assunto fecha a conversa.
**Fonte:** F9.

### Exemplo 3 — Aplicar (média) · U6

**Enunciado:** O serviço usa a escala numérica de dor de 0 a 10. Um paciente refere dor. Qual a conduta do técnico?
A) Escolher um analgésico pelo número informado.
B) Pedir ao paciente que indique o número, registrar e comunicar ao enfermeiro conforme o protocolo.
C) Dizer que dor não pode ser medida.
D) Esperar a dor piorar para registrar.

**Gabarito:** B
**Feedback:** O técnico avalia com a escala do serviço, registra e comunica. Escolha e dose do analgésico
são da prescrição.
**Fonte:** F6 (apoio acadêmico); protocolo do serviço.

### Exemplo 4 — Analisar (difícil) · U8

**Enunciado:** Na passagem de plantão, um colega diz: "O louco do leito 4 ficou agitado". Qual a análise
mais adequada?
A) A expressão é só um jeito de falar e pode ser mantida.
B) A expressão rotula a pessoa e reforça o estigma; convém descrever o comportamento observado e usar o nome ou o leito.
C) Basta evitar a expressão na frente do paciente.
D) O registro deve conter o rótulo para ser mais rápido.

**Gabarito:** B
**Feedback:** Rótulos reduzem a pessoa a um estigma e prejudicam o cuidado; o relato útil descreve o que
foi observado. A linguagem precisa ser a mesma dentro e fora da presença do paciente.
**Fonte:** F3, F9.

## 7. Regras de qualidade para a produção

1. Enunciado com contexto suficiente para responder sem adivinhar.
2. Sem dupla negação, "exceto" ou pegadinha.
3. Distratores derivados de erros reais (mapa de unidades).
4. Alternativas homogêneas em extensão e gramática.
5. Feedback explica o raciocínio e cita a fonte e a versão.
6. **Sem linguagem estigmatizante** nem exemplo que normalize violência; nenhum dado de paciente real.
7. Itens de U4 a U9 passam por **revisão de psicólogo(a)** além da do enfermeiro.
8. Item de resposta curta só entra com **rubrica** de 3 níveis e corretor humano.
9. Cada item tem revisor humano identificado.

## 8. Pendências

- [ ] Produzir os 200 itens conforme a especificação.
- [ ] Revisão técnica (enfermeiro), de psicólogo(a) e pedagógica.
- [ ] Rubrica dos 34 casos de resposta curta.
- [ ] Piloto com 1 turma: p-value e discriminação.
- [ ] Produzir as 6 figuras próprias (escalas de dor).
