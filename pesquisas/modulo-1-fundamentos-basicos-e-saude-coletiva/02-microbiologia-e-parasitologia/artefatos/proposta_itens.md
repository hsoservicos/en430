# Proposta de Itens — 02 Microbiologia e Parasitologia

**Total:** 200 itens únicos · **Status:** especificação 🟪 (revisão humana pendente)
**Regra:** nenhum item pode exigir prescrição, escolha de antimicrobiano, interpretação de antibiograma para
tratar ou definição de isolamento (RM-02 §4; matriz §4). Itens sobre **lista de notificação** e **calendário
vacinal** só entram com a fonte vigente aberta e datada (fontes F1 e F6).

---

## 1. Distribuição por unidade

| # | Unidade | Itens | % |
|:-:|---------|:-----:|:-:|
| 1 | Introdução à microbiologia | 18 | 9% |
| 2 | Microbiota humana | 14 | 7% |
| 3 | Mecanismos de transmissão | 28 | 14% |
| 4 | Bactérias de interesse clínico | 24 | 12% |
| 5 | Vírus de interesse clínico | 24 | 12% |
| 6 | Fungos | 14 | 7% |
| 7 | Parasitologia | 24 | 12% |
| 8 | Resistência antimicrobiana | 22 | 11% |
| 9 | Prevenção e controle | 32 | 16% |
| | **Total** | **200** | **100%** |

Peso maior em U3 e U9 porque concentram a decisão que o técnico toma no plantão.

## 2. Distribuição por nível de Bloom

| Bloom | Itens | % |
|-------|:-----:|:-:|
| Lembrar | 56 | 28% |
| Entender | 70 | 35% |
| Aplicar | 54 | 27% |
| Analisar | 20 | 10% |
| **Aplicar + Analisar** | **74** | **37%** ✅ (meta ≥ 30%) |

Fecha com a progressão da `matriz_competencias.md` (blocos A/B/C = 60/86/54).

## 3. Distribuição por dificuldade

| Dificuldade | Itens | % | Critério |
|-------------|:-----:|:-:|----------|
| Fácil | 80 | 40% | Conceito ou identificação direta |
| Média | 90 | 45% | Aplicação a um caso curto |
| Difícil | 30 | 15% | Integração de duas ideias ou distratores próximos |

## 4. Distribuição por tipo de item

**Por tipo de resposta** (eixos exclusivos, somam 200):

| Tipo | Itens | Formato |
|------|:-----:|---------|
| Múltipla escolha (A–D) | 180 | Uma correta inequívoca, 3 distratores plausíveis |
| Associação de colunas | 12 | Agente ↔ via; parasita ↔ forma de transmissão |
| Ordenação | 8 | Elos da cadeia; etapas de um ciclo |

**Por estímulo** (recorte transversal dos 180 itens de múltipla escolha — não somar):

| Estímulo | Itens | Descrição |
|----------|:-----:|-----------|
| Texto puro | 150 | Enunciado conceitual ou de aplicação |
| Caso clínico curto | 24 | Situação fictícia de unidade de internação |
| Figura | 6 | Esquema de ciclo ou de cadeia próprio, com `alt` e pergunta de interpretação |

## 5. Metadados obrigatórios por item

```yaml
componente: "02"
unidade: U3
objetivo: "Identificar o elo da cadeia interrompido por uma medida"
bloom: aplicar
dificuldade: media
tipo: multipla_escolha
fonte: F2            # Guia de Vigilância em Saúde
norma_versao: "Guia de Vigilância, 6ª ed. rev., consultado em 2026-12-12"
revisor: <enfermeiro com registro ativo>
status: rascunho | revisado | publicado
versao: 1
```

`norma_versao` é obrigatório nos itens de U3, U5, U8 e U9: a fonte pode mudar sem alterar o item.

## 6. Exemplos por nível

### Exemplo 1 — Lembrar (fácil) · U1

**Enunciado:** Qual agente infeccioso é acelular e só se replica dentro de células do hospedeiro?
A) Bactéria.  B) Vírus.  C) Fungo.  D) Protozoário.

**Gabarito:** B
**Feedback:** Vírus não têm estrutura celular e dependem da célula hospedeira para se replicar. Bactérias,
fungos e protozoários são células.
**Fonte:** F9, F10.

### Exemplo 2 — Entender (média) · U2

**Enunciado:** Por que o uso prolongado de antibiótico pode favorecer uma candidíase?
A) O antibiótico contém fungos.
B) O antibiótico elimina parte da microbiota normal, que competia com o fungo, e ele cresce em excesso.
C) O antibiótico enfraquece a pele do paciente.
D) O fungo se transforma em bactéria.

**Gabarito:** B
**Feedback:** A microbiota normal ocupa espaço e compete por nutrientes; ao reduzi-la, abre-se espaço
para o crescimento exagerado de leveduras. Não se trata de contaminação do medicamento.
**Fonte:** F9, F10.

### Exemplo 3 — Aplicar (média) · U3

**Enunciado:** Um paciente tem um cateter vascular. O técnico higieniza as mãos antes de manipular o
conector. Qual elo da cadeia de transmissão essa medida interrompe?
A) O reservatório.  B) A via de transmissão (as mãos).  C) O agente.  D) O hospedeiro suscetível.

**Gabarito:** B
**Feedback:** As mãos são o veículo que leva microrganismos até a porta de entrada. Higienizá-las corta
a via; o agente continua existindo e o paciente continua suscetível.
**Fonte:** F2; 03 F12–F14.

### Exemplo 4 — Analisar (difícil) · U8

**Enunciado:** Um paciente em uso de antimicrobiano prescrito diz que se sente bem e pede para parar. Um
colega sugere: "Pode suspender, assim não abusa". Qual a análise mais adequada para o técnico?
A) Concordar: interromper cedo reduz a resistência.
B) Não alterar o esquema por conta própria, orientar o paciente e comunicar o enfermeiro.
C) Reduzir a dose do paciente à metade.
D) Esperar a próxima consulta sem informar ninguém.

**Gabarito:** B
**Feedback:** Interromper ou ajustar o esquema é decisão do prescritor; a melhora do quadro não prova a
cura. O técnico cumpre o prescrito, orienta e comunica a resistência do paciente à equipe.
**Fonte:** F4, F5, F7.

## 7. Regras de qualidade para a produção

1. Enunciado com contexto suficiente para responder sem adivinhar.
2. Sem dupla negação, "exceto" ou pegadinha de nomenclatura.
3. Distratores derivados de erros reais (mapa de unidades).
4. Alternativas homogêneas em extensão e gramática.
5. Feedback explica o raciocínio e cita a fonte e a versão da norma.
6. Item com figura só se a figura for indispensável; sempre com alternativa textual.
7. Nenhum item usa dados de paciente real.
8. Cada item tem revisor humano identificado.
9. Item sobre notificação ou vacina **cita a versão da lista ou do calendário** e é revisado a cada alteração.

## 8. Pendências

- [ ] Produzir os 200 itens conforme a especificação.
- [ ] Revisão técnica (enfermeiro) e pedagógica.
- [ ] Piloto com 1 turma: p-value e discriminação.
- [ ] Produzir as 6 figuras próprias (cadeia e ciclos), licenciadas para o projeto.
