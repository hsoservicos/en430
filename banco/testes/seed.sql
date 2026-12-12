-- Verifica o seed do currículo do Módulo I (aplicado DUAS vezes: idempotência). Não altera dados.
\set ON_ERROR_STOP on
create function pg_temp.espera(descricao text, condicao boolean) returns void language plpgsql as $$
begin
  if condicao is not true then raise exception 'FALHOU · %', descricao; end if;
  raise notice 'ok   · %', descricao;
end $$;

select pg_temp.espera('1 curso, 6 componentes, 60 unidades, 60 objetivos (sem duplicar na 2ª carga)',
  (select count(*) from cursos)=1 and (select count(*) from componentes)=6
  and (select count(*) from unidades)=60 and (select count(*) from objetivos)=60);
select pg_temp.espera('carga horária total do módulo = 300 h',
  (select sum(carga_horaria) from componentes) = 300);
select pg_temp.espera('soma das horas das unidades = carga horária de cada matéria',
  (select count(*) from componentes c
     join (select componente_id, sum(horas) h from unidades group by 1) u on u.componente_id = c.id
    where u.h <> c.carga_horaria) = 0);
select pg_temp.espera('toda unidade tem exatamente 1 objetivo',
  (select count(*) from unidades u where (select count(*) from objetivos o where o.unidade_id = u.id) <> 1) = 0);
select pg_temp.espera('prioridades: 4 alta e 2 media',
  (select count(*) filter (where prioridade='alta') = 4 and count(*) filter (where prioridade='media') = 2 from componentes));
select pg_temp.espera('PPC não inventado (Q1 indefinida): ppc_versions vazio', (select count(*) from ppc_versions) = 0);
select pg_temp.espera('o seed não inventa conteúdo: 0 conteúdos, 0 questões, 0 fontes',
  (select count(*) from conteudos)=0 and (select count(*) from questoes)=0 and (select count(*) from fontes)=0);
\echo === SEED OK ===
