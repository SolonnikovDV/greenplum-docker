-- Smoke test: Greenplum syntax support on dev_stand/greenplum
-- Run via: bash greenplum/scripts/smoke.sh

\set ON_ERROR_STOP on

\echo '=== 1. version() ==='
select version();

\echo '=== 2. appendonly + column orientation + distributed by ==='
drop table if exists dev_stand_smoke_ao_co;
create table dev_stand_smoke_ao_co (
    id int,
    marker_cd text,
    amount numeric(18, 2)
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zlib,
    compresslevel=1
)
distributed by (id);

insert into dev_stand_smoke_ao_co (id, marker_cd, amount)
select g, 'T_' || g::text, g * 1.5
from generate_series(1, 100) g;

select count(*) as row_cnt from dev_stand_smoke_ao_co;

\echo '=== 3. gp_segment_id ==='
select gp_segment_id, count(*) as seg_rows
from dev_stand_smoke_ao_co
group by 1
order by 1;

\echo '=== 4. execute on any function ==='
drop function if exists dev_stand_smoke_exec_on_any(int);
create or replace function dev_stand_smoke_exec_on_any(p_val int)
returns int
language plpgsql
as $$
begin
    return p_val + 1;
end;
$$
execute on any;

select dev_stand_smoke_exec_on_any(41) as fn_result;

\echo '=== 5. explain (GP planner) ==='
explain (costs off)
select marker_cd, sum(amount)
from dev_stand_smoke_ao_co
group by marker_cd;

\echo '=== cleanup ==='
drop function if exists dev_stand_smoke_exec_on_any(int);
drop table if exists dev_stand_smoke_ao_co;

\echo '=== smoke: OK ==='
