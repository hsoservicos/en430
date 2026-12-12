-- 0005 · Avaliação (questões, alternativas, tags, blueprints, avaliações, respostas)
-- Dicionário §5. Evita o erro P1 do EN_430: a mesma questão duas vezes na mesma prova,
-- e a mesma pergunta repetida com prefixo (enunciado_chave).

create table questoes (
  id             uuid primary key default uuidv7(),
  componente_id  uuid not null references componentes(id),
  unidade_id     uuid not null references unidades(id),
  objetivo_id    uuid references objetivos(id),
  tipo           text not null check (tipo in ('multipla_escolha','associacao','ordenacao','resposta_curta')),
  enunciado      text not null check (length(btrim(enunciado)) > 0),
  -- chave normalizada: minúsculas e espaços colapsados; barra pergunta repetida no componente
  enunciado_chave text generated always as
                  (lower(regexp_replace(btrim(enunciado), '\s+', ' ', 'g'))) stored,
  dificuldade    text not null check (dificuldade in ('facil','media','dificil')),
  bloom          text not null check (bloom in ('lembrar','entender','aplicar','analisar','avaliar','criar')),
  sensivel       boolean not null default false,
  norma_versao   text,
  status         text not null default 'rascunho'
                 check (status in ('rascunho','em_revisao','validada','publicada','retirada')),
  versao         int  not null default 1 check (versao > 0),
  autor_id       uuid references usuarios(id),
  revisor_id     uuid references usuarios(id),
  criado_em      timestamptz not null default now(),
  atualizado_em  timestamptz not null default now(),
  unique (componente_id, enunciado_chave)
);
create index ix_questoes_unidade on questoes (unidade_id, status);

create table alternativas (
  id          uuid primary key default uuidv7(),
  questao_id  uuid not null references questoes(id) on delete cascade,
  ordem       int  not null check (ordem > 0),
  texto       text not null,
  correta     boolean not null default false,
  feedback    text,
  unique (questao_id, ordem)
);

create table tags (
  id   uuid primary key default uuidv7(),
  nome text not null unique
);
create table questao_tags (
  questao_id uuid not null references questoes(id) on delete cascade,
  tag_id     uuid not null references tags(id),
  primary key (questao_id, tag_id)
);

create table blueprints (
  id            uuid primary key default uuidv7(),
  componente_id uuid not null references componentes(id),
  nome          text not null,
  regras        jsonb not null default '{}'::jsonb,   -- distribuição por unidade, nível e dificuldade
  criado_em     timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);

create table avaliacoes (
  id           uuid primary key default uuidv7(),
  usuario_id   uuid not null references usuarios(id),
  blueprint_id uuid references blueprints(id),
  tipo         text not null check (tipo in ('formativa','somativa','diagnostica')),
  status       text not null default 'em_andamento' check (status in ('em_andamento','finalizada','anulada')),
  nota         numeric(5,2) check (nota is null or nota between 0 and 100),
  tentativa    int  not null default 1 check (tentativa > 0),
  iniciada_em  timestamptz not null default now(),
  finalizada_em timestamptz,
  check (finalizada_em is null or finalizada_em >= iniciada_em)
);
create index ix_avaliacoes_usuario on avaliacoes (usuario_id, iniciada_em);

create table avaliacao_questao (
  avaliacao_id uuid not null references avaliacoes(id) on delete cascade,
  questao_id   uuid not null references questoes(id),
  ordem        int  not null check (ordem > 0),
  pontos       numeric(4,2) not null default 1 check (pontos >= 0),
  primary key (avaliacao_id, questao_id),          -- a mesma questão não entra duas vezes na prova
  unique (avaliacao_id, ordem)
);

create table respostas (
  id             uuid primary key default uuidv7(),
  avaliacao_id   uuid not null,
  questao_id     uuid not null,
  alternativa_id uuid references alternativas(id),
  texto_resposta text,
  correta        boolean,
  tempo_ms       int check (tempo_ms is null or tempo_ms >= 0),
  respondida_em  timestamptz not null default now(),
  foreign key (avaliacao_id, questao_id) references avaliacao_questao(avaliacao_id, questao_id) on delete cascade,
  unique (avaliacao_id, questao_id),
  -- alternativa e texto livre são exclusivos
  check (alternativa_id is null or texto_resposta is null)
);

create trigger t_questoes_atualizado   before update on questoes   for each row execute function set_atualizado_em();
create trigger t_blueprints_atualizado before update on blueprints for each row execute function set_atualizado_em();
