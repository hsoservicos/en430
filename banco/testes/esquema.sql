-- Teste do esquema (migrations 0001 a 0006). Roda numa transação e desfaz tudo no fim.
-- Uso: psql -v ON_ERROR_STOP=1 -f esquema.sql   (banco descartável com as migrations aplicadas)
\set ON_ERROR_STOP on
begin;

-- Executa um comando que DEVE falhar com o SQLSTATE esperado; falha o teste se não falhar.
create function pg_temp.espera_erro(descricao text, comando text, esperado text) returns void
language plpgsql as $$
declare estado text;
begin
  begin
    execute comando;
  exception when others then
    get stacked diagnostics estado = returned_sqlstate;
    if estado = esperado then
      raise notice 'ok   · %', descricao;
      return;
    end if;
    raise exception 'FALHOU · %: esperado %, veio % (%)', descricao, esperado, estado, sqlerrm;
  end;
  raise exception 'FALHOU · %: o comando não falhou', descricao;
end $$;

create function pg_temp.espera(descricao text, condicao boolean) returns void
language plpgsql as $$
begin
  if condicao is not true then raise exception 'FALHOU · %', descricao; end if;
  raise notice 'ok   · %', descricao;
end $$;

-- ---------- estrutura ----------
select pg_temp.espera('31 tabelas no esquema (fora a de controle schema_migrations)',
  (select count(*) from information_schema.tables where table_schema='public' and table_type='BASE TABLE'
      and table_name <> 'schema_migrations') = 31);
select pg_temp.espera('7 papéis semeados', (select count(*) from papeis) = 7);

-- ---------- massa mínima ----------
insert into cursos (id, nome, eixo, carga_horaria) values ('00000000-0000-7000-8000-000000000001','Técnico em Enfermagem','Ambiente e Saúde',1200);
insert into componentes (id, curso_id, codigo, nome, carga_horaria)
  values ('00000000-0000-7000-8000-000000000002','00000000-0000-7000-8000-000000000001','03','Biossegurança',45);
insert into unidades (id, componente_id, ordem, titulo, horas)
  values ('00000000-0000-7000-8000-000000000003','00000000-0000-7000-8000-000000000002',1,'Higiene das mãos',5);
insert into usuarios (id, nome, email, senha_hash)
  values ('00000000-0000-7000-8000-000000000010','Ana','ana@exemplo.test','$2y$hash'),
         ('00000000-0000-7000-8000-000000000011','Bia','bia@exemplo.test','$2y$hash');

insert into tags (nome) values ('t1');
select pg_temp.espera('chave primária é UUID versão 7',
  (select substr(id::text,15,1) = '7' from tags where nome = 't1'));

-- ---------- pessoas ----------
select pg_temp.espera_erro('e-mail repetido com caixa diferente',
  $q$insert into usuarios (nome,email,senha_hash) values ('Ana2','ANA@exemplo.test','h')$q$, '23505');
select pg_temp.espera_erro('conta ativa sem e-mail',
  $q$insert into usuarios (nome,email,senha_hash) values ('Sem email',null,'h')$q$, '23514');
insert into usuario_papeis (usuario_id, papel_id)
  select '00000000-0000-7000-8000-000000000010', id from papeis where nome='estudante';
select pg_temp.espera_erro('papel repetido com turma nula (índice por expressão)',
  $q$insert into usuario_papeis (usuario_id, papel_id)
     select '00000000-0000-7000-8000-000000000010', id from papeis where nome='estudante'$q$, '23505');

-- ---------- conteúdo e conhecimento ----------
select pg_temp.espera_erro('mídia sem texto alternativo (RM-03)',
  $q$insert into midias (tipo,arquivo_ref,alt,licenca) values ('imagem','a.png','  ','CC BY 4.0')$q$, '23514');
select pg_temp.espera_erro('mídia sem licença (RM-04)',
  $q$insert into midias (tipo,arquivo_ref,alt,licenca) values ('imagem','a.png','mão','')$q$, '23514');
select pg_temp.espera_erro('selo verde sem vigência conferida (RM-02)',
  $q$insert into fontes (rotulo,titulo,selo) values ('F1','Lei','verde')$q$, '23514');
insert into fontes (rotulo,titulo,selo,vigencia_conferida_em) values ('F2','Portaria','verde',current_date);
select pg_temp.espera_erro('SHA-256 malformado',
  $q$insert into midias (tipo,arquivo_ref,alt,licenca,sha256) values ('imagem','b.png','x','CC0','zz')$q$, '23514');

-- ---------- avaliação (erro P1 do EN_430) ----------
insert into questoes (id, componente_id, unidade_id, tipo, enunciado, dificuldade, bloom)
  values ('00000000-0000-7000-8000-000000000020','00000000-0000-7000-8000-000000000002','00000000-0000-7000-8000-000000000003',
          'multipla_escolha','Quando higienizar as mãos?','facil','lembrar');
select pg_temp.espera_erro('mesma pergunta com caixa e espaços diferentes no componente',
  $q$insert into questoes (componente_id,unidade_id,tipo,enunciado,dificuldade,bloom)
     values ('00000000-0000-7000-8000-000000000002','00000000-0000-7000-8000-000000000003','multipla_escolha',
             '  quando   HIGIENIZAR as mãos?','facil','lembrar')$q$, '23505');
select pg_temp.espera('enunciado_chave é gerado normalizado',
  (select enunciado_chave = 'quando higienizar as mãos?' from questoes where id='00000000-0000-7000-8000-000000000020'));
insert into alternativas (id, questao_id, ordem, texto, correta)
  values ('00000000-0000-7000-8000-000000000021','00000000-0000-7000-8000-000000000020',1,'Antes de tocar o paciente',true);
insert into avaliacoes (id, usuario_id, tipo) values ('00000000-0000-7000-8000-000000000030','00000000-0000-7000-8000-000000000010','formativa');
insert into avaliacao_questao (avaliacao_id, questao_id, ordem) values ('00000000-0000-7000-8000-000000000030','00000000-0000-7000-8000-000000000020',1);
select pg_temp.espera_erro('a mesma questão duas vezes na mesma prova',
  $q$insert into avaliacao_questao (avaliacao_id,questao_id,ordem) values ('00000000-0000-7000-8000-000000000030','00000000-0000-7000-8000-000000000020',2)$q$, '23505');
select pg_temp.espera_erro('resposta com alternativa e texto livre ao mesmo tempo',
  $q$insert into respostas (avaliacao_id,questao_id,alternativa_id,texto_resposta)
     values ('00000000-0000-7000-8000-000000000030','00000000-0000-7000-8000-000000000020','00000000-0000-7000-8000-000000000021','x')$q$, '23514');
select pg_temp.espera_erro('resposta a questão que não está na prova',
  $q$insert into respostas (avaliacao_id,questao_id) values ('00000000-0000-7000-8000-000000000030','00000000-0000-7000-8000-000000000999')$q$, '23503');
insert into respostas (avaliacao_id, questao_id, alternativa_id, correta, tempo_ms)
  values ('00000000-0000-7000-8000-000000000030','00000000-0000-7000-8000-000000000020','00000000-0000-7000-8000-000000000021',true,4200);
select pg_temp.espera_erro('nota fora de 0 a 100',
  $q$update avaliacoes set nota = 120 where id='00000000-0000-7000-8000-000000000030'$q$, '23514');

-- ---------- carimbo de atualização ----------
update cursos set atualizado_em = '2000-01-01' where id='00000000-0000-7000-8000-000000000001';
select pg_temp.espera('trigger recarimba atualizado_em no UPDATE',
  (select atualizado_em > '2020-01-01' from cursos where id='00000000-0000-7000-8000-000000000001'));

-- ---------- privacidade e exclusão de conta ----------
insert into consentimentos (usuario_id, finalidade, base_legal, versao_politica, concedido)
  values ('00000000-0000-7000-8000-000000000010','estudo','consentimento','1.0',true);
insert into pseudonimos (usuario_id) values ('00000000-0000-7000-8000-000000000010');
insert into eventos_aprendizagem (pseudonimo, tipo, unidade_id)
  select pseudonimo, 'unidade_concluida','00000000-0000-7000-8000-000000000003' from pseudonimos;
insert into progresso (usuario_id, unidade_id, estado, percentual) values ('00000000-0000-7000-8000-000000000010','00000000-0000-7000-8000-000000000003','concluida',100);
insert into registros_acesso (usuario_id, ip, rota) values ('00000000-0000-7000-8000-000000000010','203.0.113.7','/login');

select excluir_usuario('00000000-0000-7000-8000-000000000010');

select pg_temp.espera('usuário anonimizado (sem nome real, sem e-mail, inativo)',
  (select nome='[removido]' and email is null and not ativo and excluido_em is not null
     from usuarios where id='00000000-0000-7000-8000-000000000010'));
select pg_temp.espera('elo do pseudônimo apagado', (select count(*) from pseudonimos) = 0);
select pg_temp.espera('eventos continuam existindo, sem titular', (select count(*) from eventos_aprendizagem) = 1);
select pg_temp.espera('respostas, avaliações e progresso removidos',
  (select count(*) from respostas)=0 and (select count(*) from avaliacoes)=0 and (select count(*) from progresso)=0);
select pg_temp.espera('prova legal preservada (consentimento)', (select count(*) from consentimentos where usuario_id='00000000-0000-7000-8000-000000000010') = 1);
select pg_temp.espera('registro de acesso desvinculado da pessoa', (select usuario_id is null from registros_acesso limit 1));
select pg_temp.espera_erro('excluir duas vezes',
  $q$select excluir_usuario('00000000-0000-7000-8000-000000000010')$q$, 'P0001');

rollback;
\echo === TODOS OS TESTES PASSARAM ===
