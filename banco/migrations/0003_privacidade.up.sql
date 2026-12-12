-- 0003 · Privacidade (consentimentos, solicitações do titular, auditoria, registros de acesso)
-- Dicionário §6 e §7. Prazos de retenção de `auditoria` e `registros_acesso` seguem PENDENTES
-- (D7 para a auditoria; a aplicabilidade do art. 15 do Marco Civil depende da Q2): esta migration
-- cria as tabelas e não define a rotina de descarte.

create table consentimentos (
  id              uuid primary key default uuidv7(),
  usuario_id      uuid not null references usuarios(id),
  finalidade      text not null,
  base_legal      text not null,
  versao_politica text not null,
  concedido       boolean not null,
  concedido_em    timestamptz not null default now(),
  revogado_em     timestamptz,
  evidencia       text,
  criado_em       timestamptz not null default now(),
  check (revogado_em is null or revogado_em >= concedido_em)
);
create index ix_consentimentos_usuario on consentimentos (usuario_id);

alter table usuarios
  add constraint fk_usuarios_responsavel
  foreign key (responsavel_consentimento_id) references consentimentos(id);

create table solicitacoes_titular (
  id           uuid primary key default uuidv7(),
  usuario_id   uuid references usuarios(id),
  tipo         text not null check (tipo in ('acesso','correcao','exclusao','portabilidade','revogacao')),
  aberta_em    timestamptz not null default now(),
  prazo_em     timestamptz not null,
  concluida_em timestamptz,
  resultado    text,
  check (concluida_em is null or concluida_em >= aberta_em)
);

create table auditoria (
  id          uuid primary key default uuidv7(),
  quem        uuid,                      -- sem FK: a trilha sobrevive à exclusão da conta
  papel       text,
  acao        text not null,
  alvo_tipo   text not null,
  alvo_id     uuid,
  antes       jsonb,
  depois      jsonb,
  em          timestamptz not null default now()
);
create index ix_auditoria_alvo on auditoria (alvo_tipo, alvo_id);
create index ix_auditoria_em   on auditoria (em);

create table registros_acesso (
  id         uuid primary key default uuidv7(),
  usuario_id uuid references usuarios(id),
  ip         inet not null,
  em         timestamptz not null default now(),
  rota       text
);
create index ix_registros_acesso_em on registros_acesso (em);
