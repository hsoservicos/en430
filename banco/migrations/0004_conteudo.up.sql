-- 0004 · Conteúdo e conhecimento (objetivos, conteúdos, mídias, fontes, validações)
-- Dicionário §4. Leva RM-02 (fonte e vigência) e RM-04 (licença e alt) para restrições do banco.

create table objetivos (
  id         uuid primary key default uuidv7(),
  unidade_id uuid not null references unidades(id),
  ordem      int  not null check (ordem > 0),
  texto      text not null,
  bloom      text not null check (bloom in ('lembrar','entender','aplicar','analisar','avaliar','criar')),
  criado_em  timestamptz not null default now(),
  atualizado_em timestamptz not null default now(),
  unique (unidade_id, ordem)
);

create table conteudos (
  id         uuid primary key default uuidv7(),
  unidade_id uuid not null references unidades(id),
  tipo       text not null check (tipo in ('leitura','caso','checklist','flashcard','pratica','video')),
  titulo     text not null,
  corpo      text not null,
  status     text not null default 'rascunho'
             check (status in ('rascunho','em_revisao','validado','publicado','retirado')),
  versao     int  not null default 1 check (versao > 0),
  autor_id   uuid references usuarios(id),
  criado_em  timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);
create index ix_conteudos_unidade on conteudos (unidade_id, status);

create table midias (
  id           uuid primary key default uuidv7(),
  tipo         text not null check (tipo in ('imagem','video','audio','documento')),
  arquivo_ref  text not null,
  alt          text not null check (length(btrim(alt)) > 0),     -- RM-03/RM-04: sem texto alternativo não entra
  autor        text,
  licenca      text not null check (length(btrim(licenca)) > 0), -- RM-04: sem licença não entra
  fonte_url    text,
  sha256       text check (sha256 ~ '^[0-9a-f]{64}$'),
  consultada_em date,
  criado_em    timestamptz not null default now()
);

create table fontes (
  id                    uuid primary key default uuidv7(),
  rotulo                text not null,                         -- ex.: F3
  titulo                text not null,
  orgao                 text,
  data_ato              date,
  link                  text,
  selo                  text not null default 'branco'
                        check (selo in ('verde','amarelo','azul','branco')),  -- 🟢 🟡 🔵 ⚪ (RM-02)
  vigencia_conferida_em date,
  nota                  text,
  criado_em             timestamptz not null default now(),
  atualizado_em         timestamptz not null default now(),
  -- selo verde exige vigência conferida
  check (selo <> 'verde' or vigencia_conferida_em is not null)
);

create table conteudo_fontes (
  conteudo_id uuid not null references conteudos(id) on delete cascade,
  fonte_id    uuid not null references fontes(id),
  trecho_ref  text,
  primary key (conteudo_id, fonte_id)
);

create table validacoes (
  id         uuid primary key default uuidv7(),
  alvo_tipo  text not null check (alvo_tipo in ('conteudo','questao','materia')),
  alvo_id    uuid not null,
  revisor_id uuid not null references usuarios(id),
  papel      text not null check (papel in ('enfermeiro','educador','psicologo')),
  resultado  text not null check (resultado in ('aprovado','com_correcoes','reprovado')),
  parecer    text not null,
  emitida_em timestamptz not null default now(),
  prazo_em   date
);
create index ix_validacoes_alvo on validacoes (alvo_tipo, alvo_id);

create trigger t_objetivos_atualizado before update on objetivos for each row execute function set_atualizado_em();
create trigger t_conteudos_atualizado before update on conteudos for each row execute function set_atualizado_em();
create trigger t_fontes_atualizado    before update on fontes    for each row execute function set_atualizado_em();
