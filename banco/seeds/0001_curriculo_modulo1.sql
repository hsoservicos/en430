-- GERADO por banco/seeds/gerar_curriculo_modulo1.php a partir da pesquisa do Módulo I. NÃO EDITE À MÃO.
-- SEED DE TESTE: currículo do Módulo I (6 matérias) para o banco de desenvolvimento. Não é conteúdo validado;
-- as matérias seguem 🟪 (RM-01) e o PPC/instituição (Q1) não está definido (ppc_versions fica vazio).
-- Idempotente: pode rodar mais de uma vez.

insert into cursos (id, nome, eixo, carga_horaria)
  values ('e4300000-0000-7000-8000-000000000001', 'Técnico em Enfermagem', 'a confirmar (CNCT)', 1200)
  on conflict (id) do nothing;

insert into componentes (curso_id, codigo, nome, carga_horaria, modulo, prioridade)
values
  ('e4300000-0000-7000-8000-000000000001', '01', 'Anatomia e Fisiologia Humana', 60, 1, 'alta'),
  ('e4300000-0000-7000-8000-000000000001', '02', 'Microbiologia e Parasitologia', 45, 1, 'media'),
  ('e4300000-0000-7000-8000-000000000001', '03', 'Biossegurança e Controle de Infecção (CCIH)', 45, 1, 'alta'),
  ('e4300000-0000-7000-8000-000000000001', '04', 'Políticas Públicas de Saúde e SUS', 50, 1, 'alta'),
  ('e4300000-0000-7000-8000-000000000001', '05', 'Ética, Bioética e Legislação em Enfermagem', 50, 1, 'alta'),
  ('e4300000-0000-7000-8000-000000000001', '06', 'Psicologia Aplicada à Saúde e Humanização', 50, 1, 'media')
on conflict (codigo) do nothing;

insert into unidades (componente_id, ordem, titulo, horas)
select c.id, v.ordem, v.titulo, v.horas
from (values
  ('01', 1, 'Organização do corpo humano', 5::numeric),
  ('01', 2, 'Sistema tegumentar', 4::numeric),
  ('01', 3, 'Sistema esquelético', 5::numeric),
  ('01', 4, 'Sistema muscular', 4::numeric),
  ('01', 5, 'Sistema nervoso', 6::numeric),
  ('01', 6, 'Sistema endócrino', 5::numeric),
  ('01', 7, 'Sistema cardiovascular', 8::numeric),
  ('01', 8, 'Sistema respiratório', 6::numeric),
  ('01', 9, 'Sistema digestório', 5::numeric),
  ('01', 10, 'Sistema urinário', 6::numeric),
  ('01', 11, 'Sistema reprodutor', 4::numeric),
  ('01', 12, 'Integração e homeostase', 2::numeric),
  ('02', 1, 'Introdução à microbiologia', 4::numeric),
  ('02', 2, 'Microbiota humana', 3::numeric),
  ('02', 3, 'Mecanismos de transmissão', 6::numeric),
  ('02', 4, 'Bactérias de interesse clínico', 6::numeric),
  ('02', 5, 'Vírus de interesse clínico', 6::numeric),
  ('02', 6, 'Fungos', 3::numeric),
  ('02', 7, 'Parasitologia', 6::numeric),
  ('02', 8, 'Resistência antimicrobiana', 5::numeric),
  ('02', 9, 'Prevenção e controle', 6::numeric),
  ('03', 1, 'Biossegurança e riscos no trabalho em saúde', 4::numeric),
  ('03', 2, 'Higiene das mãos: os cinco momentos', 5::numeric),
  ('03', 3, 'Precauções padrão', 5::numeric),
  ('03', 4, 'Precauções por transmissão e isolamento', 6::numeric),
  ('03', 5, 'EPI e EPC', 5::numeric),
  ('03', 6, 'Limpeza, desinfecção, esterilização e CME', 7::numeric),
  ('03', 7, 'PGRSS: gerenciamento de resíduos', 5::numeric),
  ('03', 8, 'Segurança do paciente e NSP', 4::numeric),
  ('03', 9, 'CCIH e vigilância de infecção', 2::numeric),
  ('03', 10, 'Acidentes com material biológico', 2::numeric),
  ('04', 1, 'História da saúde no Brasil e Reforma Sanitária', 5::numeric),
  ('04', 2, 'Direito à saúde na Constituição e seguridade social', 4::numeric),
  ('04', 3, 'Lei Orgânica da Saúde (8.080/1990)', 6::numeric),
  ('04', 4, 'Participação e controle social (8.142/1990)', 5::numeric),
  ('04', 5, 'Princípios doutrinários e organizativos', 6::numeric),
  ('04', 6, 'Níveis de atenção e Redes de Atenção à Saúde', 5::numeric),
  ('04', 7, 'Atenção Primária, ESF e território', 7::numeric),
  ('04', 8, 'Programas, redes e políticas ministeriais', 4::numeric),
  ('04', 9, 'Financiamento do SUS e da APS', 4::numeric),
  ('04', 10, 'Vigilância em saúde e notificação compulsória', 4::numeric),
  ('05', 1, 'História e identidade profissional', 5::numeric),
  ('05', 2, 'Lei 7.498/1986', 6::numeric),
  ('05', 3, 'Decreto 94.406/1987 e atribuições', 7::numeric),
  ('05', 4, 'Código de Ética dos Profissionais de Enfermagem', 7::numeric),
  ('05', 5, 'Atribuições da equipe e limites', 5::numeric),
  ('05', 6, 'Bioética e autonomia', 6::numeric),
  ('05', 7, 'Sigilo profissional', 5::numeric),
  ('05', 8, 'Responsabilidade civil, penal e administrativa', 4::numeric),
  ('05', 9, 'Processo ético-disciplinar', 3::numeric),
  ('05', 10, 'Direitos do paciente e consentimento', 2::numeric),
  ('06', 1, 'Psicologia e saúde', 4::numeric),
  ('06', 2, 'Desenvolvimento humano', 5::numeric),
  ('06', 3, 'Humanização (PNH)', 6::numeric),
  ('06', 4, 'Relação profissional-paciente-família', 8::numeric),
  ('06', 5, 'Adoecimento e hospitalização', 6::numeric),
  ('06', 6, 'Dor', 5::numeric),
  ('06', 7, 'Morte e luto', 6::numeric),
  ('06', 8, 'Sofrimento psíquico e estigma', 5::numeric),
  ('06', 9, 'Cuidado com o cuidador', 5::numeric)
) as v(codigo, ordem, titulo, horas)
join componentes c on c.codigo = v.codigo
on conflict (componente_id, ordem) do nothing;

-- Nível de Bloom derivado do verbo do objetivo (heurística); revisar com o educador.
insert into objetivos (unidade_id, ordem, texto, bloom)
select u.id, 1, v.texto, v.bloom
from (values
  ('01', 1, 'identificar níveis de organização, terminologia e cavidades para descrever corretamente um procedimento.', 'lembrar'),
  ('01', 2, 'relacionar a estrutura da pele à barreira, à termorregulação e ao risco de lesão.', 'entender'),
  ('01', 3, 'localizar estruturas ósseas e articulares usadas em posicionamento, imobilização e punção, e explicar a função de sustentação e proteção.', 'lembrar'),
  ('01', 4, 'explicar contração, tônus e movimento para justificar mobilização e prevenção de atrofia e contraturas.', 'entender'),
  ('01', 5, 'relacionar organização do sistema nervoso a nível de consciência, sensibilidade, dor e resposta motora.', 'entender'),
  ('01', 6, 'explicar regulação hormonal e relacioná-la a glicemia, estresse, metabolismo e crescimento.', 'entender'),
  ('01', 7, 'explicar circulação, débito cardíaco e pressão arterial para interpretar pulso, PA, perfusão e edema.', 'entender'),
  ('01', 8, 'explicar ventilação e troca gasosa para interpretar frequência, ausculta e saturação.', 'entender'),
  ('01', 9, 'relacionar estrutura e função digestória a alimentação, sondas e eliminações.', 'entender'),
  ('01', 10, 'explicar formação da urina e equilíbrio hidroeletrolítico para interpretar diurese e balanço hídrico.', 'entender'),
  ('01', 11, 'descrever órgãos reprodutores e ciclo menstrual com linguagem científica e respeitosa, apoiando cuidados de saúde sexual e reprodutiva.', 'entender'),
  ('01', 12, 'sintetizar os sistemas em um único modelo de regulação e aplicá-lo a casos.', 'entender'),
  ('02', 1, 'diferenciar bactéria, vírus, fungo e parasita e dar um exemplo de cada.', 'entender'),
  ('02', 2, 'explicar por que a microbiota protege e quando causa infecção.', 'entender'),
  ('02', 3, 'identificar os elos da cadeia num caso e dizer onde interromper.', 'lembrar'),
  ('02', 4, 'associar o grupo bacteriano ao tipo de infecção e à precaução.', 'entender'),
  ('02', 5, 'associar o vírus à via de transmissão, à prevenção e ao sinal a comunicar.', 'entender'),
  ('02', 6, 'reconhecer o paciente de risco e a medida de prevenção.', 'lembrar'),
  ('02', 7, 'descrever a transmissão e a prevenção das parasitoses mais comuns.', 'entender'),
  ('02', 8, 'explicar como a resistência surge e o que o técnico faz para contê-la.', 'entender'),
  ('02', 9, 'escolher e justificar a medida que interrompe a cadeia num caso dado.', 'aplicar'),
  ('03', 1, 'identificar os quatro grupos de risco do ambiente de saúde e a medida de controle básica de cada um.', 'lembrar'),
  ('03', 2, 'executar a higiene das mãos com técnica e tempo corretos nos cinco momentos da OMS.', 'aplicar'),
  ('03', 3, 'aplicar precauções padrão a todo paciente, independentemente de diagnóstico.', 'aplicar'),
  ('03', 4, 'escolher a combinação de precauções (padrão + contato/gotículas/aerossóis) para um caso, com base no mecanismo de transmissão.', 'aplicar'),
  ('03', 5, 'demonstrar paramentação e desparamentação corretas e conservar o EPI.', 'aplicar'),
  ('03', 6, 'classificar o artigo e indicar o processamento mínimo, descrevendo o fluxo na CME.', 'entender'),
  ('03', 7, 'segregar resíduo no ponto de geração no grupo correto e justificar o destino.', 'aplicar'),
  ('03', 8, 'reconhecer evento adverso e descrever o fluxo de notificação.', 'lembrar'),
  ('03', 9, 'explicar o papel da CCIH e a participação do técnico na vigilância.', 'entender'),
  ('03', 10, 'descrever a conduta imediata após exposição e o fluxo de comunicação e registro.', 'entender'),
  ('04', 1, 'ordenar os marcos da saúde pública brasileira e explicar por que a Reforma Sanitária levou ao SUS na Constituição de 1988.', 'entender'),
  ('04', 2, 'explicar o direito social à saúde e a organização da seguridade social.', 'entender'),
  ('04', 3, 'localizar na Lei 8.080/1990 os objetivos, os campos de atuação e as atribuições do SUS, distinguindo o que cabe à União, aos estados e aos municípios.', 'lembrar'),
  ('04', 4, 'descrever como conferências e conselhos de saúde formulam e fiscalizam a política.', 'entender'),
  ('04', 5, 'distinguir os princípios doutrinários dos organizativos e aplicá-los a situações do cotidiano do serviço.', 'entender'),
  ('04', 6, 'posicionar um serviço em cada nível de atenção e descrever o fluxo dentro da RAS.', 'aplicar'),
  ('04', 7, 'explicar a organização da ESF e o papel do técnico de enfermagem na equipe e no território.', 'entender'),
  ('04', 8, 'identificar programas e redes vigentes, seu público e o que foi extinto ou renomeado.', 'lembrar'),
  ('04', 9, 'explicar de onde vêm os recursos do SUS e como a APS é cofinanciada hoje.', 'entender'),
  ('04', 10, 'distinguir os tipos de vigilância e aplicar prazo e destino da notificação compulsória a um caso.', 'entender'),
  ('05', 1, 'explicar a profissionalização da Enfermagem e o sentido dos símbolos e marcos legais.', 'entender'),
  ('05', 2, 'identificar na lei o exercício profissional, as categorias e o que a lei reserva a cada uma.', 'lembrar'),
  ('05', 3, 'comparar as atribuições do enfermeiro, do técnico e do auxiliar em situações reais.', 'entender'),
  ('05', 4, 'aplicar direitos, deveres e proibições do CEPE a casos fictícios, citando a versão vigente.', 'aplicar'),
  ('05', 5, 'reconhecer situações em que a tarefa recebida excede a atribuição legal do técnico e descrever a conduta correta.', 'lembrar'),
  ('05', 6, 'aplicar os quatro princípios da bioética a situações de recusa, vulnerabilidade e final de vida.', 'aplicar'),
  ('05', 7, 'delimitar o sigilo e reconhecer as exceções legais, sem transformá-lo em absoluto.', 'entender'),
  ('05', 8, 'diferenciar as três esferas de responsabilidade e identificar nexo causal e culpa em caso fictício.', 'entender'),
  ('05', 9, 'descrever o fluxo do processo ético e as penalidades, sem opinar sobre caso real.', 'entender'),
  ('05', 10, 'relacionar direitos do usuário, consentimento e prontuário à rotina do técnico.', 'entender'),
  ('06', 1, 'relacionar fatores psicológicos e sociais ao comportamento em saúde.', 'entender'),
  ('06', 2, 'reconhecer as necessidades emocionais por fase.', 'lembrar'),
  ('06', 3, 'aplicar acolhimento e ambiência numa situação de cuidado.', 'aplicar'),
  ('06', 4, 'usar pergunta aberta, silêncio e validação; identificar barreiras.', 'aplicar'),
  ('06', 5, 'reconhecer a reação e indicar a ação de apoio.', 'lembrar'),
  ('06', 6, 'aplicar a escala do serviço, registrar e comunicar.', 'aplicar'),
  ('06', 7, 'descrever o cuidado à família dentro da competência do técnico.', 'entender'),
  ('06', 8, 'reconhecer sinais e encaminhar sem estigmatizar.', 'lembrar'),
  ('06', 9, 'identificar sinais em si e nos colegas e usar estratégias de cuidado.', 'lembrar')
) as v(codigo, ordem_unidade, texto, bloom)
join componentes c on c.codigo = v.codigo
join unidades u on u.componente_id = c.id and u.ordem = v.ordem_unidade
on conflict (unidade_id, ordem) do nothing;
