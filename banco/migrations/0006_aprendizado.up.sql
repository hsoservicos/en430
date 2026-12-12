-- 0006 · Aprendizado (progresso, pseudônimos, eventos, revisão espaçada) + exclusão de conta
-- Dicionário §6. Eventos usam pseudônimo; apagar o elo na exclusão deixa os eventos sem titular.
-- Validar com o DPO antes de tratar como anonimização (decisão D6).

create table progresso (
  id            uuid primary key default uuidv7(),
  usuario_id    uuid not null references usuarios(id),
  unidade_id    uuid not null references unidades(id),
  estado        text not null default 'nao_iniciada' check (estado in ('nao_iniciada','em_andamento','concluida')),
  percentual    smallint not null default 0 check (percentual between 0 and 100),
  dominio       numeric(4,3) check (dominio is null or dominio between 0 and 1),
  atualizado_em timestamptz not null default now(),
  unique (usuario_id, unidade_id)
);

create table pseudonimos (
  usuario_id uuid primary key references usuarios(id),
  pseudonimo uuid not null unique default uuidv7()
);

create table eventos_aprendizagem (
  id         uuid primary key default uuidv7(),
  pseudonimo uuid not null,                    -- sem FK de propósito: o elo é apagado na exclusão
  tipo       text not null,
  unidade_id uuid references unidades(id),
  questao_id uuid references questoes(id),
  valor      jsonb not null default '{}'::jsonb,
  em         timestamptz not null default now()
);
create index ix_eventos_pseudonimo on eventos_aprendizagem (pseudonimo, em);

create table revisao_espacada (
  id               uuid primary key default uuidv7(),
  usuario_id       uuid not null references usuarios(id),
  questao_id       uuid not null references questoes(id),
  proxima_em       date not null,
  intervalo_dias   int  not null check (intervalo_dias > 0),
  acertos_seguidos int  not null default 0 check (acertos_seguidos >= 0),
  unique (usuario_id, questao_id)
);
create index ix_revisao_proxima on revisao_espacada (usuario_id, proxima_em);

create trigger t_progresso_atualizado before update on progresso for each row execute function set_atualizado_em();

-- Exclusão de conta (LGPD arts. 15, 16 e 18): apaga o que é da pessoa, anonimiza a linha de usuário e
-- mantém a prova legal (consentimentos e solicitações). Eventos ficam sem elo com o titular.
create function excluir_usuario(p_usuario uuid) returns void language plpgsql as $$
begin
  if not exists (select 1 from usuarios where id = p_usuario and excluido_em is null) then
    raise exception 'usuário % inexistente ou já excluído', p_usuario;
  end if;
  delete from pseudonimos      where usuario_id = p_usuario;   -- rompe o elo dos eventos
  delete from revisao_espacada where usuario_id = p_usuario;
  delete from progresso        where usuario_id = p_usuario;
  delete from avaliacoes       where usuario_id = p_usuario;   -- cascade: avaliacao_questao e respostas
  delete from matriculas       where usuario_id = p_usuario;
  delete from usuario_papeis   where usuario_id = p_usuario;
  update registros_acesso set usuario_id = null where usuario_id = p_usuario;
  update usuarios
     set nome = '[removido]', email = null, instituicao = null, senha_hash = '!',
         ativo = false, ultimo_acesso_em = null, excluido_em = now()
   where id = p_usuario;
end $$;
