-- 0001 · Currículo (cursos, PPC, componentes, unidades) + função de carimbo de atualização
-- Dicionário: docs/planejamento/DICIONARIO_DE_DADOS.md §3

create function set_atualizado_em() returns trigger language plpgsql as $$
begin
  new.atualizado_em := now();
  return new;
end $$;

create table cursos (
  id            uuid primary key default uuidv7(),
  nome          text not null,
  eixo          text not null,
  carga_horaria int  not null check (carga_horaria > 0),
  ativo         boolean not null default true,
  criado_em     timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);

create table ppc_versions (
  id             uuid primary key default uuidv7(),
  curso_id       uuid not null references cursos(id),
  instituicao    text not null,
  versao         text not null,
  vigente_de     date not null,
  vigente_ate    date,
  documento_ref  text,
  criado_em      timestamptz not null default now(),
  atualizado_em  timestamptz not null default now(),
  check (vigente_ate is null or vigente_ate >= vigente_de),
  unique (curso_id, instituicao, versao)
);

create table componentes (
  id            uuid primary key default uuidv7(),
  curso_id      uuid not null references cursos(id),
  codigo        text not null unique,
  nome          text not null,
  carga_horaria int  not null check (carga_horaria > 0),
  periodo       int,
  modulo        int,
  prioridade    text not null default 'media' check (prioridade in ('alta','media')),
  ementa        text,
  criado_em     timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);

create table unidades (
  id            uuid primary key default uuidv7(),
  componente_id uuid not null references componentes(id),
  ordem         int  not null check (ordem > 0),
  titulo        text not null,
  horas         numeric(4,1) not null check (horas > 0),
  criado_em     timestamptz not null default now(),
  atualizado_em timestamptz not null default now(),
  unique (componente_id, ordem)
);

create trigger t_cursos_atualizado       before update on cursos       for each row execute function set_atualizado_em();
create trigger t_ppc_versions_atualizado before update on ppc_versions for each row execute function set_atualizado_em();
create trigger t_componentes_atualizado  before update on componentes  for each row execute function set_atualizado_em();
create trigger t_unidades_atualizado     before update on unidades     for each row execute function set_atualizado_em();
