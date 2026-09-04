-- L02_infra_tables: 15 objects
\set ON_ERROR_STOP off

-- source: greenplum/scripts/stg/tables/etl_bk9scn.sql
-- object: s_grnplm_vd_rozn_ss_stg.etl_bk9scn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.etl_bk9scn (
	dmmartcd varchar(30) NULL,
	scenariocd varchar(30) NULL,
	sql_level int4 NOT NULL DEFAULT 1,
	sql_thread int4 NOT NULL DEFAULT 1,
	sql_order int4 NOT NULL,
	sql_line varchar(15000) NULL,
	description varchar(2000) NULL
)
WITH (
	appendonly=false
)
DISTRIBUTED BY (dmmartcd, scenariocd, sql_level, sql_thread);


-- source: greenplum/scripts/stg/tables/ref_ctl_source_params_to_del.sql
-- object: s_grnplm_vd_rozn_ss_stg.ref_ctl_source_params (table)
create table s_grnplm_vd_rozn_ss_stg.ref_ctl_source_params
(
  scenariocd       varchar,
  ctl_name         varchar,
  pxf_server       varchar,
  pxf_subscription varchar,
  start_dt         varchar,
  end_dt           varchar,
  node             varchar,
  batch_size       varchar
)
  distributed by (ctl_name);


-- source: greenplum/scripts/core/tables/srv_etl_params.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_etl_params (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.srv_etl_params (
	process_cd varchar(64) NOT NULL,
	parameter_cd varchar(64) NOT NULL,
	parameter_value_txt text NULL
)
WITH (
	appendonly=false
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/srv_procedure_log.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_procedure_log (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.srv_procedure_log (
	run_id int8 NOT NULL,
	event_ts timestamp(0) NOT NULL,
	procedure_nm text NOT NULL,
	event_type_cd varchar(64) NOT NULL,
	event_txt text NULL
)
WITH (
	appendonly=false
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/srv_save_run_id.sql
-- object: s_grnplm_vd_rozn_ss_core.srv_save_run_id (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.srv_save_run_id (
	run_id int8 NULL,
	func_name varchar NULL,
	event_type_cd varchar NULL,
	error_text text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (run_id);


-- source: greenplum/scripts/core/tables/t_dq_check_controller.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dq_check_controller (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_dq_check_controller (
    check_index         TEXT,                   -- 'PAYROLL_CHECK'
    function_name       TEXT NOT NULL,          -- полное имя функции DQ
    arg_names           TEXT,                   -- 'p_date_from,p_date_to,p_thread_name,p_search_depth,p_threshold_value'
    arg_values          TEXT,                   -- 'p_search_depth: 2 month, p_threshold_value: {unique_epk: 10, total_amount: 20, epk_changes: 10}'
    yaml_params         TEXT,                   -- '[p_date_from], [p_date_to]'
    check_description   TEXT,                   -- описание проверки
    metric_name         TEXT                    -- статическое имя метрики
) distributed by(check_index);


-- source: greenplum/scripts/core/tables/t_dq_check_results.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dq_check_results (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_dq_check_results (
    id                BIGSERIAL,
    team              TEXT NOT NULL DEFAULT 'SSDWH', -- тут будет отражаться команда
    check_index       TEXT,     -- индекс из контроллера
    function_name     TEXT,
    parameters        JSONB,
    check_result      BOOLEAN,  -- принимает 'true' или 'false'
    check_status      TEXT,     -- INFO, WARN, ALERT
    details           TEXT,
    metric_name       TEXT,
    check_date        TIMESTAMPTZ DEFAULT now()
) distributed by(check_index);


-- source: greenplum/scripts/stg/tables/t_dq_checkpoints_income.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_dq_checkpoints (table)
create table s_grnplm_vd_rozn_ss_stg.t_dq_checkpoints (
  table_name text,
  check_ts timestamp default now(),
  total_rows bigint,
  dup_count bigint,
  dup_percent numeric(5,2),
  data_hash text
)
with (
  appendonly = true,
  orientation = column,
  compresstype = zstd,
  compresslevel = 4
) distributed randomly;


-- source: greenplum/scripts/stg/tables/t_dq_duplicates_reference_data.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_dq_duplicates_reference_data (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_dq_duplicates_reference_data (
    ref_id BIGINT DEFAULT nextval('s_grnplm_vd_rozn_ss_core.seq_dq_id_seguence'),
    ref_function_name TEXT NOT NULL,
    reference_snapshot JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- source: greenplum/scripts/core/tables/t_dq_func_mapping.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dq_func_mapping (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_dq_func_mapping (
    function_name  TEXT NOT NULL,
    target_column  TEXT NOT NULL,   -- 'check_result', 'check_status', 'details', 'metric_name'
    source_column  TEXT,            -- имя колонки в результате функции (NULL для static_value)
    static_value   TEXT            -- статическое значение (если source_column IS NULL)
) distributed by(function_name);


-- source: greenplum/scripts/stg/tables/t_dq_inn_dynamics.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_dq_inn_dynamics (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_dq_inn_dynamics (
    id BIGINT,
    measurement_date DATE NOT NULL,
    current_period_start DATE NOT NULL,
    current_period_end DATE NOT NULL,
    previous_period_start DATE NOT NULL,
    previous_period_end DATE NOT NULL,
    current_null_count BIGINT NOT NULL,
    current_total_count BIGINT NOT NULL,
    current_null_percent NUMERIC(5,2) NOT NULL,
    current_invalid_count BIGINT NOT NULL,
    current_invalid_percent NUMERIC(5,2) NOT NULL,
    previous_null_count BIGINT NOT NULL,
    previous_total_count BIGINT NOT NULL,
    previous_null_percent NUMERIC(5,2) NOT NULL,
    previous_invalid_count BIGINT NOT NULL,
    previous_invalid_percent NUMERIC(5,2) NOT NULL,
    change_null_percent NUMERIC(5,2) NOT NULL,
    change_invalid_percent NUMERIC(5,2) NOT NULL,
    threshold_value INT NOT NULL,
    thread_name VARCHAR(100),
    check_status VARCHAR(10),
    details TEXT,
    record_hash VARCHAR(64),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ;


-- source: greenplum/scripts/core/tables/t_dq_monitoring_income.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dq_monitoring (table)
create table s_grnplm_vd_rozn_ss_core.t_dq_monitoring
(
  team varchar default 'SSDWH',
  created_at timestamp default ('now'::text)::timestamp without time zone,
  scenario varchar, -- берется из log_source по имени функции
  ctl_name varchar, -- берется из log_source по имени функции
  func_name varchar, -- берется из параметров функции dq
  sub_name varchar, -- берется из log_source по имени функции
  start_ctl timestamp, -- берется из log_source по имени функции
  end_ctl timestamp, -- берется из log_source по имени функции
  is_success bool, -- берется из log_source по имени функции
  null_check_inf jsonb, -- забираются значения из работы функции dq, содержит количество, %, алерт
  null_check_alert varchar,
  dup_check_inf jsonb, -- забираются значения из работы функции dq, содержит количество, %, алерт
  dup_check_alert varchar,
  rows_increase_check_inf jsonb, -- забираются значения из работы функции dq, содержит количество, %, алерт
  rows_increase_check_alert varchar
)
with (
  appendonly = true,
  orientation = column,
  compresstype = zstd,
  compresslevel = 4
)
distributed randomly ;


-- source: greenplum/scripts/stg/tables/t_dq_null_reference_data.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_dq_null_reference_data (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_dq_null_reference_data (
    ref_id BIGINT DEFAULT nextval('s_grnplm_vd_rozn_ss_core.seq_dq_id_seguence'),
    ref_function_name TEXT NOT NULL,
    ref_table_name TEXT DEFAULT 'ALL_TABLES',
    reference_snapshot JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ;


-- source: greenplum/scripts/core/functions/etl_log_check.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dq_proc_info_storage (table)
-- -------------------------------------------------
-- Шаг 1: создание справочника сценариев с потоками и функциями в них
drop table if exists s_grnplm_vd_rozn_ss_core.ref_pipeline_procedures;
create table if not exists s_grnplm_vd_rozn_ss_core.ref_pipeline_procedures(
  scenariocd text, thread text, procedure_nm text
);

-- Шаг 2: вставка proxy объектов
insert into s_grnplm_vd_rozn_ss_core.ref_pipeline_procedures(scenariocd , thread , procedure_nm )
values
	('EPKCAMPAIGNDAILY','SSDWH_epk_campaign_daily', 'f_stg_proxy_mart_epk_campaign_daily'),
	('GEOSTR','SSDWH_stg_v_ref_geostr_xmap_freeze_daily', 'f_stg_proxy_mart_v_ref_geostr_xmap_freeze_daily'),
	('FTCLIENTAGGRMMTH','SSDWH_stg_ft_client_aggr_mnth', 'f_stg_proxy_mart_ft_client_aggr_mnth'),
	('SCDDEPAGRMNTUNION','SSDWH_stg_scd_dep_agrmnt_union', 'f_stg_proxy_mart_scd_dep_agrmnt_union'),
	('FTDEPAGRMNTTXNDETUNION','SSDWH_stg_ft_dep_agrmnt_txn_det_union', 'f_stg_proxy_mart_stg_ft_dep_agrmnt_txn_det_union'),
	('DEPAGRMNTRSTATEUNION','SSDWH_ft_dep_agrmnt_state_union', 'f_stg_proxy_mart_ft_dep_agrmnt_state_union'),
	('DEPAGRMNTAGGR','SSDWH_stg_dep_agrmnt_aggr', 'f_stg_proxy_mart_dep_agrmnt_aggr'),
	('SCDCARDAGRMNTUNION','SSDWH_stg_scd_card_agrmnt_union', 'f_stg_proxy_mart_scd_card_agrmnt_union'),
	('MERCHANTSWAYPPRB','SSDWH_stg_merchants_way_pprb', 'f_stg_proxy_mart_merchants_way_pprb'),
	('FTTXNDETUNION','SSDWH_stg_ft_txn_det_union', 'f_stg_proxy_mart_ft_txn_det_union'),
	('TAGRTRADEOPTN','SSDWH_stg_t_agr_trade_optn', 'f_stg_proxy_mart_t_agr_trade_optn'),
	('TAGRTRADECOAPIF','SSDWH_stg_t_agr_trade_coa_pif', 'f_stg_proxy_mart_t_agr_trade_coa_pif'),
	('TAGRTRADECOADUHIST','SSDWH_stg_t_agr_trade_coa_du_hist', 'f_stg_proxy_mart_t_agr_trade_coa_du_hist'),
	('TAGRBALPROD','SSDWH_t_agr_bal_prod', 'f_stg_proxy_mart_t_agr_bal_prod');

-- Шаг 3: вставка функций из сценария с парсингом строки sql_line
insert into s_grnplm_vd_rozn_ss_core.ref_pipeline_procedures(scenariocd, thread, procedure_nm)
select
    scenariocd,
    '',
    parts[2]
from (
    select
        scenariocd,
        regexp_matches(sql_line, '([^\s\.\(\),;]+)\s*\.\s*([^\s\.\(\),;]+)', 'g') AS parts
    from s_grnplm_vd_rozn_ss_stg.etl_bk9scn
    where scenariocd = 'ORIGFTPARENTFEATURES'
) as matches
where parts is not null;


-- шаг 4: создаем физическую таблицу для хранения результатов
drop table if exists s_grnplm_vd_rozn_ss_core.t_dq_proc_info_storage cascade;
create table s_grnplm_vd_rozn_ss_core.t_dq_proc_info_storage (
    scenario text,
    ctl_name text,
    func_name text,
    stat text,
    err text,
    load_ts timestamp default current_timestamp
)
distributed replicated;

-- шаг 5: создаем view для доступа к данным
drop view if exists s_grnplm_vd_rozn_ss_core.v_dq_proc_info_storage;
create or replace view s_grnplm_vd_rozn_ss_core.v_dq_proc_info_storage as
select
    scenario,
    ctl_name,
    func_name,
    stat,
    err,
    load_ts
from s_grnplm_vd_rozn_ss_core.t_dq_proc_info_storage
order by scenario, func_name desc ;

-- шаг 6: создаем функцию с записью в таблицу
drop function if exists s_grnplm_vd_rozn_ss_core.f_dq_proc_info_monitoring(text);


-- source: greenplum/scripts/stg/tables/t_dq_type_pf_amount_dynamics.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_dq_type_pf_amount_dynamics (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_dq_type_pf_amount_dynamics (
    id BIGINT,
    measurement_date DATE NOT NULL,
    current_period_start DATE NOT NULL,
    current_period_end DATE NOT NULL,
    previous_period_start DATE NOT NULL,
    previous_period_end DATE NOT NULL,
    current_type_pf_count BIGINT NOT NULL,
    previous_type_pf_count BIGINT NOT NULL,
    current_total_amount NUMERIC(38,2) NOT NULL,
    previous_total_amount NUMERIC(38,2) NOT NULL,
    new_type_pf_count BIGINT NOT NULL,
    disappeared_type_pf_count BIGINT NOT NULL,
    changed_type_pf_count BIGINT NOT NULL,
    total_change_percent NUMERIC(5,2) NOT NULL,
    threshold_value INT NOT NULL,
    thread_name VARCHAR(100),
    check_status VARCHAR(10),
    details TEXT,
    outliers TEXT,
    record_hash VARCHAR(64),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ;

-- =============================================
-- Блок: CI04549881_pfr
-- Коммит: 75206df8
-- Всего файлов: 59
-- =============================================;


