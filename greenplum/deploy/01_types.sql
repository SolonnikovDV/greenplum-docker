-- Layer 0b: logging composite types (required by sp_* functions)
\set ON_ERROR_STOP on

DROP TYPE IF EXISTS s_grnplm_vd_rozn_ss_core.tp_log_instance CASCADE;
DROP TYPE IF EXISTS s_grnplm_vd_rozn_ss_core.tp_log_entry CASCADE;

CREATE TYPE s_grnplm_vd_rozn_ss_core.tp_log_entry AS (
    message_txt text,
    event_type_cd varchar(64),
    event_ts timestamp(0)
);

CREATE TYPE s_grnplm_vd_rozn_ss_core.tp_log_instance AS (
    log_entries_arr s_grnplm_vd_rozn_ss_core.tp_log_entry[],
    procedure_nm text,
    run_id bigint
);

DROP TYPE IF EXISTS s_grnplm_vd_rozn_ss_core.tp_parent_static CASCADE;

CREATE TYPE s_grnplm_vd_rozn_ss_core.tp_parent_static AS (
    info_type_cd character varying(64),
    info_dt date,
    payment_amt numeric(20,4),
    child_num numeric(20,4)
);
