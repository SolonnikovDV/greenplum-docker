-- L01_sequences: 6 objects
\set ON_ERROR_STOP off

-- source: greenplum/scripts/stg/Sequences/ft_special_needs_epk_id_seq.sql
-- object: s_grnplm_vd_rozn_ss_stg.ft_special_needs_epk_id_seq (sequence)
CREATE SEQUENCE s_grnplm_vd_rozn_ss_stg.ft_special_needs_epk_id_seq
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9223372036854775807
START 1;


-- source: greenplum/scripts/stg/Sequences/ft_tech_special_needs_id_seq.sql
-- object: s_grnplm_vd_rozn_ss_stg.ft_tech_special_needs_id_seq (sequence)
CREATE SEQUENCE s_grnplm_vd_rozn_ss_stg.ft_tech_special_needs_id_seq
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9223372036854775807
START 1;


-- source: greenplum/scripts/core/sequences/seq_dq_checks_history_id.sql
-- object: s_grnplm_vd_rozn_ss_core.seq_dq_checks_history_id (sequence)
CREATE SEQUENCE s_grnplm_vd_rozn_ss_core.seq_dq_checks_history_id;


-- source: greenplum/scripts/core/sequences/seq_dq_id_seguence.sql
-- object: s_grnplm_vd_rozn_ss_core.seq_dq_id_seguence (sequence)
CREATE SEQUENCE s_grnplm_vd_rozn_ss_core.seq_dq_id_seguence
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- source: greenplum/scripts/core/sequences/sq_error_table.sql
-- object: s_grnplm_vd_rozn_ss_core.sq_error_table (sequence)
CREATE SEQUENCE s_grnplm_vd_rozn_ss_core.sq_error_table
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9223372036854775807
START 1;


-- source: greenplum/scripts/core/sequences/sq_procedure_run_id.sql
-- object: s_grnplm_vd_rozn_ss_core.sq_procedure_run_id (sequence)
CREATE SEQUENCE s_grnplm_vd_rozn_ss_core.sq_procedure_run_id
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9223372036854775807
START 1;

