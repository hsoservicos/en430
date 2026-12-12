-- 0002 · Pessoas (usuários, papéis, turmas, matrículas)
-- Dicionário §6. Sem CPF, sem dado de saúde, sem biometria (PRD §5.6).
-- O vínculo usuarios.responsavel_consentimento_id é criado na 0003 (referência circular).

create table papeis (
  id   uuid primary key default uuidv7(),
  nome text not null unique
       check (nome in ('estudante','professor','revisor','preceptor','coordenacao','admin','dpo'))
);

insert into papeis (nome) values
  ('estudante'),('professor'),('revisor'),('preceptor'),('coordenacao'),('admin'),('dpo');

create table usuarios (
  id                          uuid primary key default uuidv7(),
  nome                        text not null,
  email                       text,
  senha_hash                  text not null,          -- somente o hash gerado por password_hash()
  instituicao                 text,
  menor_de_idade              boolean not null default false,
  responsavel_consentimento_id uuid,
  ativo                       boolean not null default true,
  ultimo_acesso_em            timestamptz,
  excluido_em                 timestamptz,
  criado_em                   timestamptz not null default now(),
  atualizado_em               timestamptz not null default now(),
  -- conta ativa exige e-mail; conta excluída/anonimizada não tem
  check (excluido_em is not null or email is not null)
);
create unique index ux_usuarios_email on usuarios (lower(email));

create table turmas (
  id            uuid primary key default uuidv7(),
  componente_id uuid references componentes(id),
  nome          text not null,
  instituicao   text not null,
  periodo       text,
  ativa         boolean not null default true,
  criado_em     timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);

create table usuario_papeis (
  id         uuid primary key default uuidv7(),
  usuario_id uuid not null references usuarios(id),
  papel_id   uuid not null references papeis(id),
  turma_id   uuid references turmas(id),
  criado_em  timestamptz not null default now()
);
-- chave composta com coluna que aceita nulo não pode ser PRIMARY KEY: índice único por expressão
create unique index ux_usuario_papeis
  on usuario_papeis (usuario_id, papel_id, coalesce(turma_id, '00000000-0000-0000-0000-000000000000'::uuid));

create table matriculas (
  id         uuid primary key default uuidv7(),
  usuario_id uuid not null references usuarios(id),
  turma_id   uuid not null references turmas(id),
  situacao   text not null default 'ativa' check (situacao in ('ativa','concluida','cancelada')),
  desde      date not null default current_date,
  criado_em  timestamptz not null default now(),
  unique (usuario_id, turma_id)
);

create trigger t_usuarios_atualizado before update on usuarios for each row execute function set_atualizado_em();
create trigger t_turmas_atualizado   before update on turmas   for each row execute function set_atualizado_em();
