-- L03_tables: 380 objects
\set ON_ERROR_STOP off

-- source: greenplum/scripts/core/tables/act_child_deposits.sql
-- object: s_grnplm_vd_rozn_ss_core.act_child_deposits (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.act_child_deposits (
	parent_epk_id int8 NULL,
	child_epk_id int8 NULL,
	kind_id int4 NULL,
	open_dt date NULL,
	close_dt date NULL,
	deposit_id text NULL,
	child_birth_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (deposit_id);


-- source: greenplum/scripts/core/tables/ai_all_tasks.sql
-- object: s_grnplm_vd_rozn_ss_core.ai_all_tasks (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ai_all_tasks (
	report_dt date NULL,
	period_type text NULL,
	i_pernr int4 NULL,
	flg_dit text NULL,
	cluster_large text NULL,
	town text NULL,
	team_name_full text NULL,
	tribe_large text NULL,
	issuekey text NULL,
	project_label text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (report_dt, i_pernr);


-- source: greenplum/scripts/core/tables/base_aggr2.sql
-- object: s_grnplm_vd_rozn_ss_core.base_aggr2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.base_aggr2 (
	epk_id int8 NULL,
	report_dt date NULL,
	tb_gosb2 text NULL,
	tb_gosb text NULL,
	dep_product_cat_cd text NULL,
	product_name text NULL,
	amount numeric NULL,
	type_pf numeric(38, 16) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/client_inflow_outflow_agg.sql
-- object: s_grnplm_vd_rozn_ss_core.client_inflow_outflow_agg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.client_inflow_outflow_agg (
	sd_dead_nflag int4 NULL,
	active_flag int4 NULL,
	prev_active int4 NULL,
	cur_segment varchar NULL,
	prev_segment varchar NULL,
	status_flag varchar NULL,
	active_dc_1m int4 NULL,
	active_cc_1m int4 NULL,
	active_td_1m int4 NULL,
	active_ca_1m int4 NULL,
	is_active_payments_1m int4 NULL,
	is_active_p2p_1m int4 NULL,
	is_active_pl_1m int4 NULL,
	is_active_mg_1m int4 NULL,
	is_active_sbol_1m int4 NULL,
	is_active_mb_1m int4 NULL,
	is_active_invest_1m int4 NULL,
	is_active_ins int4 NULL,
	base int4 NULL,
	ins_dt varchar NULL,
	report_dt varchar NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/_old_cod_dep_agrmnt_split_by_epk_id.sql
-- object: s_grnplm_vd_rozn_ss_stg.cod_dep_agrmnt_split_by_epk_id (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.cod_dep_agrmnt_split_by_epk_id (
	acct_nbr text NULL,
	epk_id int8 NULL,
	row_actual_from_dt date NULL,
	row_actual_to_dt date NULL,
	ctl_validfrom date NULL,
	rnk_start int4 NULL
)
DISTRIBUTED BY (acct_nbr);


-- source: greenplum/scripts/core/tables/deposit_trust_new_source_full.sql
-- object: s_grnplm_vd_rozn_ss_core.deposit_trust_new_source_full (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.deposit_trust_new_source_full (
	objectid text NULL,
	numberdocument text NULL,
	documenttype text NULL,
	datedocument date NULL,
	expirydatedocument date NULL,
	enddate date NULL,
	documentstatus text NULL,
	owner_epk int8 NULL,
	owner_age numeric(9, 3) NULL,
	gend_owner varchar(500) NULL,
	owner_segm varchar NULL,
	owner_sbrf_employee_flag text NULL,
	trust_epk int8 NULL,
	trust_age numeric(9, 3) NULL,
	gend_trust varchar(500) NULL,
	trust_segm varchar NULL,
	trust_sbrf_employee_flag text NULL,
	acct_nbr text NULL,
	product_code varchar NULL,
	product_name varchar NULL,
	product_open_dt date NULL,
	product_close_dt date NULL,
	dep_avg_mnth_bal_rub_amt numeric NULL,
	designtb text NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/dit_jira_alpha_releases.sql
-- object: s_grnplm_vd_rozn_ss_core.dit_jira_alpha_releases (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dit_jira_alpha_releases (
	team_code int4 NULL,
	project_name text NULL,
	id int8 NULL,
	pkey_release text NULL,
	num_release int8 NULL,
	summary_release text NULL,
	created text NULL,
	release_status text NULL,
	it_id int8 NULL,
	it_name text NULL,
	conf_el_id int8 NULL,
	conf_el_name text NULL,
	type_release text NULL,
	dt_end_to_prom text NULL,
	description text NULL,
	reporter text NULL,
	assignee text NULL,
	rov_id text NULL,
	pkey_rov text NULL,
	num_rov int8 NULL,
	summary_rov text NULL,
	rov_status text NULL,
	rov_dt_start_integration text NULL,
	rov_dt_end_integration text NULL,
	unavailibality text NULL,
	dt_update_rov text NULL,
	name_domain text NULL,
	lvl_03_code int4 NULL,
	lvl_03_org_name text NULL,
	lvl_04_code int4 NULL,
	lvl_04_org_name text NULL,
	team_id int4 NULL,
	team_name text NULL,
	tribe_id int4 NULL,
	tribe_large text NULL,
	cluster_id int4 NULL,
	cluster_large text NULL,
	obesp_name_detail text NULL,
	obesp_name text NULL,
	sb_service_man_name text NULL,
	tps_ext_email text NULL,
	email text NULL,
	sb_platform text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/core/tables/dit_jira_sigma_releases.sql
-- object: s_grnplm_vd_rozn_ss_core.dit_jira_sigma_releases (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dit_jira_sigma_releases (
	team_code int4 NULL,
	project_name text NULL,
	id int8 NULL,
	pkey_release text NULL,
	num_release int8 NULL,
	summary_release text NULL,
	created text NULL,
	release_status text NULL,
	it_id int8 NULL,
	it_name text NULL,
	conf_el_id int8 NULL,
	conf_el_name text NULL,
	type_release text NULL,
	dt_end_to_prom text NULL,
	description text NULL,
	reporter text NULL,
	assignee text NULL,
	rov_id text NULL,
	pkey_rov text NULL,
	num_rov int8 NULL,
	summary_rov text NULL,
	rov_status text NULL,
	rov_dt_start_integration text NULL,
	rov_dt_end_integration text NULL,
	unavailibality text NULL,
	dt_update_rov text NULL,
	name_domain text NULL,
	lvl_03_code int4 NULL,
	lvl_03_org_name text NULL,
	lvl_04_code int4 NULL,
	lvl_04_org_name text NULL,
	team_id int4 NULL,
	team_name text NULL,
	tribe_id int4 NULL,
	tribe_large text NULL,
	cluster_id int4 NULL,
	cluster_large text NULL,
	obesp_name_detail text NULL,
	obesp_name text NULL,
	sb_service_man_name text NULL,
	tps_ext_email text NULL,
	email text NULL,
	sb_platform text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/core/tables/dm_aum_client.sql
-- object: s_grnplm_vd_rozn_ss_core.dm_aum_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dm_aum_client (
	report_dt date NULL,
	product text NULL,
	epk_id int8 NULL,
	chan text NULL,
	segment_cx text NULL,
	segment_dt date NULL,
	dvalue numeric(38, 8) NULL,
	load_ts timestamp NULL DEFAULT now()
)
WITH (
	appendonly=true,
	orientation=column,
	compresslevel=3,
	compresstype=zstd
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/dm_aum_client_daily_buf.sql
-- object: s_grnplm_vd_rozn_ss_core.dm_aum_client_daily_buf (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dm_aum_client_daily_buf (
	report_dt date NULL,
	product text NULL,
	epk_id int8 NULL,
	chan text NULL,
	segment_cx text NULL,
	segment_dt date NULL,
	dvalue numeric(38, 8) NULL,
	src varchar(1) NULL
)
WITH (
	appendonly=true,
	orientation=column
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/dm_client_marker.sql
-- object: s_grnplm_vd_rozn_ss_core.dm_client_marker (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dm_client_marker (
	epk_id int8 NULL,
	marker_cd varchar(5) NULL,
	start_dt date NULL,
	end_dt date NULL,
	last_upd_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id)
PARTITION BY LIST(marker_cd) 
          (
          PARTITION marker_wzp VALUES('WZP') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_rgs VALUES('RGS') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_mzp VALUES('MZP') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_vhl VALUES('VHL') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_mpe VALUES('MPE') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_gmr VALUES('GMR') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_bzp VALUES('BZP') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_jds VALUES('JDS') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_ompe VALUES('OMPE') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_sch VALUES('SCH') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_bmm VALUES('BMM') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_pca VALUES('PCA') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_cpa VALUES('CPA') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_inp VALUES('INP') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_pms VALUES('PMS') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_co1 VALUES('CO1') WITH (appendonly='false'), 
          PARTITION marker_ams VALUES('AMS') WITH (appendonly='false'), 
          PARTITION marker_sp3 VALUES('SP3') WITH (appendonly='false'), 
          PARTITION marker_sf3 VALUES('SF3') WITH (appendonly='false'), 
          PARTITION marker_pb3 VALUES('PB3') WITH (appendonly='false'), 
          PARTITION marker_sp4 VALUES('SP4') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_co2 VALUES('CO2') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_co3 VALUES('CO3') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_co4 VALUES('CO4') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_met VALUES('MET') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION marker_pt1 VALUES('PT1'), 
          PARTITION marker_co7 VALUES('CO7'), 
          PARTITION marker_co5 VALUES('CO5'), 
          PARTITION marker_co6 VALUES('CO6'), 
          PARTITION marker_rko VALUES('RKO'), 
          PARTITION marker_spz VALUES('SPZ'), 
          PARTITION marker_vp VALUES('VP'), 
          PARTITION marker_vbd VALUES('VBD'), 
          PARTITION marker_vbdk VALUES('VBDK'), 
          PARTITION marker_prp VALUES('PRP'), 
          DEFAULT PARTITION other
          );


-- source: greenplum/scripts/core/tables/dm_client_special_needments.sql
-- object: s_grnplm_vd_rozn_ss_core.dm_client_special_needments (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dm_client_special_needments (
	epk_id int8 NULL,
	simple_def_flg bool NULL,
	audio_only_flg bool NULL,
	sign_lang_flg bool NULL,
	no_need_spec_serv_flg bool NULL,
	slurred_speech_flg bool NULL,
	large_font_flg bool NULL,
	invalid_carriage_flg bool NULL,
	difficult_sign_flg bool NULL,
	row_actual_from_dt date NULL,
	row_actual_to_dt date NULL
)
WITH (
	appendonly=false
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/dm_parent_feature_children.sql
-- object: s_grnplm_vd_rozn_ss_core.dm_parent_feature_children (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dm_parent_feature_children (
	row_actual_from_dt date NOT NULL,
	row_actual_to_dt date NOT NULL,
	row_actual_flg bool NULL,
	parent_epk_id int8 NOT NULL,
	birth_dt date NOT NULL,
	twin_num int2 NOT NULL,
	child_epk_id int8 NULL,
	weight_prc numeric(20, 10) NOT NULL,
	source_cd varchar(64) NOT NULL
)
DISTRIBUTED BY (parent_epk_id)
PARTITION BY LIST(row_actual_flg) 
          (
          PARTITION actual VALUES(true) WITH (appendonly='false'), 
          PARTITION history VALUES(false) WITH (appendonly='false')
          );


-- source: greenplum/scripts/core/tables/dm_parent_info_children.sql
-- object: s_grnplm_vd_rozn_ss_core.dm_parent_info_children (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dm_parent_info_children (
	row_actual_from_dt date NOT NULL,
	row_actual_to_dt date NOT NULL,
	row_actual_flg bool NOT NULL,
	parent_epk_id int8 NOT NULL,
	child_epk_id int8 NULL,
	source_cd varchar(64) NOT NULL,
	source_actual_dt date NULL,
	child_birth_dt date NOT NULL,
	twin_num int2 NOT NULL
)
DISTRIBUTED BY (parent_epk_id)
PARTITION BY LIST(row_actual_flg) 
          (
          PARTITION actual VALUES(true) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION history VALUES(false) WITH (appendonly='false')
          );


-- source: greenplum/scripts/stg/tables/dm_pension_age.sql
-- object: s_grnplm_vd_rozn_ss_stg.dm_pension_age (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.dm_pension_age (
	gender_cd varchar(3) NULL,
	pension_age numeric(7, 4) NULL,
	birthdate_start_dt date NULL,
	birthdate_end_dt date NULL,
	row_actual_from_dt date NULL,
	row_actual_to_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/dm_static_parent_info_children_arch.sql
-- object: s_grnplm_vd_rozn_ss_core.dm_static_parent_info_children_arch (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.dm_static_parent_info_children_arch (
	row_actual_from_dt date NULL,
	row_actual_to_dt date NULL,
	parent_epk_id int8 NULL,
	child_epk_id int8 NULL,
	source_cd varchar(64) NULL,
	child_birth_dt date NULL,
	twin_num int2 NULL
)
DISTRIBUTED BY (parent_epk_id);


-- source: greenplum/scripts/stg/tables/etl_bktype.sql
-- object: s_grnplm_vd_rozn_ss_stg.etl_bktype (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.etl_bktype (
	dmmartcd bpchar(29) NULL,
	scenariocd bpchar(9) NULL,
	thread_id int2 NULL DEFAULT 1,
	required bpchar(1) NULL,
	load_type_cd varchar(10) NULL,
	min_rows int8 NULL DEFAULT 0,
	file_suffix varchar(77) NULL,
	folder_name varchar(255) NULL,
	table_name varchar(23) NULL,
	db_name varchar(29) NULL,
	"encoding" varchar(20) NULL,
	skip_line int4 NULL DEFAULT 0,
	description varchar(255) NULL,
	load_order int4 NULL
)
WITH (
	appendonly=false
)
DISTRIBUTED BY (dmmartcd, scenariocd, file_suffix);


-- source: greenplum/scripts/stg/tables/etl_task_param.sql
-- object: s_grnplm_vd_rozn_ss_stg.etl_task_param (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.etl_task_param (
	folder_name varchar(255) NULL,
	workflow_name varchar(255) NULL,
	workflow_inst_name varchar(255) NULL,
	worklet_inst_name varchar(255) NULL,
	session_name varchar(255) NULL,
	param_name varchar(255) NOT NULL,
	param_val varchar(1000) NULL,
	param_desc varchar(1000) NULL
)
WITH (
	appendonly=false
)
DISTRIBUTED BY (workflow_name);


-- source: greenplum/scripts/stg/tables/fos_sberjile1.sql
-- object: s_grnplm_vd_rozn_ss_stg.fos_sberjile1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.fos_sberjile1 (
	report_date date NULL,
	lvl_03_code int4 NULL,
	lvl_03_org_name text NULL,
	lvl_04_code int4 NULL,
	lvl_04_org_name text NULL,
	team_id int4 NULL,
	team_name text NULL,
	tribe_id int4 NULL,
	tribe_large text NULL,
	cluster_id int4 NULL,
	cluster_large text NULL,
	rn int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (team_id);


-- source: greenplum/scripts/stg/tables/fos_sberjile2.sql
-- object: s_grnplm_vd_rozn_ss_stg.fos_sberjile2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.fos_sberjile2 (
	report_date date NULL,
	lvl_03_code int4 NULL,
	lvl_03_org_name text NULL,
	lvl_04_code int4 NULL,
	lvl_04_org_name text NULL,
	team_id int4 NULL,
	team_name text NULL,
	tribe_id int4 NULL,
	tribe_large text NULL,
	cluster_id int4 NULL,
	cluster_large text NULL,
	rn int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (team_id);


-- source: greenplum/scripts/core/tables/ft_cash_flow_acc_balances.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_acc_balances (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_acc_balances (
	report_dt date NULL,
	epk_id int8 NULL,
	balance_ca_cur numeric(18, 2) NULL,
	balance_dc_cur numeric(18, 2) NULL,
	balance_ma_cur numeric(18, 2) NULL,
	balance_sa_cur numeric(18, 2) NULL,
	balance_td_cur numeric(18, 2) NULL,
	balance_escr_cur numeric(18, 2) NULL,
	balance_ca_prev numeric(18, 2) NULL,
	balance_dc_prev numeric(18, 2) NULL,
	balance_ma_prev numeric(18, 2) NULL,
	balance_sa_prev numeric(18, 2) NULL,
	balance_td_prev numeric(18, 2) NULL,
	balance_escr_prev numeric(18, 2) NULL,
	balance_ca_inflow_amt numeric(18, 2) NULL,
	balance_dc_inflow_amt numeric(18, 2) NULL,
	balance_ma_inflow_amt numeric(18, 2) NULL,
	balance_sa_inflow_amt numeric(18, 2) NULL,
	balance_td_inflow_amt numeric(18, 2) NULL,
	balance_escr_inflow_amt numeric(18, 2) NULL,
	balance_ca_outflow_amt numeric(18, 2) NULL,
	balance_dc_outflow_amt numeric(18, 2) NULL,
	balance_ma_outflow_amt numeric(18, 2) NULL,
	balance_sa_outflow_amt numeric(18, 2) NULL,
	balance_td_outflow_amt numeric(18, 2) NULL,
	balance_escr_outflow_amt numeric(18, 2) NULL,
	balance_total numeric(18, 2) NULL,
	balance_total_inflow_amt numeric(18, 2) NULL,
	balance_total_outflow_amt numeric(18, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_all_agg.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_all_agg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_all_agg (
	report_dt date NULL,
	epk_id int8 NULL,
	in_cash_amt numeric(18, 2) NULL,
	in_dep_cash_amt numeric(38, 16) NULL,
	in_payroll_amt numeric(18, 2) NULL,
	in_social_amt numeric(18, 2) NULL,
	in_p2p_amt numeric(18, 2) NULL,
	in_legal_entity_amt numeric(18, 2) NULL,
	in_noncard_inflow_amt numeric(38, 16) NULL,
	in_total_amt numeric(38, 16) NULL,
	in_main_source text NULL,
	in_main_source_amt numeric(18, 2) NULL,
	balance_dc_prev numeric(18, 2) NULL,
	balance_dc_inflow_amt numeric(18, 2) NULL,
	balance_dc_outflow_amt numeric(18, 2) NULL,
	balance_dc_netchange_amt numeric(18, 2) NULL,
	balance_dc_cur numeric(18, 2) NULL,
	balance_ca_prev numeric(18, 2) NULL,
	balance_ca_inflow_amt numeric(18, 2) NULL,
	balance_ca_outflow_amt numeric(18, 2) NULL,
	balance_ca_netchange_amt numeric(18, 2) NULL,
	balance_ca_cur numeric(18, 2) NULL,
	balance_sa_prev numeric(18, 2) NULL,
	balance_sa_inflow_amt numeric(18, 2) NULL,
	balance_sa_outflow_amt numeric(18, 2) NULL,
	balance_sa_netchange_amt numeric(18, 2) NULL,
	balance_sa_cur numeric(18, 2) NULL,
	balance_td_prev numeric(18, 2) NULL,
	balance_td_inflow_amt numeric(18, 2) NULL,
	balance_td_outflow_amt numeric(18, 2) NULL,
	balance_td_netchange_amt numeric(18, 2) NULL,
	balance_td_cur numeric(18, 2) NULL,
	balance_escr_prev numeric(18, 2) NULL,
	balance_escr_inflow_amt numeric(18, 2) NULL,
	balance_escr_outflow_amt numeric(18, 2) NULL,
	balance_escr_netchange_amt numeric(18, 2) NULL,
	balance_escr_cur numeric(18, 2) NULL,
	balance_total numeric(18, 2) NULL,
	balance_total_inflow_amt numeric(18, 2) NULL,
	balance_total_outflow_amt numeric(18, 2) NULL,
	balance_total_netchange_amt numeric(18, 2) NULL,
	balance_ma_prev numeric(18, 2) NULL,
	balance_ma_inflow_amt numeric(18, 2) NULL,
	balance_ma_outflow_amt numeric(18, 2) NULL,
	balance_ma_netchange_amt numeric(18, 2) NULL,
	balance_ma_cur numeric(18, 2) NULL,
	balance_pif_prev numeric(18, 2) NULL,
	balance_pif_inflow_amt numeric(18, 2) NULL,
	balance_pif_outflow_amt numeric(18, 2) NULL,
	balance_pif_netchange_amt numeric(18, 2) NULL,
	balance_pif_cur numeric(18, 2) NULL,
	balance_ba_prev numeric(18, 2) NULL,
	balance_ba_inflow_amt numeric(18, 2) NULL,
	balance_ba_outflow_amt numeric(18, 2) NULL,
	balance_ba_netchange_amt numeric(18, 2) NULL,
	balance_ba_cur numeric(18, 2) NULL,
	balance_mc_prev numeric(18, 2) NULL,
	balance_mc_inflow_amt numeric(18, 2) NULL,
	balance_mc_outflow_amt numeric(18, 2) NULL,
	balance_mc_netchange_amt numeric(18, 2) NULL,
	balance_mc_cur numeric(18, 2) NULL,
	balance_total_savings_and_inv_cur numeric(18, 2) NULL,
	out_cards_cash_amt numeric(18, 2) NULL,
	out_cards_pos_amt numeric(18, 2) NULL,
	out_cards_p2p_to_sber_amt numeric(18, 2) NULL,
	out_cards_p2p_to_other_banks_amt numeric(18, 2) NULL,
	out_cards_m2m_amt numeric(18, 2) NULL,
	out_cards_loan_amt numeric(18, 2) NULL,
	out_cards_invest_amt numeric(18, 2) NULL,
	out_cards_lc_amt numeric(18, 2) NULL,
	out_cards_orgs_amt numeric(18, 2) NULL,
	out_cards_other_amt numeric(18, 2) NULL,
	out_deps_cash_amt numeric(18, 2) NULL,
	out_deps_p2p_to_sber_amt numeric(18, 2) NULL,
	out_deps_p2p_to_other_banks_amt numeric(18, 2) NULL,
	out_deps_loan_amt numeric(18, 2) NULL,
	out_deps_invest_amt numeric(18, 2) NULL,
	out_deps_lc_amt numeric(18, 2) NULL,
	out_deps_orgs_amt numeric(18, 2) NULL,
	out_deps_other_amt numeric(18, 2) NULL,
	out_total_cash_amt numeric(18, 2) NULL,
	out_total_p2p_to_sber_amt numeric(18, 2) NULL,
	out_total_p2p_to_other_banks_amt numeric(18, 2) NULL,
	out_total_loan_amt numeric(18, 2) NULL,
	out_total_invest_amt numeric(18, 2) NULL,
	out_total_lc_amt numeric(18, 2) NULL,
	out_total_orgs_amt numeric(18, 2) NULL,
	out_total_other_amt numeric(18, 2) NULL,
	out_total_spends numeric(18, 2) NULL,
	out_total_transfers numeric(18, 2) NULL,
	out_total numeric(18, 2) NULL,
	cc_limit_total numeric(18, 2) NULL,
	cc_limit_available numeric(18, 2) NULL,
	cc_debt_prev numeric(18, 2) NULL,
	cc_inflow_amt numeric(18, 2) NULL,
	cc_outflow_amt numeric(18, 2) NULL,
	cc_intrest_payments_amt numeric(18, 2) NULL,
	cc_flow_net_change_amt numeric(18, 2) NULL,
	cc_debt_cur numeric(18, 2) NULL,
	cc_debt_net_change numeric(18, 2) NULL,
	cc_balance_own_amt numeric(18, 2) NULL,
	cc_overdue_amt numeric(23, 5) NULL,
	pl_debt_prev numeric(18, 2) NULL,
	pl_inflow_amt numeric(18, 2) NULL,
	pl_outflow_amt numeric(18, 2) NULL,
	pl_flow_net_change numeric(18, 2) NULL,
	pl_debt_cur numeric(18, 2) NULL,
	pl_debt_net_change numeric(18, 2) NULL,
	mg_debt_prev numeric(18, 2) NULL,
	mg_inflow_amt numeric(18, 2) NULL,
	mg_outflow_amt numeric(18, 2) NULL,
	mg_flow_net_change numeric(18, 2) NULL,
	mg_debt_cur numeric(18, 2) NULL,
	mg_debt_net_change numeric(18, 2) NULL,
	debt_total_cur numeric(18, 2) NULL,
	otf_total_spend_amt numeric(18, 2) NULL,
	otf_total_move_amt numeric(18, 2) NULL,
	balance_td_net_change_amt numeric(18, 2) NULL,
	balance_td_net_change_percent numeric(18, 2) NULL,
	total_money_withdrawal numeric(18, 2) NULL,
	churn_dep_segment_id int4 NULL,
	churn_dep_amt numeric(18, 2) NULL,
	in_sbp_m2m_amt numeric(38, 2) NULL,
	out_sbp_m2m_amt numeric(38, 2) NULL,
	out_sbp_m2m_pull_amt numeric(38, 2) NULL,
	out_pprb_transfer_other_banks_amt numeric(38, 2) NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', orientation='column', compresstype=zstd, compresslevel='6') 
                    COLUMN report_dt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN epk_id ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_cash_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_dep_cash_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_payroll_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_social_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_p2p_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_legal_entity_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_noncard_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_total_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_main_source ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_main_source_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_dc_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_dc_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_dc_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_dc_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_dc_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ca_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ca_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ca_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ca_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ca_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_sa_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_sa_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_sa_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_sa_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_sa_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_td_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_td_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_td_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_td_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_td_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_escr_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_escr_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_escr_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_escr_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_escr_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_total ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_total_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_total_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_total_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ma_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ma_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ma_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ma_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ma_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_pif_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_pif_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_pif_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_pif_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_pif_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ba_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ba_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ba_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ba_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_ba_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_mc_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_mc_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_mc_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_mc_netchange_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_mc_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_total_savings_and_inv_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_cash_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_pos_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_p2p_to_sber_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_p2p_to_other_banks_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_m2m_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_loan_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_invest_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_lc_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_orgs_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_cards_other_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_deps_cash_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_deps_p2p_to_sber_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_deps_p2p_to_other_banks_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_deps_loan_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_deps_invest_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_deps_lc_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_deps_orgs_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_deps_other_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_cash_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_p2p_to_sber_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_p2p_to_other_banks_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_loan_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_invest_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_lc_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_orgs_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_other_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_spends ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total_transfers ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_total ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_limit_total ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_limit_available ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_debt_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_intrest_payments_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_flow_net_change_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_debt_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_debt_net_change ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_balance_own_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN cc_overdue_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN pl_debt_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN pl_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN pl_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN pl_flow_net_change ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN pl_debt_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN pl_debt_net_change ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN mg_debt_prev ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN mg_inflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN mg_outflow_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN mg_flow_net_change ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN mg_debt_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN mg_debt_net_change ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN debt_total_cur ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN otf_total_spend_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN otf_total_move_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_td_net_change_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN balance_td_net_change_percent ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN total_money_withdrawal ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN churn_dep_segment_id ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN churn_dep_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN in_sbp_m2m_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_sbp_m2m_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_sbp_m2m_pull_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768) 
                    COLUMN out_pprb_transfer_other_banks_amt ENCODING (compresstype=zstd, compresslevel=6, blocksize=32768)
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_card_churn.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_card_churn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_card_churn (
	report_dt date NULL,
	epk_id int8 NULL,
	crd_otf_total_rub_amt numeric(18, 2) NULL,
	otf_cards_pos_amt numeric(18, 2) NULL,
	otf_cards_m2m_amt numeric(18, 2) NULL,
	otf_cards_p2p_to_sber_amt numeric(18, 2) NULL,
	otf_cards_p2p_to_other_banks_amt numeric(18, 2) NULL,
	otf_cards_cash_amt numeric(18, 2) NULL,
	otf_cards_loan_amt numeric(18, 2) NULL,
	otf_cards_invest_amt numeric(18, 2) NULL,
	otf_cards_lc_amt numeric(18, 2) NULL,
	otf_cards_orgs_amt numeric(18, 2) NULL,
	otf_cards_other_amt numeric(18, 2) NULL,
	m2m numeric(18, 2) NULL,
	fee numeric(18, 2) NULL,
	dep_otf_acct_clsr_rub_amt numeric(18, 2) NULL,
	crd_dc_p2p_otf_sbp_amt numeric(18, 2) NULL,
	crd_otf_trnf_pers_rub_amt numeric(18, 2) NULL,
	srv_cc_m2m_otf_on_amt2 numeric(18, 2) NULL,
	srv_dc_m2m_otf_on_amt2 numeric(18, 2) NULL,
	crd_otf_trnf_pers_rub_amt2 numeric(18, 2) NULL,
	srv_dc_p2p_otf_on_amt2 numeric(18, 2) NULL,
	srv_cc_p2p_otf_on_amt2 numeric(18, 2) NULL,
	crd_cc_p2p_other_bank_amt2 numeric(18, 2) NULL,
	crd_dc_p2p_other_bank_amt numeric(18, 2) NULL,
	m2m2 numeric(18, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_cc_fin_acct.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_cc_fin_acct (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_cc_fin_acct (
	report_dt date NULL,
	epk_id int8 NULL,
	cc_intrest_payments_amt numeric(24, 5) NULL,
	cc_overdue_amt numeric(23, 5) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_cred.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_cred (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_cred (
	report_dt date NULL,
	epk_id int8 NULL,
	pl_available_limit numeric(18, 2) NULL,
	pl_tot_os numeric(18, 2) NULL,
	pl_inf_total numeric(18, 2) NULL,
	pl_otf_total numeric(18, 2) NULL,
	crd_cc_available_limit numeric(18, 2) NULL,
	crd_cc_tot_os numeric(18, 2) NULL,
	crd_inf_cc_total numeric(18, 2) NULL,
	crd_otf_cc_total_rub_amt numeric(18, 2) NULL,
	crd_cc_net_change numeric(18, 2) NULL,
	pl_debt_prev numeric(18, 2) NULL,
	pl_debt_cur numeric(18, 2) NULL,
	pl_debt_net_change numeric(18, 2) NULL,
	pl_inflow_amt numeric(18, 2) NULL,
	pl_outflow_amt numeric(18, 2) NULL,
	pl_flow_net_change numeric(18, 2) NULL,
	mg_debt_prev numeric(18, 2) NULL,
	mg_debt_cur numeric(18, 2) NULL,
	mg_debt_net_change numeric(18, 2) NULL,
	mg_inflow_amt numeric(18, 2) NULL,
	mg_outflow_amt numeric(18, 2) NULL,
	mg_flow_net_change numeric(18, 2) NULL,
	cc_limit_total numeric(18, 2) NULL,
	cc_limit_available numeric(18, 2) NULL,
	cc_inflow_amt numeric(18, 2) NULL,
	cc_outflow_amt numeric(18, 2) NULL,
	cc_debt_prev numeric(18, 2) NULL,
	cc_debt_cur numeric(18, 2) NULL,
	cc_balance_own_amt numeric(18, 2) NULL,
	cc_debt_net_change numeric(18, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_dep_churn.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_dep_churn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_dep_churn (
	report_dt date NULL,
	epk_id int8 NULL,
	txn_rub_amt numeric(18, 2) NULL,
	out_deps_p2p_to_sber_amt numeric(18, 2) NULL,
	out_deps_p2p_to_other_banks_amt numeric(18, 2) NULL,
	out_deps_cash_amt numeric(18, 2) NULL,
	out_deps_loan_amt numeric(18, 2) NULL,
	out_deps_invest_amt numeric(18, 2) NULL,
	out_deps_orgs_amt numeric(18, 2) NULL,
	out_deps_lc_amt numeric(18, 2) NULL,
	out_deps_other_amt numeric(18, 2) NULL,
	m2m numeric(18, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_dep_churn_inf.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_dep_churn_inf (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_dep_churn_inf (
	report_dt date NULL,
	epk_id int8 NULL,
	dep_direct_inflow numeric(38, 16) NULL,
	dep_intr_inflow numeric(38, 16) NULL,
	dep_capital_inflow numeric(38, 16) NULL,
	dep_other_inflow numeric(38, 16) NULL,
	txn_rub_amt numeric(38, 16) NULL,
	inf_deps_p2p_to_sber_amt numeric(38, 16) NULL,
	inf_deps_p2p_to_other_banks_amt numeric(38, 16) NULL,
	inf_deps_cash_amt numeric(38, 16) NULL,
	otf_deps_loan_amt numeric(38, 16) NULL,
	inf_deps_invest_amt numeric(38, 16) NULL,
	inf_deps_lc_amt numeric(38, 16) NULL,
	inf_deps_orgs_amt numeric(38, 16) NULL,
	inf_deps_other_amt numeric(38, 16) NULL,
	m2m numeric(38, 16) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_detail_transfers.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_detail_transfers (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_detail_transfers (
	report_dt date NULL,
	epk_id int8 NULL,
	operation_type text NULL,
	direction text NULL,
	bank text NULL,
	summa_rub numeric(38, 16) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_inflow_amt.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_inflow_amt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_inflow_amt (
	report_dt date NULL,
	epk_id int8 NULL,
	in_cash_amt numeric(18, 2) NULL,
	in_p2p_amt numeric(18, 2) NULL,
	in_legal_entity_amt numeric(18, 2) NULL,
	in_payroll_amt numeric(18, 2) NULL,
	in_social_amt numeric(18, 2) NULL,
	in_total_amt numeric(18, 2) NULL,
	in_main_source text NULL,
	in_main_source_amt numeric(18, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_invest_churn.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_invest_churn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_invest_churn (
	report_dt date NULL,
	epk_id int8 NULL,
	balance_mc_cur numeric(18, 2) NULL,
	balance_mc_prev numeric(18, 2) NULL,
	balance_mc_inflow_amt numeric(18, 2) NULL,
	balance_mc_outflow_amt numeric(18, 2) NULL,
	balance_pif_cur numeric(18, 2) NULL,
	balance_pif_prev numeric(18, 2) NULL,
	balance_pif_inflow_amt numeric(18, 2) NULL,
	balance_pif_outflow_amt numeric(18, 2) NULL,
	balance_ba_cur numeric(18, 2) NULL,
	balance_ba_prev numeric(18, 2) NULL,
	balance_ba_inflow_amt numeric(18, 2) NULL,
	balance_ba_outflow_amt numeric(18, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_cash_flow_sbp_pprb_transfers.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_cash_flow_sbp_pprb_transfers (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_cash_flow_sbp_pprb_transfers (
	report_dt date NULL,
	epk_id int8 NULL,
	in_sbp_m2m_amt numeric(38, 2) NULL,
	out_sbp_m2m_amt numeric(38, 2) NULL,
	out_sbp_m2m_pull_amt numeric(38, 2) NULL,
	out_pprb_transfer_other_banks_amt numeric(38, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-31'::date) END ('2030-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='6')
          );


-- source: greenplum/scripts/core/tables/ft_client_inp_txn.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_client_inp_txn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_client_inp_txn (
	txn_dt date NULL,
	epk_id int8 NOT NULL,
	v_dsum5 numeric NULL,
	txn_cod_id numeric(20) NULL,
	last_upd_dt date NULL DEFAULT 'now'::text::date
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=9
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(txn_dt) 
          (
          START ('2023-01-01'::date) END ('2030-01-01'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='9'), 
          DEFAULT PARTITION other  WITH (appendonly='true', compresstype=zstd, compresslevel='18')
          );


-- source: greenplum/scripts/core/tables/ft_client_orphan_first_report_dt.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_client_orphan_first_report_dt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_client_orphan_first_report_dt (
	epk_id int8 NULL,
	first_report_dt date NULL
)
DISTRIBUTED BY (epk_id);
COMMENT ON TABLE s_grnplm_vd_rozn_ss_core.ft_client_orphan_first_report_dt IS 'Маркеры. SCH. Инициализирующая витрина. Содержит первые даты появления флага у клиента';


-- source: greenplum/scripts/core/tables/ft_client_orphan_lst_pmt_dt.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_client_orphan_lst_pmt_dt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_client_orphan_lst_pmt_dt (
	dep_agrmnt_dk varchar(100) NULL,
	epk_id int8 NULL,
	first_payment_dt date NULL,
	first_deposit_dt date NULL,
	last_payment_dt date NULL,
	last_deposit_dt date NULL,
	init_merge_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (dep_agrmnt_dk);


-- source: greenplum/scripts/core/tables/ft_client_rgs_holding.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_client_rgs_holding (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_client_rgs_holding (
	epk_id int8 NULL,
	inn varchar(12) NULL,
	dep_agrmnt_dk text NULL,
	txn_dt date NOT NULL,
	holding_nm text NULL,
	se_flag bool NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(txn_dt) 
          (
          START ('2020-01-01'::date) END ('2026-01-01'::date) EVERY ('1 mon'::interval month) WITH (appendonly='true', compresstype=zstd, compresslevel='3')
          );


-- source: greenplum/scripts/core/tables/ft_error_table.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_error_table (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_error_table (
	id_auto int8 NOT NULL DEFAULT nextval('s_grnplm_vd_rozn_ss_core.sq_error_table'::regclass),
	checked_table text NULL,
	check_end_dtm timestamp(0) NULL DEFAULT 'now'::text::timestamp(0) with time zone,
	checked_field text NULL,
	check_type text NULL,
	cmnt text NULL
)
WITH (
	appendonly=false
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/core/tables/ft_mdl_parent_knlg.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_mdl_parent_knlg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_mdl_parent_knlg (
	epk_id int8 NULL,
	txn_dwh_id text NOT NULL,
	report_dt date NOT NULL,
	features_arr _int2 NULL,
	scores_arr _int2 NULL
)
DISTRIBUTED BY (txn_dwh_id);


-- source: greenplum/scripts/core/tables/ft_navi_agg_params_d.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_d (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_d (
	report_dt date NULL,
	"period" text NULL,
	param_name text NULL,
	sub_param text NULL,
	param text NULL,
	kid_flg int4 NULL,
	fvalue int8 NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/core/tables/ft_navi_agg_params_m.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_m (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_m (
	report_dt date NULL,
	"period" text NULL,
	param_name text NULL,
	sub_param varchar(500) NULL,
	param text NULL,
	kid_flg int4 NULL,
	fvalue int8 NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/core/tables/ft_navi_agg_params_w.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_w (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_w (
	report_dt date NULL,
	"period" text NULL,
	param_name text NULL,
	sub_param varchar(500) NULL,
	param text NULL,
	kid_flg int4 NULL,
	fvalue int8 NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/core/tables/ft_parent_child_sber_card_static.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_parent_child_sber_card_static (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_parent_child_sber_card_static (
	row_actual_from_dt date NOT NULL,
	row_actual_to_dt date NOT NULL,
	row_actual_flg bool NULL,
	parent_epk_id int8 NOT NULL,
	birth_dt date NOT NULL,
	twin_num int2 NOT NULL,
	child_epk_id int8 NULL,
	weight_prc numeric(20, 10) NOT NULL,
	source_cd varchar(64) NOT NULL,
	epk_client_status text NULL
)
DISTRIBUTED BY (parent_epk_id, child_epk_id)
PARTITION BY LIST(row_actual_flg) 
          (
          PARTITION actual VALUES(true) WITH (appendonly='false'), 
          PARTITION history VALUES(false) WITH (appendonly='false')
          );


-- source: greenplum/scripts/core/tables/ft_parent_features.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_parent_features (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_parent_features (
    epk_id int8 NOT NULL,
    report_dt date NOT NULL,
    gender_cd varchar(64) NULL,
    month_age_num int4 NULL,
    birth_month_bitmask_val bit(264) NULL,
    child_num int2 NULL,
    aliment_receiver_flg bool NULL,
    maternity_type_amt numeric(20, 4) NULL,
    years3_dict_num int4 NULL,
    birth_dict_num int4 NULL,
    pregnancy_dict_num int4 NULL,
    benefits_type_num int4 NULL,
    child_many_type_num int4 NULL,
    months18_model_num int4 NULL,
    years3_model_num int4 NULL,
    aliment_model_num int4 NULL,
    benefits_model_num int4 NULL,
    disabled_model_num int4 NULL,
    maternity_model_num int4 NULL,
    orphans_model_num int4 NULL,
    pregnancy_model_num int4 NULL,
    pl_school_ap_amt numeric(20, 4) NULL,
    school_ap_amt numeric(20, 4) NULL,
    child_brand_txn_amt numeric(20, 4) NULL,
    pl_school_ap_num int4 NULL,
    school_ap_num int4 NULL,
    child_brand_txn_num int4 NULL,
    birth_predict_dt date NULL,
    weight_prc numeric(20, 10) NOT NULL,
    static_info_arr s_grnplm_vd_rozn_ss_core."_tp_parent_static" NULL,
    source_cd text NULL
)
DISTRIBUTED BY (epk_id)
PARTITION BY LIST(report_dt) 
          (
          PARTITION mnth_2021_01 VALUES('2021-01-31') WITH (appendonly='false'), 
          PARTITION mnth_2021_09 VALUES('2021-09-30') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2021_10 VALUES('2021-10-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2021_11 VALUES('2021-11-30') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2021_12 VALUES('2021-12-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_01 VALUES('2022-01-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_02 VALUES('2022-02-28') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_03 VALUES('2022-03-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_04 VALUES('2022-04-30') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_05 VALUES('2022-05-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_06 VALUES('2022-06-30') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_07 VALUES('2022-07-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_08 VALUES('2022-08-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_09 VALUES('2022-09-30') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_10 VALUES('2022-10-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_11 VALUES('2022-11-30') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2022_12 VALUES('2022-12-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_01 VALUES('2023-01-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_02 VALUES('2023-02-28') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_03 VALUES('2023-03-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_04 VALUES('2023-04-30') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_05 VALUES('2023-05-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_06 VALUES('2023-06-30') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_07 VALUES('2023-07-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_08 VALUES('2023-08-31') WITH (appendonly='true', compresstype=zstd), 
          PARTITION mnth_2023_09 VALUES('2023-09-30') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2023_10 VALUES('2023-10-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2023_11 VALUES('2023-11-30') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2023_12 VALUES('2023-12-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_01 VALUES('2024-01-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_02 VALUES('2024-02-29') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_03 VALUES('2024-03-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_04 VALUES('2024-04-30') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_05 VALUES('2024-05-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_06 VALUES('2024-06-30') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_07 VALUES('2024-07-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_08 VALUES('2024-08-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_09 VALUES('2024-09-30') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_10 VALUES('2024-10-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_11 VALUES('2024-11-30') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2024_12 VALUES('2024-12-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2025_01 VALUES('2025-01-31') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2025_02 VALUES('2025-02-28') WITH (appendonly='true', compresstype=zstd, compresslevel='6'), 
          PARTITION mnth_2025_03 VALUES('2025-03-31') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mnth_2025_04 VALUES('2025-04-30') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mnth_2025_05 VALUES('2025-05-31') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mnth_2025_06 VALUES('2025-06-30') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mnth_2025_07 VALUES('2025-07-31') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mnth_2025_08 VALUES('2025-08-31') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mnth_2025_09 VALUES('2025-09-30') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mnth_2025_10 VALUES('2025-10-31') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mnth_2025_11 VALUES('2025-11-30') WITH (appendonly='true', compresstype=zstd, compresslevel='3')
          );


-- source: greenplum/scripts/core/tables/ft_parent_info_features.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_parent_info_features (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_parent_info_features (
	epk_id int8 NOT NULL,
	report_dt date NOT NULL,
	source_cd varchar(64) NOT NULL,
	aliment_receiver_flg bool NULL,
	years3_dict_num int2 NULL,
	birth_dict_num int2 NULL,
	pregnancy_dict_num int2 NULL,
	benefits_type_num int2 NULL,
	many_child_type_num int2 NULL,
	months18_model_num int2 NULL,
	years3_model_num int2 NULL,
	aliment_model_num int2 NULL,
	benefits_model_num int2 NULL,
	disabled_model_num int2 NULL,
	maternity_model_num int2 NULL,
	orphans_model_num int2 NULL,
	pregnancy_model_num int2 NULL,
	maternity_type_amt numeric(18, 2) NULL,
	pl_school_ap_amt numeric(18, 2) NULL,
	school_ap_amt numeric(18, 2) NULL,
	child_brand_txn_amt numeric(18, 2) NULL,
	pl_school_ap_num int2 NULL,
	school_ap_num int2 NULL,
	child_brand_txn_num int4 NULL
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_parent_info_static.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_parent_info_static (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_parent_info_static (
	epk_id int8 NOT NULL,
	source_cd varchar(64) NOT NULL,
	info_type_cd varchar(64) NOT NULL,
	info_dt date NOT NULL,
	actual_to_dt date NULL,
	payment_amt numeric(20, 4) NULL
)
DISTRIBUTED BY (epk_id)
PARTITION BY LIST(info_type_cd) 
          (
          PARTITION covid_0_3 VALUES('COVID_0_3') WITH (appendonly='false'), 
          PARTITION covid_0_8 VALUES('COVID_0_8') WITH (appendonly='false'), 
          PARTITION covid_3_16 VALUES('COVID_3_16') WITH (appendonly='false'), 
          PARTITION covid_6_18 VALUES('COVID_6_18') WITH (appendonly='false')
          );


-- source: greenplum/scripts/core/tables/ft_parent_knlg_agg.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_parent_knlg_agg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_parent_knlg_agg (
	epk_id int8 NULL,
	report_dt date NULL,
	benefits_num int4 NULL,
	years_3_num int4 NULL,
	orphans_num int4 NULL,
	disabled_num int4 NULL,
	maternity_num int4 NULL,
	months_18_num int4 NULL,
	pregnancy_num int4 NULL,
	alimony_num int4 NULL
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_payroll_jup.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_payroll_jup (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_payroll_jup (
	epk_id text NULL,
	targetday date NULL,
	id_mega numeric(9) NULL,
	osb_num numeric(9) NULL,
	vsp_num_dpc numeric(5) NULL,
	partyinn text NULL,
	account_num_dpc text NULL,
	r_id numeric(38) NULL,
	amount numeric(38, 16) NULL,
	enrollment_type int4 NULL,
	typecode numeric(3) NULL,
	purpose text NULL,
	contract_num text NULL,
	contract_date date NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=2
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(targetday) 
          (
          START ('2016-01-01'::date) END ('2025-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', orientation='column', compresstype=zstd, compresslevel='2') 
                    COLUMN epk_id ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN targetday ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN id_mega ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN osb_num ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN vsp_num_dpc ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN partyinn ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN account_num_dpc ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN r_id ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN amount ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN enrollment_type ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN typecode ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN purpose ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN contract_num ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN contract_date ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768)
          );


-- source: greenplum/scripts/core/tables/ft_payroll_pfr_mpp.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_payroll_pfr_mpp (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_payroll_pfr_mpp (
	txn_cod_id numeric(38) NULL,
	targetday date NULL,
	epk_id int8 NULL,
	amount numeric(38, 16) NULL,
	type_pf numeric(38, 16) NULL,
	inn_organization text NULL,
	contract_num text NULL,
	contract_date date NULL,
	account text NULL,
	tb numeric(9) NULL,
	osb_num numeric(9) NULL,
	vsp numeric(9) NULL,
	tb_open numeric(9) NULL,
	osb_open numeric(9) NULL,
	vsp_open numeric(9) NULL,
	dep_product_cat_cd text NULL,
	agrmnt_dep_prod_true_group_name text NULL,
	card_number text NULL,
	type_pens text NULL,
	type_code numeric(38, 16)
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=9
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_pens_pre_result_agg.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_pens_pre_result_agg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_pens_pre_result_agg (
	report_dt date NULL,
	epk_id int8 NULL,
	age_group varchar NULL,
	sex text NULL,
	seg_age text NULL,
	segment_money text NULL,
	pens_pred_pens bool NULL,
	flg_n2b bool NULL,
	flg_act int4 NULL,
	flg_zp int4 NULL,
	death_flg int4 NULL,
	flg_age_pens bool NULL,
	flg_social_pens bool NULL,
	flg_disable_pens bool NULL,
	flg_nakop_pens bool null,
	first_date date NULL,
	last_date date NULL,
	cnt_total int8 NULL,
	amount_age numeric NULL,
	amount_social numeric NULL,
	amount_disable numeric NULL,
	amount_nakop numeric null,
	segm_general text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=9
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_pregn_epk.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_pregn_epk (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_pregn_epk (
	report_dt date NULL,
	epk_id int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_sbercard_regular.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_sbercard_regular (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_sbercard_regular (
	report_dt date NULL,
	parent_epk_id int8 NULL,
	child_epk_id int8 NULL,
	child_birth date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/ft_sbol_oper_union_hist.sql
-- object: s_grnplm_vd_rozn_ss_stg.ft_sbol_oper_union_hist (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ft_sbol_oper_union_hist (
	epk_id int8 NULL,
	date_create text NULL,
	login_type text NULL,
	doc_type text NULL,
	oper_state_code text NULL,
	day_part text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_sbol_oper_union_hist_part.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_sbol_oper_union_hist_part (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_sbol_oper_union_hist_part (
	epk_id int8 NULL,
	appl_mnth date NULL,
	appl_mnth_3m date NULL,
	channel text NULL,
	type_appl text NULL,
	priority int4 NULL,
	appl_status text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/_old_ft_special_needs.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_special_needs (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_special_needs (
	epk_id int8 NULL,
	fm_objectid text NULL,
	fm_name text NULL,
	startdate timestamp NULL,
	enddate timestamp NULL,
	updatedatetime timestamp NULL,
	skipdatetime timestamp NULL,
	cdci_objectid text NULL,
	cdci_name text NULL,
	active_flag bool NULL,
	insdate timestamp NULL,
	deathdate timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_special_needs_epk.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_special_needs_epk (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_special_needs_epk (
	epk_id int8 NULL,
	fm_objectid text NULL,
	fm_name text NULL,
	startdate timestamp NULL,
	enddate timestamp NULL,
	updatedatetime timestamp NULL,
	skipdatetime timestamp NULL,
	cdci_objectid text NULL,
	cdci_name text NULL,
	active_flag bool NULL,
	insdate timestamp NULL,
	deathdate timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/ft_special_needs_epk.sql
-- object: s_grnplm_vd_rozn_ss_stg.ft_special_needs_epk (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ft_special_needs_epk (
	id bigserial NOT NULL,
	epk_id int8 NULL,
	fm_objectid text NULL,
	fm_name text NULL,
	startdate timestamp NULL,
	enddate timestamp NULL,
	updatedatetime timestamp NULL,
	fl_enddate timestamp NULL,
	deathdate timestamp NULL,
	cdci_objectid text NULL,
	cdci_name text NULL,
	insdate timestamp NULL DEFAULT timezone(current_setting('timezone'::text), now())
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_strategic_segment.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_strategic_segment (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_strategic_segment (
	report_dt date NOT NULL, -- Дата расчёта
	epk_id int8 NULL, -- Идентификатор клиента ЕПК
	segm_id int8 NULL, -- Код сегмента
	subsegment_id int8 NULL -- Код подсегмента
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2020-01-01'::date) END ('2024-01-01'::date) EVERY ('1 mon'::interval month) WITH (appendonly='false'), 
          START ('2024-01-01'::date) END ('2024-02-01'::date) WITH (appendonly='false'), 
          START ('2024-02-01'::date) END ('2024-03-01'::date) WITH (appendonly='false'), 
          START ('2024-03-01'::date) END ('2024-04-01'::date) WITH (appendonly='false'), 
          START ('2024-04-01'::date) END ('2024-05-01'::date) WITH (appendonly='false'), 
          START ('2024-05-01'::date) END ('2024-06-01'::date) WITH (appendonly='false'), 
          START ('2024-06-01'::date) END ('2024-07-01'::date) WITH (appendonly='false'), 
          START ('2024-07-01'::date) END ('2024-08-01'::date) WITH (appendonly='false'), 
          START ('2024-08-01'::date) END ('2024-09-01'::date) WITH (appendonly='false'), 
          START ('2024-09-01'::date) END ('2024-10-01'::date) WITH (appendonly='false'), 
          START ('2024-10-01'::date) END ('2024-11-01'::date) WITH (appendonly='false'), 
          START ('2024-11-01'::date) END ('2024-12-01'::date) WITH (appendonly='false'), 
          START ('2024-12-01'::date) END ('2025-01-01'::date) WITH (appendonly='false'), 
          START ('2025-01-01'::date) END ('2025-02-01'::date) WITH (appendonly='false'), 
          START ('2025-02-01'::date) END ('2025-03-01'::date) WITH (appendonly='false'), 
          START ('2025-03-01'::date) END ('2025-04-01'::date) WITH (appendonly='false'), 
          START ('2025-04-01'::date) END ('2025-05-01'::date) WITH (appendonly='false'), 
          START ('2025-05-01'::date) END ('2025-06-01'::date) WITH (appendonly='false'), 
          START ('2025-06-01'::date) END ('2025-07-01'::date) WITH (appendonly='false'), 
          START ('2025-07-01'::date) END ('2025-08-01'::date) WITH (appendonly='false'), 
          START ('2025-08-01'::date) END ('2025-09-01'::date) WITH (appendonly='false'), 
          START ('2025-09-01'::date) END ('2025-10-01'::date) WITH (appendonly='false'), 
          START ('2025-10-01'::date) END ('2025-11-01'::date) WITH (appendonly='false'), 
          START ('2025-11-01'::date) END ('2025-12-01'::date) WITH (appendonly='false'), 
          START ('2025-12-01'::date) END ('2026-01-01'::date) WITH (appendonly='false'), 
          START ('2026-01-01'::date) END ('2026-02-01'::date) WITH (appendonly='false'), 
          START ('2026-02-01'::date) END ('2026-03-01'::date) WITH (appendonly='false'), 
          START ('2026-03-01'::date) END ('2026-04-01'::date) WITH (appendonly='false'), 
          START ('2026-04-01'::date) END ('2026-05-01'::date) WITH (appendonly='false'), 
          START ('2026-05-01'::date) END ('2026-06-01'::date) WITH (appendonly='false'), 
          START ('2026-06-01'::date) END ('2026-07-01'::date) WITH (appendonly='false'), 
          START ('2026-07-01'::date) END ('2026-08-01'::date) WITH (appendonly='false'), 
          START ('2026-08-01'::date) END ('2026-09-01'::date) WITH (appendonly='false'), 
          START ('2026-09-01'::date) END ('2026-10-01'::date) WITH (appendonly='false'), 
          START ('2026-10-01'::date) END ('2026-11-01'::date) WITH (appendonly='false'), 
          START ('2026-11-01'::date) END ('2026-12-01'::date) WITH (appendonly='false'), 
          START ('2026-12-01'::date) END ('2027-01-01'::date) WITH (appendonly='false'), 
          START ('2027-01-01'::date) END ('9999-12-31'::date) WITH (appendonly='false')
          );
COMMENT ON TABLE s_grnplm_vd_rozn_ss_core.ft_strategic_segment IS 'Витрина сквозных сегментов';

-- Column comments

COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ft_strategic_segment.report_dt IS 'Дата расчёта';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ft_strategic_segment.epk_id IS 'Идентификатор клиента ЕПК';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ft_strategic_segment.segm_id IS 'Код сегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ft_strategic_segment.subsegment_id IS 'Код подсегмента';


-- source: greenplum/scripts/stg/tables/_old_ft_tech_special_needs.sql
-- object: s_grnplm_vd_rozn_ss_stg.ft_tech_special_needs (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ft_tech_special_needs (
	id bigserial NOT NULL,
	epk_id int8 NULL,
	fm_objectid text NULL,
	fm_name text NULL,
	startdate timestamp NULL,
	enddate timestamp NULL,
	updatedatetime timestamp NULL,
	fl_enddate timestamp NULL,
	deathdate timestamp NULL,
	cdci_objectid text NULL,
	cdci_name text NULL,
	insdate timestamp NULL DEFAULT timezone(current_setting('timezone'::text), now())
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ft_txn_budget.sql
-- object: s_grnplm_vd_rozn_ss_core.ft_txn_budget (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ft_txn_budget (
	dep_agrmnt_dk text NULL,
	epk_id int8 NULL,
	txn_cod_type_rk int4 NULL,
	txn_rub_amt numeric(18, 2) NULL,
	txn_dt date NULL,
	pmnt_payer_tax_cd varchar(60) NULL,
	se_flag bool NULL,
	holding_nm text NULL,
	subholding_nm text NULL,
	src int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/introd_orders_releases1.sql
-- object: s_grnplm_vd_rozn_ss_stg.introd_orders_releases1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.introd_orders_releases1 (
	introduction_order_sid text NULL,
	release_sid text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (introduction_order_sid);


-- source: greenplum/scripts/stg/tables/introd_orders_releases2.sql
-- object: s_grnplm_vd_rozn_ss_stg.introd_orders_releases2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.introd_orders_releases2 (
	introduction_order_sid text NULL,
	release_sid text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (introduction_order_sid);


-- source: greenplum/scripts/stg/tables/jira_alpha_app_user1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_app_user1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_app_user1 (
	id int8 NULL,
	user_key text NULL,
	lower_user_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_conf_el_options1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_conf_el_options1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_conf_el_options1 (
	id int8 NULL,
	original_id int8 NULL,
	value text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_conf_el_values1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_conf_el_values1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_conf_el_values1 (
	id int8 NULL,
	issue_id int8 NULL,
	original_option_id int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_customfield_option1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_customfield_option1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_customfield_option1 (
	id int8 NULL,
	customfield int8 NULL,
	customvalue text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_customfield_value1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_customfield_value1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_customfield_value1 (
	id int8 NULL,
	issue int8 NULL,
	customfield int8 NULL,
	stringvalue text NULL,
	numbervalue text NULL,
	textvalue text NULL,
	datevalue text NULL,
	valuetype text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_issue1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_issue1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_issue1 (
	id int8 NULL,
	issuenum int8 NULL,
	project int8 NULL,
	reporter text NULL,
	assignee text NULL,
	issuetype int8 NULL,
	summary text NULL,
	description text NULL,
	issuestatus int8 NULL,
	created text NULL,
	updated text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_issue_status1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_issue_status1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_issue_status1 (
	id int8 NULL,
	pname text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_its_options1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_its_options1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_its_options1 (
	id int8 NULL,
	original_id int8 NULL,
	value text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_its_values1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_its_values1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_its_values1 (
	id int8 NULL,
	issue_id int8 NULL,
	original_option_id int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_project1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_project1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_project1 (
	id int8 NULL,
	pname text NULL,
	pkey text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_alpha_user1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_alpha_user1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_alpha_user1 (
	id int8 NULL,
	user_name text NULL,
	lower_user_name text NULL,
	lower_display_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_app_user2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_app_user2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_app_user2 (
	id int8 NULL,
	user_key text NULL,
	lower_user_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_conf_el_options2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_conf_el_options2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_conf_el_options2 (
	id int8 NULL,
	original_id int8 NULL,
	value text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_conf_el_values2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_conf_el_values2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_conf_el_values2 (
	id int8 NULL,
	issue_id int8 NULL,
	original_option_id int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_customfield_option2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_customfield_option2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_customfield_option2 (
	id int8 NULL,
	customfield int8 NULL,
	customvalue text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_customfield_value2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_customfield_value2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_customfield_value2 (
	id int8 NULL,
	issue int8 NULL,
	customfield int8 NULL,
	stringvalue text NULL,
	numbervalue text NULL,
	textvalue text NULL,
	datevalue text NULL,
	valuetype text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_fos1.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_fos1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_fos1 (
	team_code int4 NULL,
	project_name text NULL,
	end_dt date NULL,
	start_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (team_code);


-- source: greenplum/scripts/stg/tables/jira_fos2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_fos2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_fos2 (
	team_code int4 NULL,
	project_name text NULL,
	end_dt date NULL,
	start_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (team_code);


-- source: greenplum/scripts/stg/tables/jira_issue_status2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_issue_status2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_issue_status2 (
	id int8 NULL,
	pname text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_its_options2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_its_options2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_its_options2 (
	id int8 NULL,
	original_id int8 NULL,
	value text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jira_its_values2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_its_values2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_its_values2 (
	id int8 NULL,
	issue_id int8 NULL,
	original_option_id int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/core/tables/jira_sigma_alpha_releases.sql
-- object: s_grnplm_vd_rozn_ss_core.jira_sigma_alpha_releases (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.jira_sigma_alpha_releases (
	block text NULL,
	dit text NULL,
	tribe text NULL,
	team text NULL,
	product text NULL,
	project_name text NULL,
	release_num text NULL,
	release_url text NULL,
	release_topic text NULL,
	release_created date NULL,
	release_status text NULL,
	it_object_num text NULL,
	it_object_name text NULL,
	platform_sber text NULL,
	ci_num text NULL,
	ci_name text NULL,
	release_type text NULL,
	date_prom_install date NULL,
	description text NULL,
	reporter text NULL,
	assignee text NULL,
	rov_num text NULL,
	rov_url text NULL,
	rov_topic text NULL,
	rov_status text NULL,
	start_dt_integration timestamp NULL,
	end_dt_integration timestamp NULL,
	rov_dt_update date NULL,
	providing_unit_block text NULL,
	providing_unit_detail text NULL,
	unavailability_servers text NULL,
	fio_it_manager text NULL,
	internal_email_manager text NULL,
	external_email_manager text NULL,
	time_unavailability float8 NULL,
	start_dt_unavailability timestamp NULL,
	end_dt_unavailability timestamp NULL,
	flg_dt_unavailability_correction text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (block);


-- source: greenplum/scripts/stg/tables/jira_user2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jira_user2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jira_user2 (
	id int8 NULL,
	user_name text NULL,
	lower_user_name text NULL,
	lower_display_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jiraissue2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jiraissue2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jiraissue2 (
	id int8 NULL,
	issuenum int8 NULL,
	project int8 NULL,
	reporter text NULL,
	assignee text NULL,
	issuetype int8 NULL,
	summary text NULL,
	description text NULL,
	issuestatus int8 NULL,
	created text NULL,
	updated text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/jiraproject2.sql
-- object: s_grnplm_vd_rozn_ss_stg.jiraproject2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.jiraproject2 (
	id int8 NULL,
	pname text NULL,
	pkey text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/lnk_epk_cod_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.lnk_epk_cod_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.lnk_epk_cod_client (
	id_mega numeric(9) NULL,
	id_major numeric(9) NULL,
	id_minor numeric(9) NULL,
	untb numeric(9) NULL,
	source_rk int2 NULL,
	epkid int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (id_mega, id_minor, id_major);


-- source: greenplum/scripts/core/tables/lnk_tb_cod_source_system.sql
-- object: s_grnplm_vd_rozn_ss_core.lnk_tb_cod_source_system (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.lnk_tb_cod_source_system (
	tb_cd varchar(64) NULL,
	cod_source_system_id int2 NULL,
	row_actual_from_dt date NULL,
	row_actual_to_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/log_source_stat.sql
-- object: s_grnplm_vd_rozn_ss_stg.log_source_stat (table)
create table s_grnplm_vd_rozn_ss_stg.log_source_stat
(
  func_name       varchar,
  sub_name        varchar,
  is_ready_status boolean,
  start_dt        date,
  end_dt          date,
  node            varchar,
  created_at      timestamp default ('now'::text)::timestamp
) distributed by (created_at)
;


-- source: greenplum/scripts/core/tables/ma_rgs_holding_short.sql
-- object: s_grnplm_vd_rozn_ss_core.ma_rgs_holding_short (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ma_rgs_holding_short (
	inn varchar(12) NULL,
	tb_nm varchar(128) NULL,
	holding_nm varchar(256) NULL,
	subholding_nm varchar(512) NULL,
	start_dttm timestamp(6) NULL,
	end_dttm timestamp(6) NULL,
	load_dttm timestamp(6) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (inn);


-- source: greenplum/scripts/stg/tables/obesp1.sql
-- object: s_grnplm_vd_rozn_ss_stg.obesp1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.obesp1 (
	ci_id int8 NULL,
	obesp_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (ci_id);


-- source: greenplum/scripts/stg/tables/obesp2.sql
-- object: s_grnplm_vd_rozn_ss_stg.obesp2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.obesp2 (
	ci_id int8 NULL,
	obesp_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (ci_id);


-- source: greenplum/scripts/stg/tables/obesp_detail1.sql
-- object: s_grnplm_vd_rozn_ss_stg.obesp_detail1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.obesp_detail1 (
	ci_id int8 NULL,
	obesp_name text NULL,
	sb_service_man_name text NULL,
	sb_platform text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (ci_id);


-- source: greenplum/scripts/stg/tables/obesp_detail2.sql
-- object: s_grnplm_vd_rozn_ss_stg.obesp_detail2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.obesp_detail2 (
	ci_id int8 NULL,
	obesp_name text NULL,
	sb_service_man_name text NULL,
	sb_platform text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (ci_id);


-- source: greenplum/scripts/core/tables/pens_appl_all.sql
-- object: s_grnplm_vd_rozn_ss_core.pens_appl_all (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.pens_appl_all (
	epk_id varchar(25) NULL,
	appl_mnth_start date NULL,
	appl_mnth_end date NULL,
	channel text NULL,
	type_appl text NULL,
	priority int4 NULL,
	appl_status text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/pens_appl_all_uniq_for_enter.sql
-- object: s_grnplm_vd_rozn_ss_core.pens_appl_all_uniq_for_enter (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.pens_appl_all_uniq_for_enter (
	month_pens date NULL,
	epk_id varchar(25) NULL,
	appl_mnth_start date NULL,
	appl_mnth_end date NULL,
	channel text NULL,
	type_appl text NULL,
	priority int4 NULL,
	appl_status text NULL,
	rnk_ int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/pens_appl_mp_agent.sql
-- object: s_grnplm_vd_rozn_ss_stg.pens_appl_mp_agent (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.pens_appl_mp_agent (
	epk_id varchar(25) NULL,
	appl_mnth date NULL,
	appl_mnth_3m date NULL,
	channel text NULL,
	type_appl text NULL,
	priority int4 NULL,
	appl_status text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/pens_appl_sbolpro_dsa.sql
-- object: s_grnplm_vd_rozn_ss_stg.pens_appl_sbolpro_dsa (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.pens_appl_sbolpro_dsa (
	epk_id varchar(25) NULL,
	appl_mnth date NULL,
	appl_mnth_3m date NULL,
	channel text NULL,
	type_appl text NULL,
	priority int4 NULL,
	appl_status text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);

-- =============================================
-- Блок: CI06489728_BI
-- Коммит: 0b67c5ec
-- Всего файлов: 157
-- =============================================;



-- source: greenplum/scripts/core/tables/pens_gosb_distr.sql
-- object: s_grnplm_vd_rozn_ss_core.pens_gosb_distr (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.pens_gosb_distr (
	epk_id int8 NULL,
	report_dt date NULL,
	tb_gosb text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/pens_influx_churn.sql
-- object: s_grnplm_vd_rozn_ss_core.pens_influx_churn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.pens_influx_churn (
	report_dt date NULL,
	epk_id int8 NULL,
	num_mnth_nopay int4 NULL,
	lag_mnth_btw int4 NULL,
	age_group varchar NULL,
	sex text NULL,
	segm_general text NULL,
	flg_n2b bool NULL,
	pens_pred_pens bool NULL,
	flg_act int4 NULL,
	flg_zp int4 NULL,
	death_flg int4 NULL,
	flg_age_pens bool NULL,
	flg_social_pens bool NULL,
	flg_disable_pens bool NULL,
	flg_nakop_pens bool null,
	dep_product_cat_cd varchar(20) NULL,
	product_name text NULL,
	region_bank_name varchar NULL,
	gosb_name varchar NULL,
	mnth_btw_name varchar(15) NULL,
	first_date date NULL,
	last_date date NULL,
	product_rank int4 NULL,
	amount_age numeric NULL,
	amount_social numeric NULL,
	amount_disable numeric NULL,
	amount_nakop numeric null,
	pfr_code_changed bool NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/pens_pre_result_gosb.sql
-- object: s_grnplm_vd_rozn_ss_core.pens_pre_result_gosb (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.pens_pre_result_gosb (
	report_dt date NULL,
	epk_id int8 NULL,
	age_group varchar NULL,
	sex text NULL,
	seg_age text NULL,
	segment_money text NULL,
	segm_general text NULL,
	flg_n2b bool NULL,
	pens_pred_pens bool NULL,
	flg_act int4 NULL,
	flg_zp int4 NULL,
	death_flg int4 NULL,
	flg_age_pens bool NULL,
	flg_social_pens bool NULL,
	flg_disable_pens bool NULL,
	flg_nakop_pens bool null,
	one_pay int4 NULL,
	dep_product_cat_cd varchar(20) NULL,
	product_name text NULL,
	region_bank_name varchar NULL,
	gosb_name varchar NULL,
	product_rank int8 NULL,
	amount numeric NULL,
	amount_age numeric NULL,
	amount_social numeric NULL,
	amount_disable numeric NULL,
	amount_nakop numeric null,
	single_payment_type_client bool NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=9
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/personal_data_sm_table1.sql
-- object: s_grnplm_vd_rozn_ss_stg.personal_data_sm_table1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.personal_data_sm_table1 (
	tps_ext_email text NULL,
	email text NULL,
	sb_sap_identification numeric NULL,
	full_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (sb_sap_identification);


-- source: greenplum/scripts/stg/tables/personal_data_sm_table2.sql
-- object: s_grnplm_vd_rozn_ss_stg.personal_data_sm_table2 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.personal_data_sm_table2 (
	tps_ext_email text NULL,
	email text NULL,
	sb_sap_identification numeric NULL,
	full_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (sb_sap_identification);


-- source: greenplum/scripts/core/tables/ref_cash_flow_bik_bank.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_cash_flow_bik_bank (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_cash_flow_bik_bank (
	bik text NULL,
	bank text NULL,
	bank_general text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/core/tables/ref_child_merchant_conditions.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_child_merchant_conditions (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_child_merchant_conditions (
	type_cd varchar(64) NOT NULL,
	value_txt text NOT NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/ref_child_sbercard_design.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_child_sbercard_design (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_child_sbercard_design (
	card_design varchar NULL,
	design_name varchar NULL
)
DISTRIBUTED BY (card_design);


-- source: greenplum/scripts/core/tables/ref_client_dep_agrmnt.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_client_dep_agrmnt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_client_dep_agrmnt (
	dep_agrmnt_dk text NULL,
	row_actual_from_dt date NULL,
	epk_id int8 NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/ref_client_marker_exception.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_client_marker_exception (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_client_marker_exception (
	epk_id int8 NULL,
	marker_cd varchar(5) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/ref_dep_txn_pmt_reg_type_update.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_dep_txn_pmt_reg_type_update (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_dep_txn_pmt_reg_type_update (
	code329 text NULL,
	name329 text NULL,
	sname329 text NULL,
	coin_box_setting numeric(38) NULL,
	ctl_action text NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL,
	ctl_filename text NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/ref_devision_gosb_names.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_devision_gosb_names (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_devision_gosb_names (
	tb_cd int4 NULL,
	osb_cd varchar(4) NULL,
	region_bank_name varchar(32) NULL,
	gosb_name varchar(64) NULL,
	gosb3 varchar(8) NULL,
	insdt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/ref_devision_gosb_pens.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_devision_gosb_pens (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_devision_gosb_pens (
	dtfrom date NULL,
	dtto date NULL,
	ntb int4 NULL,
	nosb int4 NULL,
	nvsp int4 NULL,
	stbname text NULL,
	sosbname varchar(255) NULL,
	svspname varchar(255) NULL,
	ngosb int4 NULL,
	sgosbname text NULL,
	nvsptype int8 NULL,
	nvspbad int4 NULL,
	nregioncode int8 NULL,
	sregionname varchar(512) NULL,
	scitytype varchar(150) NULL,
	scity varchar(255) NULL,
	svspaddress varchar(512) NULL,
	schief varchar(255) NULL,
	sphone varchar(255) NULL,
	nofficebtype int8 NULL,
	sofficetype varchar(150) NULL,
	svip varchar(41) NULL,
	dtreformat date NULL,
	ncluster int8 NULL,
	dtopen date NULL,
	rvspsquare numeric(38, 8) NULL,
	rvspoperationsquare numeric(38, 8) NULL,
	remployee numeric(38, 8) NULL,
	rbusinesswindows numeric(38, 8) NULL,
	rlatitude numeric(38, 8) NULL,
	rlongitude numeric(38, 8) NULL,
	svspaddressshort varchar(512) NULL,
	svspaddresslev1 varchar(512) NULL,
	svspaddresslev2 varchar(512) NULL,
	svspaddresslev3 varchar(512) NULL,
	stbkey varchar(4) NULL,
	sosbkey varchar(5) NULL,
	svspkey varchar(6) NULL,
	svspfullkey text NULL,
	sosbkey2 varchar NULL,
	svspfullkey2 text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/ref_inn_gosb_link.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_inn_gosb_link (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_inn_gosb_link (
	inn_org text NULL,
	tb_gosb text NULL,
	insdt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (inn_org);


-- source: greenplum/scripts/core/tables/ref_inn_stud_stip.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_inn_stud_stip (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_inn_stud_stip (
	inn text NULL,
	zp_inn_flg int4 NULL
)
DISTRIBUTED BY (inn);


-- source: greenplum/scripts/core/tables/ref_parent_payments.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_parent_payments (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_parent_payments (
	city_name text NULL,
	from_dttm date NULL,
	to_dttm date NULL,
	pay_amnt50 numeric NULL,
	pay_amnt75 numeric NULL,
	pay_amnt100 numeric NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (city_name);


-- source: greenplum/scripts/core/tables/ref_parent_sources.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_parent_sources (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_parent_sources (
	source_cd varchar(64) NOT NULL,
	source_desc_txt text NULL,
	weight_prc numeric(20, 10) NOT NULL,
	weight_min_prc numeric(20, 10) NULL,
	weight_monthly_decay_prc numeric(20, 10) NULL,
	is_independent_flg bool NULL,
	priority int4 NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/ref_parent_static_info_type.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_parent_static_info_type (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_parent_static_info_type (
	info_type_cd varchar(64) NOT NULL,
	info_type_desc text NULL,
	per_child_amt numeric(20, 4) NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/ref_pens_type_pf.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_pens_type_pf (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_pens_type_pf (
	type_pf_cd int4 NULL,
	type_pf_nm text NULL,
	type_pens text NULL,
	start_dt date NULL,
	end_dt date NULL,
	insert_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (type_pf_cd);


-- source: greenplum/scripts/core/tables/ref_proxy_config.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_proxy_config (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_proxy_config (
	proxy_name text NULL, -- Уникальное имя прокси-витрины (например: v_ft_client_aggr_mnth)
	params jsonb NOT NULL, -- Параметры витрины в формате JSONB
	created_dttm timestamp NULL DEFAULT now() -- Дата и время создания записи
)
DISTRIBUTED BY (proxy_name);
COMMENT ON TABLE s_grnplm_vd_rozn_ss_core.ref_proxy_config IS 'Конфигурация прокси-витрин для функций обработки';

-- Column comments

COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_proxy_config.proxy_name IS 'Уникальное имя прокси-витрины (например: v_ft_client_aggr_mnth)';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_proxy_config.params IS 'Параметры витрины в формате JSONB';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_proxy_config.created_dttm IS 'Дата и время создания записи';


-- source: greenplum/scripts/core/tables/ref_rgs_holding.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_rgs_holding (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_rgs_holding (
	payer_tax_cd varchar(64) NULL,
	start_dttm timestamp NULL,
	end_dttm timestamp NULL,
	se_flag bool NULL,
	vhl_flag bool NULL,
	vhl_old_flag bool NULL,
	holding_nm text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (payer_tax_cd);


-- source: greenplum/scripts/core/tables/ref_segments.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_segments (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_segments (
	segm_id int8 NULL, -- Код сегмента
	segm_name text NULL, -- Наименование сегмента
	segm_name_desc text NULL, -- Описание сегмента
	segm_group_name text NULL, -- Группа сегмента
	segm_strategic_nflag int4 NULL, -- Флаг стратегического сегмента
	segm_strategic_name text NULL -- Наименование стратегического сегмента
)
DISTRIBUTED BY (segm_id);
COMMENT ON TABLE s_grnplm_vd_rozn_ss_core.ref_segments IS 'Справочник сегментов';

-- Column comments

COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_segments.segm_id IS 'Код сегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_segments.segm_name IS 'Наименование сегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_segments.segm_name_desc IS 'Описание сегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_segments.segm_group_name IS 'Группа сегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_segments.segm_strategic_nflag IS 'Флаг стратегического сегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_segments.segm_strategic_name IS 'Наименование стратегического сегмента';


-- source: greenplum/scripts/core/tables/ref_subsegments.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_subsegments (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_subsegments (
	segm_subsegment_id int8 NULL, -- Код подсегмента
	segm_id int8 NULL, -- Код сегмента
	segm_subsegment_name text NULL, -- Наименование подсегмента
	segm_subsegment_name_desc text NULL -- Описание подсегмента
)
DISTRIBUTED BY (segm_subsegment_id);
COMMENT ON TABLE s_grnplm_vd_rozn_ss_core.ref_subsegments IS 'Справочник подсегментов';

-- Column comments

COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_subsegments.segm_subsegment_id IS 'Код подсегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_subsegments.segm_id IS 'Код сегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_subsegments.segm_subsegment_name IS 'Наименование подсегмента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_core.ref_subsegments.segm_subsegment_name_desc IS 'Описание подсегмента';


-- source: greenplum/scripts/core/tables/ref_txn_category_pattern.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_txn_category_pattern (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_txn_category_pattern (
	category_cd varchar(64) NOT NULL,
	category_desc_txt text NULL,
	pattern_txt text NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/ref_txn_social_category_amt.sql
-- object: s_grnplm_vd_rozn_ss_core.ref_txn_social_category_amt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.ref_txn_social_category_amt (
	category_cd varchar(64) NOT NULL,
	category_desc_txt text NULL,
	txn_amt numeric(20, 4) NOT NULL,
	row_actual_from_dt date NOT NULL,
	row_actual_to_dt date NOT NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/rep_client_ecosys_act.sql
-- object: s_grnplm_vd_rozn_ss_core.rep_client_ecosys_act (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.rep_client_ecosys_act (
	report_dt date NULL,
	epk_id int8 NULL,
	act_citymobil_flg bool NULL,
	act_sberzdrav_flg bool NULL,
	act_sberfood_flg bool NULL,
	act_deliveryclub_flg bool NULL,
	act_rambler_kassa_flg bool NULL,
	act_sberlogistic_flg bool NULL,
	act_okko_flg bool NULL,
	act_youdrive_flg bool NULL,
	act_sber_market_flg bool NULL,
	act_samokat_flg bool NULL,
	act_performance_group_flg bool NULL,
	act_sber_device_flg bool NULL,
	act_apteka_flg bool NULL,
	act_job_flg bool NULL,
	act_sberprime_flg bool NULL,
	act_sber_mobile_flg bool NULL,
	act_sber_auto_flg bool NULL,
	act_domclick_flg bool NULL,
	act_sbersound_flg bool NULL,
	act_localkitchen_flg bool NULL,
	act_sbermegamarket_flg bool NULL,
	act_sberuslugi_flg bool NULL,
	act_sberdisk_flg bool NULL,
	act_sberprime_plus_flg bool NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          PARTITION p_hist START ('1900-01-01'::date) END ('2020-12-31'::date) INCLUSIVE EVERY ('9999 years'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2021 START ('2021-01-01'::date) END ('2021-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2022 START ('2022-01-01'::date) END ('2022-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2023 START ('2023-01-01'::date) END ('2023-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2024 START ('2024-01-01'::date) END ('2024-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2025 START ('2025-01-01'::date) END ('2025-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2026 START ('2026-01-01'::date) END ('2026-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2027 START ('2027-01-01'::date) END ('2027-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          DEFAULT PARTITION other  WITH (appendonly='true', compresstype=zstd, compresslevel='3')
          );


-- source: greenplum/scripts/core/tables/rep_pens_events_mnth.sql
-- object: s_grnplm_vd_rozn_ss_core.rep_pens_events_mnth (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.rep_pens_events_mnth (
	report_dt date NULL,
	epk_id int8 NULL,
	num_mnth_nopay int4 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/rep_pens_gosb_agg.sql
-- object: s_grnplm_vd_rozn_ss_core.rep_pens_gosb_agg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.rep_pens_gosb_agg (
	report_dt date NULL,
	age_group varchar NULL,
	sex text NULL,
	seg_age text NULL,
	segment_money text NULL,
	flg_n2b bool NULL,
	pens_pred_pens bool NULL,
	flg_act int4 NULL,
	flg_zp int4 NULL,
	death_flg int4 NULL,
	flg_age_pens bool NULL,
	flg_social_pens bool NULL,
	flg_disable_pens bool NULL,
	flg_nakop_pens bool null,
	one_pay int4 NULL,
	dep_product_cat_cd varchar(20) NULL,
	product_name text NULL,
	region_bank_name varchar(32) NULL,
	gosb_name varchar(64) NULL,
	product_rank int8 NULL,
	segm_general text NULL,
	amount_age numeric NULL,
	amount_social numeric NULL,
	amount_disable numeric NULL,
	amount_nakop numeric null,
	cnt numeric NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/rep_pens_operational_agg.sql
-- object: s_grnplm_vd_rozn_ss_core.rep_pens_operational_agg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.rep_pens_operational_agg (
	report_dt date NULL,
	age_group text NULL,
	sex text NULL,
	seg_age text NULL,
	segment_money text NULL,
	pens_pred_pens bool NULL,
	flg_n2b bool NULL,
	flg_act int4 NULL,
	flg_zp int4 NULL,
	death_flg int4 NULL,
	flg_age_pens bool NULL,
	flg_social_pens bool NULL,
	flg_disable_pens bool NULL,
	flg_nakop_pens bool null,
	one_pay int4 NULL,
	cnt_total int8 NULL,
	amount_age numeric NULL,
	amount_social numeric NULL,
	amount_disable numeric NULL,
	amount_nakop numeric null,
	segm_general text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=16
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/_old_rep_segments_penetration.sql
-- object: s_grnplm_vd_rozn_ss_core.rep_segments_penetration (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.rep_segments_penetration (
	report_dt date NULL,
	seg_client_rb_segment_cd text NULL,
	seg_age_segment text NULL,
	seg_service_channel_cd varchar(30) NULL,
	tp_active_kind_cd text NULL,
	act_dc int8 NULL,
	act_cc int8 NULL,
	act_sbol int8 NULL,
	act_sbol_mp int8 NULL,
	act_cbol_web int8 NULL,
	act_sbol_atm int8 NULL,
	act_mb_90d int8 NULL,
	act_pay int8 NULL,
	act_p2p int8 NULL,
	act_accn int8 NULL,
	act_dep int8 NULL,
	act_loan int8 NULL,
	act_mg int8 NULL,
	act_oms int8 NULL,
	act_pif int8 NULL,
	act_du int8 NULL,
	act_bo int8 NULL,
	invest int8 NULL,
	ins_life int8 NULL,
	ins_non_life int8 NULL,
	ins_cred int8 NULL,
	ins_pens int8 NULL,
	act_sps int8 NULL,
	product int8 NULL,
	cnt_clnt int8 NULL,
	od int8 NULL,
	od_dc int8 NULL,
	od_cc int8 NULL,
	od_loan int8 NULL,
	od_mg int8 NULL,
	od_dep int8 NULL,
	od_accn int8 NULL,
	od_other int8 NULL,
	new_segmentation_detail text NULL,
	disable_flag text NULL,
	parent_segm_flag text NULL,
	foreign_flag text NULL,
	rgs_militpens_flag text NULL,
	budzh_flag text NULL,
	rgs_militpens_holding_nm text NULL,
	budzh_holding_nm text NULL,
	sbrf_employee_flag text NULL,
	special_solution_segm text NULL,
	tb_flag text NULL,
	payroll_flag text NULL,
	moscow_sitizen_flag text NULL,
	act_iszh int8 NULL,
	act_nszh int8 NULL,
	act_citymobil int8 NULL,
	act_sberzdrav int8 NULL,
	act_sberfood int8 NULL,
	act_deliveryclub int8 NULL,
	act_rambler_kassa int8 NULL,
	act_sberlogistic int8 NULL,
	act_okko int8 NULL,
	act_youdrive int8 NULL,
	act_sber_market int8 NULL,
	act_samokat int8 NULL,
	act_performance_group int8 NULL,
	act_sber_device int8 NULL,
	act_apteka int8 NULL,
	act_job int8 NULL,
	act_sberprime int8 NULL,
	act_sber_mobile int8 NULL,
	act_sber_auto int8 NULL,
	act_domclick int8 NULL,
	act_sbersound int8 NULL,
	act_localkitchen int8 NULL,
	act_sbermegamarket int8 NULL,
	act_sberuslugi int8 NULL,
	act_sberdisk int8 NULL,
	act_sberprime_plus int8 NULL,
	act_sberprime_no_plus int8 NULL,
	product_dzo int8 NULL,
	dzo int8 NULL,
	postup_amt numeric(18, 2) NULL,
	zp_3m_avg numeric(18, 2) NULL,
	zp_3m_avg_act int8 NULL,
	p2p_dc_wo_m2m_amt numeric(18, 2) NULL,
	p2p_dc_wo_m2m_act int8 NULL,
	p2p_m2m_amt numeric(18, 2) NULL,
	p2p_m2m_act int8 NULL,
	p2p_dc_sbp_amt numeric(18, 2) NULL,
	p2p_dc_sbp_act int8 NULL,
	pos_dc_amt numeric(18, 2) NULL,
	pos_dc_act int8 NULL,
	pos_cc_amt numeric(18, 2) NULL,
	pos_cc_act int8 NULL,
	pos_all_amt numeric(18, 2) NULL,
	pos_all_act int8 NULL,
	crd_otf_cash_rub_amt numeric(18, 2) NULL,
	crd_otf_cash_act int4 NULL,
	bal_tot numeric(18, 2) NULL,
	bal_tot_with_sb_cert numeric(18, 2) NULL,
	bal_dc numeric(18, 2) NULL,
	temp_dep_bal numeric(18, 2) NULL,
	curr_bal numeric(18, 2) NULL,
	inv_total_bal numeric(18, 2) NULL,
	oms_bal numeric(18, 2) NULL,
	loan_ost_amt numeric(18, 2) NULL,
	mg_ost_amt numeric(18, 2) NULL,
	sum_pos_auto_all_amt numeric(18, 2) NULL,
	sum_pos_beuaty_all_amt numeric(18, 2) NULL,
	sum_pos_clothes_all_amt numeric(18, 2) NULL,
	sum_pos_dept_stores_all_amt numeric(18, 2) NULL,
	sum_pos_eat_out_all_amt numeric(18, 2) NULL,
	sum_pos_groceries_all_amt numeric(18, 2) NULL,
	sum_pos_healthcare_all_amt numeric(18, 2) NULL,
	sum_pos_home_repair_all_amt numeric(18, 2) NULL,
	sum_pos_leisure_all_amt numeric(18, 2) NULL,
	sum_pos_pc_it_all_amt numeric(18, 2) NULL,
	sum_pos_special_all_amt numeric(18, 2) NULL,
	sum_pos_telecom_all_amt numeric(18, 2) NULL,
	sum_pos_tourism_all_amt numeric(18, 2) NULL,
	sum_pos_utilities_all_amt numeric(18, 2) NULL,
	sum_pos_money_trf_all_amt numeric(18, 2) NULL,
	sum_pos_othr_all_amt numeric(18, 2) NULL,
	status_pfr text NULL,
	gosb_flag text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (report_dt)
PARTITION BY RANGE(report_dt) 
          (
          PARTITION p_hist START ('1900-01-01'::date) END ('2020-12-31'::date) INCLUSIVE EVERY ('9999 years'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2021 START ('2021-01-01'::date) END ('2021-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2022 START ('2022-01-01'::date) END ('2022-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2023 START ('2023-01-01'::date) END ('2023-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2024 START ('2024-01-01'::date) END ('2024-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2025 START ('2025-01-01'::date) END ('2025-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2026 START ('2026-01-01'::date) END ('2026-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION p2027 START ('2027-01-01'::date) END ('2027-12-31'::date) EVERY ('1 year'::interval year) WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          DEFAULT PARTITION other  WITH (appendonly='true', compresstype=zstd, compresslevel='3')
          );


-- source: greenplum/scripts/core/tables/sberprime.sql
-- object: s_grnplm_vd_rozn_ss_core.sberprime (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.sberprime (
	report_dt date NULL,
	dat date NULL,
	id text NULL,
	customerid text NULL,
	packetid text NULL,
	bundleparentsubscriptionid text NULL,
	segm_general text NULL,
	segm_general2 text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (customerid);


-- source: greenplum/scripts/core/tables/source_ready_criterion.sql
-- object: s_grnplm_vd_rozn_ss_core.source_ready_criterion (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.source_ready_criterion (
	datamart_name text NULL,
	process_cd text NULL,
	parameter_cd text NULL,
	ready_criterion text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (datamart_name);


-- source: greenplum/scripts/stg/tables/_old_stg_agr_trade_coa_du_hist.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_agr_trade_coa_du_hist (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_agr_trade_coa_du_hist (
	host_agr_trade_id int8 NULL,
	agr_trade_num text NULL,
	host_coa_id int8 NULL,
	coa_num text NULL,
	host_cust_id int8 NULL,
	host_prod_id int8 NULL,
	prod_full_name text NULL,
	epk_id int8 NULL,
	coa_prod_start_dt date NULL,
	coa_prod_end_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (host_coa_id);


-- source: greenplum/scripts/stg/tables/_old_stg_agr_trade_coa_pif.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_agr_trade_coa_pif (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_agr_trade_coa_pif (
	host_agr_trade_id int8 NULL,
	host_cust_id int8 NULL,
	cust_ind_flag text NULL,
	cust_org_flag text NULL,
	host_prod_id int8 NULL,
	prod_name text NULL,
	prod_full_name text NULL,
	prod_categ_desc text NULL,
	prod_iso_crncy_cd text NULL,
	coa_num text NULL,
	open_dt date NULL,
	close_dt date NULL,
	create_dt date NULL,
	cust_qualif_inv_flag text NULL,
	cust_qualif_inv_dt date NULL,
	epk_id int8 NULL,
	pb_flag text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (host_agr_trade_id);


-- source: greenplum/scripts/stg/tables/_old_stg_agr_trade_optn.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_agr_trade_optn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_agr_trade_optn (
	host_coa_id int8 NULL,
	optn_dt date NULL,
	optn_type_name text NULL,
	optn_rub_amt numeric(28, 8) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (host_coa_id);


-- source: greenplum/scripts/stg/tables/_old_stg_blago_agr_bal.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_blago_agr_bal (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_blago_agr_bal (
	prod_type text NULL,
	host_agr_trade_id int8 NULL,
	host_coa_id int8 NULL,
	lst_month_report_dt date NULL,
	crncy_iso_cd text NULL,
	balance_rub_amt numeric(28, 8) NULL,
	cash_flow_rub_amt numeric(28, 8) NULL,
	market_flow_rub_amt numeric(28, 8) NULL,
	report_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (host_coa_id);


-- source: greenplum/scripts/stg/tables/stg_child_sbercard_1d_active.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_1d_active (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_1d_active (
	report_dt date NULL,
	card_dwh_id int8 NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/stg_child_sbercard_30d_active.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_30d_active (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_30d_active (
	report_dt date NULL,
	card_dwh_id int8 NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/stg_child_sbercard_agg.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_agg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_agg (
	report_dt date NULL,
	card_odhp_id int8 NULL,
	epk_id int8 NULL,
	card_first_trx_dt date NULL,
	gender_cd text NULL,
	desing varchar NULL,
	age text NULL,
	tb varchar(500) NULL,
	closed int8 NULL,
	"blocked" int8 NULL,
	given int8 NULL,
	given_mnth int8 NULL,
	activated int8 NULL,
	current_1000 int8 NULL,
	active_1m int8 NULL,
	active_1d int8 NULL,
	f_issue int8 NULL,
	cl_closed int8 NULL,
	cl_blocked int8 NULL,
	cl_given int8 NULL,
	cl_given_mnth int8 NULL,
	cl_activated int8 NULL,
	cl_current_1000 int8 NULL,
	cl_active_1m int8 NULL,
	cl_active_1d int8 NULL,
	cl_f_issue int8 NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/stg_child_sbercard_min_date.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_min_date (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_min_date (
	card_odhp_id int8 NULL,
	report_dt date NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/stg_child_sbercard_min_date_des.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_min_date_des (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_min_date_des (
	card_odhp_id int8 NULL,
	epk_id int8 NULL,
	design varchar(500) NULL,
	report_dt date NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/stg_child_sbercard_state.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_state (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_state (
	report_dt date NULL,
	gender_cd varchar(5) NULL,
	age int4 NULL,
	ostatok_amt int8 NULL,
	act_card_cnt int4 NULL,
	act_clnt_cnt int8 NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/stg_child_sbercard_trx.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_trx (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_trx (
	report_dt date NULL,
	tr_type bpchar(1) NULL,
	card_txn_group_type_name varchar(500) NULL,
	plastic_type_name varchar(500) NULL,
	gender_cd bpchar(1) NULL,
	mcc_subgroup_name varchar(500) NULL,
	mcc_group_name varchar(500) NULL,
	ecom_fl int2 NULL,
	age int4 NULL,
	trans_amt numeric NULL,
	trans_cnt int8 NULL,
	pos_flag int4 NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/stg_child_sbercard_trx_month.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_trx_month (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_trx_month (
	trx_month date NULL,
	card_txn_group_type_name varchar(500) NULL,
	sum_trx_rur_amt numeric NULL,
	count_clients int8 NULL,
	count_cards int8 NULL
)
DISTRIBUTED BY (trx_month, card_txn_group_type_name);


-- source: greenplum/scripts/stg/tables/stg_client_inflow_outflow_agg.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_client_inflow_outflow_agg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_client_inflow_outflow_agg (
	sd_dead_nflag int4 NULL,
	active_flag int4 NULL,
	prev_active int4 NULL,
	cur_segment varchar NULL,
	prev_segment varchar NULL,
	status_flag varchar NULL,
	active_dc_1m int4 NULL,
	active_cc_1m int4 NULL,
	active_td_1m int4 NULL,
	active_ca_1m int4 NULL,
	is_active_payments_1m int4 NULL,
	is_active_p2p_1m int4 NULL,
	is_active_pl_1m int4 NULL,
	is_active_mg_1m int4 NULL,
	is_active_sbol_1m int4 NULL,
	is_active_mb_1m int4 NULL,
	is_active_invest_1m int4 NULL,
	is_active_ins int4 NULL,
	base int4 NULL,
	ins_dt varchar NULL,
	report_dt varchar NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/stg_client_operations.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_client_operations (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_client_operations (
	day_part date NULL,
	sender_epk_id int8 NULL,
	receiver_ps_bank_id text NULL,
	summarub numeric(38, 2) NULL,
	sender_ps_bank_id text NULL,
	receiver_epk_id int8 NULL,
	product text NULL,
	"system" text NULL,
	direction text NULL,
	p2p_m2m text NULL,
	receiver_bank text NULL,
	sender_bank text NULL,
	scenario text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (sender_epk_id);


-- source: greenplum/scripts/stg/tables/stg_cod_alim_epk.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_cod_alim_epk (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_cod_alim_epk (
	report_dt date NULL,
	dep_agrmnt_dk numeric NULL,
	acct_nbr_payer varchar(20) NULL,
	acct_nbr_receiver varchar(20) NULL,
	epk_id_receiver int8 NULL,
	epk_id_payer int8 NULL,
	txn_pmt_reg_type_rk int2 NULL,
	amt numeric(18, 2) NULL,
	qty int4 NULL
)
DISTRIBUTED BY (epk_id_receiver, epk_id_payer);


-- source: greenplum/scripts/stg/tables/_old_stg_cod_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_cod_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_cod_client (
	id_major int4 NOT NULL,
	id_minor int4 NOT NULL,
	untb int8 NULL,
	tb_cd varchar(64) NOT NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id_major, id_minor)
PARTITION BY LIST(tb_cd) 
          (
          PARTITION ccb VALUES('13') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION urb VALUES('16') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION bb VALUES('18') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mb VALUES('38') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION crb VALUES('40') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION vvb VALUES('42') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION sib VALUES('44') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION uzb VALUES('52') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION pob VALUES('54') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION szb VALUES('55') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION dvb VALUES('70') WITH (appendonly='true', compresstype=zstd, compresslevel='3')
          );


-- source: greenplum/scripts/stg/tables/stg_cod_dep_agrmnt_full.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_cod_dep_agrmnt_full (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_cod_dep_agrmnt_full (
	epk_id int8 NULL,
	row_actual_from_dt date NULL,
	row_actual_to_dt date NULL,
	dep_product_cat_cd text NULL,
	acct_nbr text NULL,
	dep_agrmnt_dk text NULL,
	tb_cd text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (dep_agrmnt_dk);


-- source: greenplum/scripts/stg/tables/stg_cod_deposit.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_cod_deposit (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_cod_deposit (
	id_major numeric NULL,
	id_minor numeric NULL,
	person_major numeric NULL,
	person_minor numeric NULL,
	office numeric NULL,
	openday timestamp NULL,
	state numeric NULL,
	opday timestamp NULL,
	opkind numeric NULL,
	expirationday timestamp NULL,
	tb_cd varchar(64) NULL,
	ctl_valid_from_dt timestamp NULL,
	ctl_loading_id int8 NULL,
	stg_load_ts timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (person_major, person_minor);


-- source: greenplum/scripts/stg/tables/stg_cod_deposit_new.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_cod_deposit_new (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_cod_deposit_new (
	objectid text NULL,
	epkid text NULL,
	office numeric(9) NULL,
	openday text NULL,
	state numeric(5) NULL,
	opday text NULL,
	opkind numeric(5) NULL,
	expirationday text NULL,
	megaid numeric(9) NULL,
	tb_cd varchar(64) NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL,
	stg_load_ts timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (objectid);


-- source: greenplum/scripts/stg/tables/stg_cod_depotrusted.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_cod_depotrusted (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_cod_depotrusted (
	ctl_valid_from_dt timestamp NULL,
	endday timestamp NULL,
	deposit_minor numeric NULL,
	deposit_major numeric NULL,
	person_minor numeric NULL,
	person_major numeric NULL,
	id_mega numeric NULL,
	kind numeric NULL,
	ctl_loading_id int8 NULL,
	tb_cd varchar(64) NULL,
	stg_load_ts timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (person_major, person_minor);


-- source: greenplum/scripts/stg/tables/stg_cod_depotrusted_new.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_cod_depotrusted_new (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_cod_depotrusted_new (
	depositobjectid text NULL,
	epkid text NULL,
	kind int4 NULL,
	endday text NULL,
	tb int4 NULL,
	ctl_validfrom date NULL,
	ctl_loading int8 NULL,
	stg_load_ts date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (depositobjectid);


-- source: greenplum/scripts/stg/tables/_old_stg_crncy_rate_pprb.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_crncy_rate_pprb (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_crncy_rate_pprb (
	report_dt date NULL,
	crncy_cd text NULL,
	iso_alpha_crncy_cd text NULL,
	rate numeric(38, 20) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/stg_custepk_epkid_2_finalepkid.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_custepk_epkid_2_finalepkid (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_custepk_epkid_2_finalepkid (
	actual_epk_id int8 NULL,
	merge_epk_id int8 NULL,
	last_merge_dt timestamp NULL,
	row_upd_dt timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (actual_epk_id);
COMMENT ON TABLE s_grnplm_vd_rozn_ss_stg.stg_custepk_epkid_2_finalepkid IS 'Стейджинг для custom_rb_epk.EPKID_2_EPKID (custepk_epk2204)';


-- source: greenplum/scripts/stg/tables/stg_custom_rb_cod_dep_agrmnt.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_custom_rb_cod_dep_agrmnt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_custom_rb_cod_dep_agrmnt (
	dep_agrmnt_dk text NULL,
	acct_nbr_printable text NULL,
	agrmnt_open_dt timestamp NULL,
	tb_cd numeric(9) NULL,
	osb_cd text NULL,
	vsp_cd text NULL,
	agrmnt_product_dk text NULL,
	agrmnt_product_subkind_id numeric(10) NULL,
	agrmnt_product_name text NULL,
	agrmnt_product_desc text NULL,
	acct_division_dk text NULL,
	epk_id int8 NULL,
	row_actual_from_dt timestamp NULL,
	ctl_loading int4 NULL,
	ctl_validfrom timestamp NULL,
	ctl_action text NULL,
	row_actual_from_month text NULL,
	tb varchar(64) NULL,
	dep_product_cat_cd text NULL,
	agrmnt_dep_prod_true_group_name text NULL,
	card_number text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=9
)
DISTRIBUTED BY (dep_agrmnt_dk)
PARTITION BY LIST(row_actual_from_month) 
          (
          DEFAULT PARTITION other  WITH (appendonly='true', compresstype=zstd, compresslevel='9')
          );


-- source: greenplum/scripts/stg/tables/stg_custom_rb_epk_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_custom_rb_epk_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_custom_rb_epk_client (
	epk_id int8 NULL,
	gender_cd text NULL,
	birth_dt date NULL,
	yrs int4 NULL,
	row_actual_from date NULL,
	row_actual_to date NULL,
	epk_client_status text NULL
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/_old_stg_dep_agrmnt.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_dep_agrmnt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_dep_agrmnt (
	dep_agrmnt_dk numeric(38) NOT NULL,
	pty_cod_id numeric(38) NULL,
	tb_cd numeric(9) NULL,
	row_actual_from_dt timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (dep_agrmnt_dk)
PARTITION BY LIST(tb_cd) 
          (
          PARTITION ccb VALUES('13') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION urb VALUES('16') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION bb VALUES('18') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mb VALUES('38') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION crb VALUES('40') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION vvb VALUES('42') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION sib VALUES('44') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION uzb VALUES('52') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION pob VALUES('54') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION szb VALUES('55') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION dvb VALUES('70') WITH (appendonly='true', compresstype=zstd, compresslevel='3')
          );


-- source: greenplum/scripts/stg/tables/stg_dep_agrmnt_aggr.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_dep_agrmnt_aggr (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_dep_agrmnt_aggr (
	report_dt date NULL,
	epk_id int8 NULL,
	dep_agrmnt_dk text NULL,
	dep_curr_bal_rub_amt numeric(18, 2) NULL,
	txn_inf_total_rub_amt numeric(18, 2) NULL,
	txn_inf_payroll_rub_amt numeric(18, 2) NULL,
	txn_inf_social_rub_amt numeric(18, 2) NULL,
	txn_inf_topup_rub_amt numeric(18, 2) NULL,
	txn_inf_new_acct_rub_amt numeric(18, 2) NULL,
	txn_inf_othr_rub_amt numeric(18, 2) NULL,
	txn_otf_wthdr_rub_amt numeric(18, 2) NULL,
	txn_otf_acct_clsr_rub_amt numeric(18, 2) NULL,
	txn_otf_othr_rub_amt numeric(18, 2) NULL,
	txn_otf_total_rub_amt numeric(18, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (dep_agrmnt_dk);


-- source: greenplum/scripts/stg/tables/_old_stg_dep_agrmnt_txn_det.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_dep_agrmnt_txn_det (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_dep_agrmnt_txn_det (
	txn_dt timestamp NULL,
	dep_agrmnt_dk numeric(38) NULL,
	tb_cd varchar(64) NOT NULL,
	epk_id int8 NULL,
	txn_cod_type_rk numeric(5) NULL,
	txn_rub_amt numeric(38, 2) NULL,
	txn_oper_acct_type_cd text NULL,
	pmnt_payer_inn text NULL,
	pmnt_doc_purpose_txt text NULL,
	payroll_org_tax_cd text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id)
PARTITION BY LIST(tb_cd) 
          (
          PARTITION ccb VALUES('13') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION urb VALUES('16') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION bb VALUES('18') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION mb VALUES('38') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION crb VALUES('40') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION vvb VALUES('42') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION sib VALUES('44') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION uzb VALUES('52') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION pob VALUES('54') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION szb VALUES('55') WITH (appendonly='true', compresstype=zstd, compresslevel='3'), 
          PARTITION dvb VALUES('70') WITH (appendonly='true', compresstype=zstd, compresslevel='3')
          );


-- source: greenplum/scripts/stg/tables/stg_dep_agrmnt_txn_det_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_dep_agrmnt_txn_det_union (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_dep_agrmnt_txn_det_union (
	epk_id int8 NULL,
	txn_cod_id text NULL,
	day_part date NULL,
	acct_corr_gl_nbr text NULL,
	txn_oper_acct_type_cd text NULL,
	txn_rub_amt numeric(38, 16) NULL,
	opcode numeric(5) NULL,
	dep_agrmnt_dk text NULL,
	txn_dt timestamp NULL,
	txn_cod_type_rk numeric(5) NULL,
	txn_chnl_type_name text NULL,
	tb_cd text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/_old_stg_dm_tariff_plan.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_dm_tariff_plan (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_dm_tariff_plan (
	tp_kind_name text NULL,
	epk_id int8 NULL,
	row_actual_to_dt_precalculated timestamp NULL,
	row_actual_from_dt timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/_old_stg_ft_acct_state_daily.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_ft_acct_state_daily (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_ft_acct_state_daily (
	day_part date NULL,
	epk_id int8 NULL,
	agrmnt_w4_id int8 NULL,
	int_paid_amt numeric(24, 5) NULL,
	penalty_repaym numeric(23, 5) NULL,
	ovd_amt numeric(23, 5) NULL,
	ovd_int_amt_bal numeric(23, 5) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/stg_ft_client_aggr_mnth.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_ft_client_aggr_mnth (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_ft_client_aggr_mnth (
	report_dt date NULL,
	epk_id int8 NULL,
	crd_inf_cash_adv_rub_amt numeric(18, 2) NULL,
	dep_inf_payroll_rub_amt numeric(18, 2) NULL,
	dep_inf_social_rub_amt numeric(18, 2) NULL,
	crd_dc_p2p_inf_sbp_amt numeric(18, 2) NULL,
	srv_cc_p2p_inf_on_amt numeric(18, 2) NULL,
	srv_dc_p2p_inf_on_amt numeric(18, 2) NULL,
	dep_inf_legal_entity_amt numeric(18, 2) NULL,
	inv_mf_agrmnt_bal_rub_amt numeric(28, 2) NULL,
	inv_bo_agrmnt_bal_tot_rub_amt numeric(28, 2) NULL,
	inv_tm_agrmnt_bal_rub_amt numeric(28, 2) NULL,
	crd_otf_cash_rub_amt numeric(18, 2) NULL,
	crd_cc_pos_clear_amt numeric(18, 2) NULL,
	crd_dc_pos_clear_amt numeric(18, 2) NULL,
	srv_cc_p2p_otf_on_amt numeric(18, 2) NULL,
	srv_dc_p2p_otf_on_amt numeric(18, 2) NULL,
	crd_cc_p2p_otf_sbp_amt numeric(18, 2) NULL,
	crd_dc_p2p_otf_sbp_amt numeric(18, 2) NULL,
	crd_cc_p2p_other_bank_amt numeric(18, 2) NULL,
	crd_dc_p2p_other_bank_amt numeric(18, 2) NULL,
	crd_cc_m2m_other_bank_amt numeric(18, 2) NULL,
	crd_dc_m2m_other_bank_amt numeric(18, 2) NULL,
	crd_otf_loan_rub_amt numeric(18, 2) NULL,
	crd_otf_othr_rub_amt numeric(18, 2) NULL,
	crd_cc_tot_lim_rub_amt numeric(18, 2) NULL,
	crd_cc_tot_os_rub_amt numeric(18, 2) NULL,
	crd_inf_cc_total_rub_amt numeric(18, 2) NULL,
	crd_otf_cc_total_rub_amt numeric(18, 2) NULL,
	lne_pl_debt_due_rub_amt numeric(18, 2) NULL,
	lne_pl_issued_open_rub_amt numeric(18, 2) NULL,
	lne_curr_pmt_ann_pl_rub_amt numeric(18, 2) NULL,
	lne_mg_debt_due_rub_amt numeric(18, 2) NULL,
	lne_mg_issued_open_rub_amt numeric(18, 2) NULL,
	lne_curr_pmt_ann_mg_rub_amt numeric(18, 2) NULL,
	srv_cc_m2m_otf_on_amt numeric(18, 2) NULL,
	crd_otf_total_rub_amt numeric(18, 2) NULL,
	srv_dc_m2m_otf_on_amt numeric(18, 2) NULL,
	crd_otf_fee_rub_amt numeric(18, 2) NULL,
	dep_otf_acct_clsr_rub_amt numeric(18, 2) NULL,
	crd_otf_trnf_pers_rub_amt numeric(18, 2) NULL,
	crd_otf_trnf_org_rub_amt numeric(18, 2) NULL,
	lne_pl_issued_ever_rub_amt numeric(18, 2) NULL,
	lne_act_pl_os_rub_amt numeric(18, 2) NULL,
	lne_pl_debt_os_rub_amt numeric(18, 2) NULL,
	lne_pl_debt_ovrd_rub_amt numeric(18, 2) NULL,
	lne_curr_pmt_diff_pl_rub_amt numeric(18, 2) NULL,
	lne_pl_issued_clsd_rub_amt numeric(18, 2) NULL,
	lne_mg_issued_ever_rub_amt numeric(18, 2) NULL,
	lne_act_mg_os_rub_amt numeric(18, 2) NULL,
	lne_mg_debt_os_rub_amt numeric(18, 2) NULL,
	lne_mg_debt_ovrd_rub_amt numeric(18, 2) NULL,
	lne_curr_pmt_diff_mg_rub_amt numeric(18, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);

-- =============================================
-- Блок: CI07830440_depotrusted
-- Коммит: 84c7c3ed
-- Всего файлов: 8
-- =============================================;



-- source: greenplum/scripts/stg/tables/stg_internal_cod_client_epkid.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_internal_cod_client_epkid (table)
create table s_grnplm_vd_rozn_ss_stg.stg_internal_cod_client_epkid (
  untb numeric(9) null,
  id_major numeric(9) null,
  list_mega text null,
  id_minor numeric(9) null,
  id_mega numeric(9) null,
  loadday timestamp null,
  epkid text null,
  ctl_action text null,
  ctl_validfrom timestamp null,
  ctl_loading int8 null,
  ctl_csn numeric(38) null,
  tb_cd varchar(64) null
)
  distributed by (id_mega, untb);

-- =============================================
-- Блок: CI04081926_parent
-- Коммит: b491f01e
-- Всего файлов: 62
-- =============================================;



-- source: greenplum/scripts/stg/tables/_old_stg_internal_cod_client_epkid_hist.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_internal_cod_client_epkid_hist (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_internal_cod_client_epkid_hist (
	untb numeric(9) NULL,
	id_major numeric(9) NULL,
	list_mega text NULL,
	id_minor numeric(9) NULL,
	id_mega numeric(9) NULL,
	loadday timestamp NULL,
	epkid text NULL,
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	tb_cd varchar(64) NULL,
	ctl_validto timestamp NULL,
	ctl_pa_loading int8 NULL
)
DISTRIBUTED BY (id_mega, untb);


-- source: greenplum/scripts/stg/tables/_old_stg_internal_cod_client_person.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_internal_cod_client_person (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_internal_cod_client_person (
	id_major numeric(9) NULL,
	id_minor numeric(9) NULL,
	id_mega numeric(9) NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL,
	ctl_csn numeric(38) NULL,
	ctl_action text NULL,
	untb numeric(9) NULL,
	tb_cd varchar(64) NULL
)
DISTRIBUTED BY (id_mega, untb);


-- source: greenplum/scripts/stg/tables/_old_stg_internal_cod_client_person_hist.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_internal_cod_client_person_hist (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_internal_cod_client_person_hist (
	id_major numeric(9) NULL,
	id_minor numeric(9) NULL,
	id_mega numeric(9) NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL,
	ctl_validto timestamp NULL,
	ctl_pa_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	ctl_action text NULL,
	untb numeric(9) NULL,
	tb_cd varchar(64) NULL
)
WITH (
	compresslevel=6,
	appendonly=true,
	compresstype=zstd
)
DISTRIBUTED BY (id_mega, untb);


-- source: greenplum/scripts/stg/tables/_old_stg_is0121_bo_je_details_h.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_is0121_bo_je_details_h (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_is0121_bo_je_details_h (
	report_dt date NULL,
	epk_id int8 NULL,
	agrmnt_id int8 NULL,
	trans_type int4 NULL,
	currency text NULL,
	amount_lcl numeric(38) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/stg_knlg_lifestyle_aliment_receiver_epk.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_knlg_lifestyle_aliment_receiver_epk (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_knlg_lifestyle_aliment_receiver_epk (
	report_dt date NULL,
	epk_id_receiver int8 NULL,
	aliment_bitmask6m varchar(3) NULL,
	amt numeric NULL
)
DISTRIBUTED BY (epk_id_receiver);


-- source: greenplum/scripts/stg/tables/_old_stg_mark_custcod_dep_agrmnt.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_mark_custcod_dep_agrmnt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_mark_custcod_dep_agrmnt (
	epk_id int8 NULL,
	dep_agrmnt_dk text NULL,
	pty_cod_id text NULL,
	tb_cd numeric(9) NULL,
	row_actual_from_dt timestamp NULL,
	agrmnt_dep_prod_true_short_name text NULL
)
WITH (
	compresslevel=6,
	appendonly=true,
	compresstype=zstd
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/stg_mark_deposit.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_mark_deposit (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_mark_deposit (
	id_mega numeric(9) NULL,
	id_major numeric(9) NULL,
	id_minor numeric(9) NULL,
	person_major numeric(9) NULL,
	person_minor numeric(9) NULL,
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	tb_cd varchar(64) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id_mega, id_major, id_minor);
COMMENT ON TABLE s_grnplm_vd_rozn_ss_stg.stg_mark_deposit IS 'Стейджинговая таблица для маркера INP';


-- source: greenplum/scripts/stg/tables/_old_stg_mark_deposit_new.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_mark_deposit_new (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_mark_deposit_new (
	epk_id int8 NULL,
	printableno text NULL,
	objectid text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (objectid);


-- source: greenplum/scripts/stg/tables/stg_mark_offcashcomp.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_mark_offcashcomp (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_mark_offcashcomp (
	ctl_validfrom timestamp NULL,
	ctl_csn numeric NULL,
	opday timestamp NULL,
	ctl_loading int8 NULL,
	v_dsum4 numeric NULL,
	id_mega numeric NULL,
	v_dsum5 numeric NULL,
	ctl_action text NULL,
	depohist_major numeric NULL,
	depohist_minor numeric NULL,
	deposit_major numeric NULL,
	deposit_minor numeric NULL,
	tb_cd varchar(64) NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (id_mega, deposit_major, deposit_minor)
PARTITION BY RANGE(opday) 
          (
          START ('2022-01-01 00:00:00'::timestamp without time zone) END ('2025-12-31 23:59:59'::timestamp without time zone) EVERY ('1 mon'::interval) WITH (appendonly='true', orientation='column', compresstype=zstd, compresslevel='5') 
                    COLUMN ctl_validfrom ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN ctl_csn ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN opday ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN ctl_loading ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN v_dsum4 ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN id_mega ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN v_dsum5 ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN ctl_action ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN depohist_major ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN depohist_minor ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN deposit_major ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN deposit_minor ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN tb_cd ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768)
          );


-- source: greenplum/scripts/stg/tables/_old_stg_mark_offcashcomp_new.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_mark_offcashcomp_new (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_mark_offcashcomp_new (
	depositobjectid text NULL,
	cash5 numeric NULL,
	opday date NULL,
	ctl_opday_part text NULL,
	ctl_megaid_part text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (depositobjectid)
PARTITION BY RANGE(opday) 
          (
          START ('2024-01-01'::date) END ('2028-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', orientation='column', compresstype=zstd, compresslevel='5') 
                    COLUMN depositobjectid ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN cash5 ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN opday ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN ctl_opday_part ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768) 
                    COLUMN ctl_megaid_part ENCODING (compresstype=zstd, compresslevel=5, blocksize=32768)
          );


-- source: greenplum/scripts/stg/tables/stg_mis_paym_alim_epk.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_mis_paym_alim_epk (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_mis_paym_alim_epk (
	report_dt date NULL,
	enrollment_type numeric NULL,
	epk_id int8 NULL,
	amt numeric(38, 2) NULL,
	qty int4 NULL
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/stg_parent_features_autopay_payments.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_parent_features_autopay_payments (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_parent_features_autopay_payments (
	payment_dt date NULL,
	ap_template_id int8 NULL,
	epk_id int8 NULL,
	payment_amt numeric(20, 4) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (ap_template_id);


-- source: greenplum/scripts/stg/tables/stg_parent_features_autopay_templates.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_parent_features_autopay_templates (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_parent_features_autopay_templates (
	template_end_dt date NULL,
	ap_template_id int8 NULL,
	service_txt text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (ap_template_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pprb_transfers.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pprb_transfers (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pprb_transfers (
	day_part date NULL,
	epk_id int8 NULL,
	code_sender text NULL,
	code_receiver text NULL,
	currency_classictransfer text NULL,
	recipientbic text NULL,
	status text NULL,
	m2m_p2p_fio text NULL,
	customproducttype text NULL,
	summa_sender numeric(38, 2) NULL,
	summa_receiver numeric(38, 2) NULL,
	summa_classictransfer numeric(38, 2) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_as_jupiter_pay_payment.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_payment (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_payment (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id_mega numeric(2) NULL,
	id numeric(38) NULL,
	task_id numeric(38) NULL,
	rc_account text NULL,
	valuedate timestamp NULL,
	purpose text NULL,
	agreementnumber text NULL,
	targetday timestamp NULL,
	confirmed numeric(1) NULL,
	ownedbranch numeric(9) NULL,
	passings_type numeric(9) NULL,
	totalsum numeric(38, 16) NULL
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_as_jupiter_pay_register.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_register (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_register (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(19) NULL,
	id_mega numeric(9) NULL,
	name_organization text NULL,
	summa numeric(38, 16) NULL,
	type_reg numeric(2) NULL,
	contract_date timestamp NULL,
	contract_num text NULL,
	payment_type text NULL,
	typecode numeric(3) NULL,
	code numeric(9) NULL,
	account text NULL,
	inn_organization text NULL,
	task_id numeric(38) NULL,
	status numeric(3) NULL,
	receive_date timestamp NULL,
	"version" numeric(9) NULL,
	vsp_number numeric(9) NULL,
	curr_operation_code text NULL,
	primary_file text NULL
)
DISTRIBUTED BY (task_id, id_mega);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_as_jupiter_pay_register_row.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_register_row (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_register_row (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(19) NULL,
	register_id numeric(19) NULL,
	order_num text NULL,
	account_num_dpc text NULL,
	summa numeric(38, 16) NULL,
	summa_dpc numeric(38, 16) NULL,
	result_code numeric(9) NULL,
	error_code numeric(9) NULL,
	osb_num numeric(4) NULL,
	vsp_num_dpc numeric(5) NULL,
	err_text text NULL,
	id_mega numeric(9) NULL
)
DISTRIBUTED BY (id_mega, register_id, order_num);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_as_jupiter_pay_registerlink.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_registerlink (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_registerlink (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(19) NULL,
	order_num text NULL,
	register_id numeric(19) NULL,
	execution_time text NULL,
	err_code numeric(10) NULL,
	err_text text NULL,
	osb_num numeric(9) NULL,
	targetcode numeric(2) NULL,
	id_mega numeric(9) NULL,
	order_id numeric(9) NULL,
	passingday timestamp NULL
)
DISTRIBUTED BY (register_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_as_jupiter_pay_task.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_task (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_as_jupiter_pay_task (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(38) NULL,
	agreementnumber text NULL,
	partyinn text NULL,
	partyname text NULL,
	totalsum numeric(18, 2) NULL,
	targetday timestamp NULL,
	loadtime timestamp NULL,
	id_mega numeric(9) NULL,
	starttime timestamp NULL,
	endtime timestamp NULL,
	purpose text NULL,
	typecode numeric(9) NULL
)
DISTRIBUTED BY (id, id_mega);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_custom_rb_epk__epk_lnk_host_id.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_custom_rb_epk__epk_lnk_host_id (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_custom_rb_epk__epk_lnk_host_id (
	epk_id int8 NULL,
	external_system text NULL,
	external_system_client_id text NULL,
	active_flag int2 NULL,
	centaur_flag text NULL,
	row_upd_dt timestamp NULL,
	row_actual_from text NULL,
	row_actual_to text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (external_system_client_id);


-- source: greenplum/scripts/stg/tables/stg_pxf_ft_master_hstg.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_ft_master_hstg (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_ft_master_hstg (
	epk_id int8 NULL,
	nsi_id text NULL,
	row_actual_from_dt date NULL,
	row_actual_to_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/stg_pxf_ft_sbercard_data.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_ft_sbercard_data (table)
create table s_grnplm_vd_rozn_ss_stg.stg_pxf_ft_sbercard_data(
 report_dt date,
 card_id bigint,
 child_epk_id bigint ,
 status text,
 isenabled boolean,
 orderedepkid text
)
WITH (
 APPENDONLY = TRUE,
 ORIENTATION = COLUMN,
 COMPRESSLEVEL = 5,
 compresstype=zstd
)
DISTRIBUTED BY (child_epk_id);


-- source: greenplum/scripts/stg/tables/stg_pxf_ft_sbercard_parent.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_ft_sbercard_parent (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_ft_sbercard_parent (
	report_dt date NULL,
	card_id int8 NULL,
	parent_epk_id int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (card_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_cl_bankreq.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_bankreq (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_bankreq (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(20) NULL,
	cli_id numeric(20) NULL,
	bank text NULL,
	ctrl numeric(20) NULL,
	line_num numeric(20) NULL,
	actid numeric(20) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (cli_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_cl_dogovors.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_dogovors (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_dogovors (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(20) NULL,
	br_id numeric(20) NULL,
	num text NULL,
	start_date timestamp NULL,
	end_date timestamp NULL,
	dog_num_new text NULL,
	unique_num text NULL,
	deposits_type text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (br_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_cl_fl.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_fl (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_fl (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_csn numeric(38) NULL,
	ctl_loading int8 NULL,
	id numeric(20) NULL,
	audit_status numeric(1) NULL,
	line_num numeric(20) NULL,
	actid numeric(20) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);
COMMENT ON TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_fl IS 'Таблица в рамках обновления маркера машиностроителя';


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_cl_ul.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_ul (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_cl_ul (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(20) NULL,
	ruinn text NULL,
	audit_status numeric(1) NULL,
	line_num numeric(20) NULL,
	actid numeric(20) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_ndg_contracts.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_ndg_contracts (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_ndg_contracts (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	contract_id numeric(20) NULL,
	contract_number text NULL,
	contract_status numeric(2) NULL,
	begin_date timestamp NULL,
	end_date timestamp NULL,
	contract_type text NULL,
	parent_contract_id numeric(20) NULL,
	process_type text NULL,
	contract_begin_date timestamp NULL,
	contract_end_date timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (parent_contract_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_pay_payment.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_payment (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_payment (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id_mega numeric(2) NULL,
	id numeric(38) NULL,
	task_id numeric(38) NULL,
	rc_account text NULL,
	valuedate timestamp NULL,
	purpose text NULL,
	agreementnumber text NULL,
	targetday timestamp NULL,
	confirmed numeric(1) NULL,
	ownedbranch numeric(9) NULL,
	passings_type numeric(9) NULL,
	totalsum numeric(38, 16) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (task_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_pay_register.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_register (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_register (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(19) NULL,
	id_mega numeric(9) NULL,
	name_organization text NULL,
	summa numeric(38, 16) NULL,
	type_reg numeric(2) NULL,
	contract_date timestamp NULL,
	contract_num text NULL,
	payment_type text NULL,
	typecode numeric(3) NULL,
	code numeric(9) NULL,
	account text NULL,
	inn_organization text NULL,
	task_id numeric(38) NULL,
	status numeric(3) NULL,
	receive_date timestamp NULL,
	"version" numeric(9) NULL,
	vsp_number numeric(9) NULL,
	curr_operation_code text NULL,
	primary_file text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (task_id, id_mega);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_pay_register_row.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_register_row (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_register_row (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(19) NULL,
	register_id numeric(19) NULL,
	order_num text NULL,
	account_num_dpc text NULL,
	summa numeric(38, 16) NULL,
	summa_dpc numeric(38, 16) NULL,
	result_code numeric(9) NULL,
	error_code numeric(9) NULL,
	osb_num numeric(4) NULL,
	vsp_num_dpc numeric(5) NULL,
	err_text text NULL,
	id_mega numeric(9) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (register_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_pay_registerlink.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_registerlink (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_registerlink (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(19) NULL,
	order_num text NULL,
	register_id numeric(19) NULL,
	execution_time text NULL,
	err_code numeric(10) NULL,
	err_text text NULL,
	osb_num numeric(9) NULL,
	targetcode numeric(2) NULL,
	id_mega numeric(9) NULL,
	order_id numeric(9) NULL,
	passingday timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (register_id, order_num, id_mega);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_jupiter_pay_task.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_task (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_jupiter_pay_task (
	ctl_action text NULL,
	ctl_validfrom timestamp NULL,
	ctl_loading int8 NULL,
	ctl_csn numeric(38) NULL,
	id numeric(38) NULL,
	agreementnumber text NULL,
	partyinn text NULL,
	partyname text NULL,
	totalsum numeric(18, 2) NULL,
	targetday timestamp NULL,
	loadtime timestamp NULL,
	id_mega numeric(9) NULL,
	starttime timestamp NULL,
	endtime timestamp NULL,
	purpose text NULL,
	typecode numeric(9) NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id, id_mega);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_pprb_private_option.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_pprb_private_option (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_pprb_private_option (
	source_name text NULL,
	owner_id int8 NULL,
	cancellation_date timestamp NULL,
	option_code text NULL,
	create_date timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (owner_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_pprb_private_package.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_pprb_private_package (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_pprb_private_package (
	source_name text NULL,
	owner_id int8 NULL,
	status text NULL,
	code text NULL,
	actual_privilege_level_code text NULL,
	start_date timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (owner_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_service_package_salary_check_monthly.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_service_package_salary_check_monthly (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_service_package_salary_check_monthly (
	epk_id int8 NULL,
	nsi_id int8 NULL,
	insert_ts date NULL,
	tb_id text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/stg_pxf_ui_balance_rko.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_ui_balance_rko (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_ui_balance_rko (
	epk_id int8 NULL,
	nsi_id int8 NULL,
	ctl_validfrom date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);

-- =============================================
-- Блок: CI03973911_chld_dep
-- Коммит: ec7d104e
-- Всего файлов: 13
-- =============================================;



-- source: greenplum/scripts/stg/tables/_old_stg_pxf_way4_custom_rb_card__card.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_way4_custom_rb_card__card (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_way4_custom_rb_card__card (
	agrmnt_w4_id numeric(18) NULL,
	card_w4_id numeric(18) NULL,
	card_client_w4_id numeric(18) NULL,
	card_prod_w4_id text NULL,
	card_main text NULL,
	card_active_flg int4 NULL,
	card_w4_status_id numeric(18) NULL,
	agrmnt_client_w4_id numeric(18) NULL,
	card_prod_w4_name text NULL,
	card_cat_cd text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (agrmnt_w4_id, agrmnt_client_w4_id);


-- source: greenplum/scripts/stg/tables/_old_stg_pxf_way4_custom_rb_card__card_agrmnt.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_pxf_way4_custom_rb_card__card_agrmnt (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_pxf_way4_custom_rb_card__card_agrmnt (
	agrmnt_w4_id numeric(18) NULL,
	agrmnt_nmb text NULL,
	agrmnt_acc_nmb text NULL,
	agrmnt_open_dt timestamp NULL,
	agrmnt_close_dt timestamp NULL,
	agrmnt_client_w4_id numeric(18) NULL,
	agrmnt_active_flag text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (agrmnt_w4_id, agrmnt_client_w4_id);


-- source: greenplum/scripts/stg/tables/_old_stg_ref_ucpclientdatachangeinitiator.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_ref_ucpclientdatachangeinitiator (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_ref_ucpclientdatachangeinitiator (
	code int8 NULL,
	description text NULL,
	id int8 NULL,
	"name" text NULL,
	objectid text NULL,
	partytype int8 NULL,
	recordid text NULL,
	secretname text NULL,
	startdate text NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/_old_stg_ref_ucpfrontendclientmarker.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_ref_ucpfrontendclientmarker (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_ref_ucpfrontendclientmarker (
	code int8 NULL,
	description text NULL,
	id int8 NULL,
	markergroup text NULL,
	markergroup_short_foreign_key text NULL,
	"name" text NULL,
	objectid text NULL,
	recordid text NULL,
	startdate text NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/_old_stg_repl_intcod_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_repl_intcod_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_repl_intcod_client (
	tb_cd varchar(64) NULL,
	id_mega numeric(9) NULL,
	epkid int8 NULL,
	untb int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (untb);


-- source: greenplum/scripts/stg/tables/_old_stg_retail_individual_deathdate.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_retail_individual_deathdate (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_retail_individual_deathdate (
	deathflag bool NULL,
	enddate text NULL,
	id int8 NULL,
	serviceattributes text NULL,
	startdate text NULL,
	updatedatetime text NULL,
	value text NULL,
	"version" int4 NULL,
	versionstartdate text NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY ("key");


-- source: greenplum/scripts/stg/tables/_old_stg_retail_individual_frontmarker.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_retail_individual_frontmarker (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_retail_individual_frontmarker (
	enddate text NULL,
	frontmarker text NULL,
	frontmarker_short_foreign_key text NULL,
	id int8 NULL,
	reliable bool NULL,
	sourcesystem text NULL,
	sourcesystem_short_foreign_key text NULL,
	startdate text NULL,
	updatedatetime text NULL,
	"version" int4 NULL,
	versionstartdate text NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY ("key");


-- source: greenplum/scripts/stg/tables/_old_stg_retail_individual_individual.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_retail_individual_individual (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_retail_individual_individual (
	deathdate text NULL,
	enddate text NULL,
	id int8 NULL,
	preferences text NULL,
	startdate text NULL,
	updatedatetime text NULL,
	"version" int4 NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY ("key");


-- source: greenplum/scripts/stg/tables/_old_stg_retail_individual_preferences.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_retail_individual_preferences (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_retail_individual_preferences (
	customeravailabilitytime text NULL,
	customeravailabilitytime_short_foreign_key text NULL,
	customertimezone text NULL,
	customertimezone_short_foreign_key text NULL,
	enddate text NULL,
	frontmarkers text NULL,
	id int8 NULL,
	startdate text NULL,
	updatedatetime text NULL,
	"version" int4 NULL,
	versionstartdate text NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY ("key");


-- source: greenplum/scripts/stg/tables/_old_stg_rprb_opfi_privateoption.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_rprb_opfi_privateoption (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_rprb_opfi_privateoption (
	epk_id int8 NULL,
	optioncode_cd varchar(64) NULL,
	cancellationdate_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zlib,
	compresslevel=9
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/_old_stg_sbol_oper.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_sbol_oper (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_sbol_oper (
	day_part date NULL,
	erib_id text NULL,
	epk_id int8 NULL,
	oper_rur_amt numeric(38, 15) NULL,
	oper_state_code text NULL,
	receiver_acct_type_cd text NULL,
	acct_type_cd text NULL,
	form_name text NULL,
	description text NULL,
	name_instance text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/_old_stg_sbp_qts_documents.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_sbp_qts_documents (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_sbp_qts_documents (
	opertm date NULL,
	sender_epk_id int8 NULL,
	operationtype text NULL,
	reciever_banksbp_bic text NULL,
	amounttransfer numeric(17, 2) NULL,
	sender_banksbp_bic text NULL,
	reciever_epk_id int8 NULL,
	sender_phone_number text NULL,
	reciever_phone_number text NULL,
	sender_person_name text NULL,
	reciever_person_name text NULL,
	statusnspk text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (sender_epk_id);


-- source: greenplum/scripts/stg/tables/stg_temp_child_sbercard_trx_month.sql
-- object: s_grnplm_vd_rozn_ss_stg.stg_temp_child_sbercard_trx_month (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.stg_temp_child_sbercard_trx_month (
	trx_month date NULL,
	card_txn_group_type_name varchar(500) NULL,
	local_amt numeric NULL,
	epk_id int8 NULL,
	card_dwh_id int8 NULL
)
DISTRIBUTED BY (trx_month, card_txn_group_type_name);

-- =============================================
-- Блок: CI07074673_cash_flow
-- Коммит: 50a7a391
-- Всего файлов: 57
-- =============================================;



-- source: greenplum/scripts/core/tables/svd_cxanalitics_kpe.sql
-- object: s_grnplm_vd_rozn_ss_core.svd_cxanalitics_kpe (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.svd_cxanalitics_kpe (
	load_dt timestamp NOT NULL,
	id_name varchar NULL,
	id_pokaz int8 NOT NULL,
	period_begin date NULL,
	period_end date NOT NULL,
	level_name varchar NOT NULL,
	level_value int4 NOT NULL,
	period_type varchar NOT NULL,
	fact float8 NULL,
	uploader_user varchar NOT NULL,
	ctl_loading_id_upload varchar NULL,
	dl_approve_date varchar NOT NULL,
	approver_user varchar NOT NULL,
	ctl_loading_id_approve varchar NULL,
	dl_create_date varchar NOT NULL,
	dl_file_id varchar NOT NULL,
	dl_filename varchar NOT NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (load_dt);
CREATE INDEX svd_cxanalitics_kpe_idx ON s_grnplm_vd_rozn_ss_core.svd_cxanalitics_kpe USING btree (dl_create_date, dl_file_id, dl_filename);


-- source: greenplum/scripts/stg/tables/_old_t_4_25_for_uat_test_to_del.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_4_25_for_uat_test_to_del (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_4_25_for_uat_test_to_del (
	account_num_dpc text NULL,
	amount numeric(38, 16) NULL,
	contract_date timestamp(6) NULL,
	contract_num text NULL,
	epk_id int8 NULL,
	id_mega numeric(9) NULL,
	inn_organization text NULL,
	insert_ts timestamp(6) NULL,
	name_organization text NULL,
	osb_num numeric(9) NULL,
	payment_system_type varchar(100) NULL,
	payment_type_case int4 NULL,
	payment_type_code varchar(50) NULL,
	payment_type_name text NULL,
	purpose text NULL,
	"source" int4 NULL,
	source_name text NULL,
	targetday timestamp(6) NULL,
	task_id numeric(38) NULL,
	type_reg numeric(2) NULL,
	vsp_num_dpc numeric(5) NULL
)
DISTRIBUTED BY (account_num_dpc);


-- source: greenplum/scripts/core/tables/t_bi_employees_profile_detail.sql
-- object: s_grnplm_vd_rozn_ss_core.t_bi_employees_profile_detail (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_bi_employees_profile_detail (
	report_dt date NULL,
	i_pernr int4 NULL,
	worker_id text NULL,
	epk_id int8 NULL,
	rn_worker int8 NULL,
	is_parental_leave int4 NULL,
	staff_group text NULL,
	per_grade_num int4 NULL,
	pos_id int4 NULL,
	cnt int8 NULL,
	sber_los_ym text NULL,
	sber_los_days int4 NULL,
	sd_sbrf_employee_nflag int4 NULL,
	dep_payroll_client_nflag int4 NULL,
	segm_general text NULL,
	aum_amt numeric(18, 4) NULL,
	nflag_act_db_sbercard int4 NULL,
	nflag_db_sbercard int4 NULL,
	min_pos_start_date date NULL,
	nflag_first_payroll int4 NULL,
	nflag_hire_period int4 NULL,
	nflag_zp_client int4 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/t_core_business_showcase_final.sql
-- object: s_grnplm_vd_rozn_ss_core.t_business_showcase_final (table)
create table s_grnplm_vd_rozn_ss_core.t_business_showcase_final (
    total_count bigint,
    count_success bigint,
    period_date date,
    par_date text,
    status text,
    channel text,
    registration_type text,
    success_flag integer
)
with (appendonly=true, orientation=column, compresstype=zstd, compresslevel=3)
distributed by (period_date)
-- partition by range (period_date) (
--     start (date '2025-01-01') end (date '2025-09-01') every (interval '1 month'),
--     default partition default_partition
-- )
;


-- source: greenplum/scripts/core/tables/t_core_foreign_card_mart.sql
-- object: s_grnplm_vd_rozn_ss_core.t_core_foreign_card_mart (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_core_foreign_card_mart (
	report_dt date NULL,
	segment_new text NULL,
	"Гражданство" text NULL,
	cla_all_active_1m_nflag int4 NULL,
	cla_full_active_nflag int4 NULL,
	sd_dead_nflag int4 NULL,
	dep_payroll_client_nflag int4 NULL,
	new_client_flag int4 NULL,
	new_card_client int4 NULL,
	"Реактивация" int4 NULL,
	nzd int8 NULL,
	momentum int8 NULL,
	cntclt int8 NULL,
	"Открытых карт всего на эту дату" int8 NULL,
	"Открыто в этом месяце" int8 NULL,
	"Выпущенных карт всего на эту дату" int8 NULL,
	"Выпущено в этом месяце" int8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3,
	orientation=column
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/core/tables/t_core_foreign_card_prep.sql
-- object: s_grnplm_vd_rozn_ss_core.t_core_foreign_card_prep (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_core_foreign_card_prep (
	report_dt date NULL,
	epk_id int8 NULL,
	"Сегмент в текущем месяце" int4 NULL,
	"Сегмент в прошлом месяце" int4 NULL,
	active_cur int4 NULL,
	active_last int4 NULL,
	migr text NULL,
	migr_sign int4 NULL,
	row_hash text NULL,
	created_dt timestamp NULL DEFAULT now(),
	"version" int4 NULL DEFAULT 1,
	is_active_version bool NULL DEFAULT true
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3,
	orientation=column
)
DISTRIBUTED BY (report_dt, epk_id);


-- source: greenplum/scripts/core/tables/t_core_mart_test_sigma_alpha_vitrina.sql
-- object: s_grnplm_vd_rozn_ss_core.t_core_mart_test_sigma_alpha_vitrina (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_core_mart_test_sigma_alpha_vitrina (
	"ID кейса" text NULL,
	"Имя кейса" text NULL,
	"Вид тестирования" text NULL,
	"Автоматизирован" text NULL,
	"Статус" text NULL,
	"Приоритет" text NULL,
	"Regression" text NULL,
	"Регресс" text NULL,
	"Крит.Регресс" text NULL,
	"Флаг reg" text NULL,
	"Флаг auto" text NULL,
	"Флаг Крит.Регресс" text NULL,
	"Последняя дата запуска" timestamp NULL,
	"Дата запуска" timestamp NULL,
	"Месяц запуска" date NULL,
	"Дата обновления" date NULL,
	"Дата создания" date NULL,
	"Месяц обновления" date NULL,
	"Трайб" text NULL,
	"Кластер" text NULL,
	"Команда" text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY ("ID кейса");


-- source: greenplum/scripts/core/tables/t_cx_package_det.sql
-- object: s_grnplm_vd_rozn_ss_core.t_cx_package_det (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_cx_package_det (
	id text NULL,
	epk_id int8 NULL,
	tp_connection_dt date NULL,
	row_actual_to_dt date NULL,
	tp_offer_name text NULL,
	tp_offer_dt date NULL,
	code_pu text NULL,
	tp_kind_name text NULL,
	report_dt date NULL,
	report_dt_week date NULL,
	status_date date NULL,
	level_pu text NULL,
	prev_level text NULL,
	change_channel_code text NULL,
	campaign_num text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/t_cx_package_navi.sql
-- object: s_grnplm_vd_rozn_ss_core.t_cx_package_navi (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_cx_package_navi (
	report_dt date NULL,
	bundle_name text NULL,
	"period" text NULL,
	fact numeric NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (bundle_name);


-- source: greenplum/scripts/core/tables/t_digital_traces.sql
-- object: s_grnplm_vd_rozn_ss_core.t_digital_traces (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_digital_traces (
	"Flg_uko_fp_efs" int4 NULL,
	"Pos_id" int4 NULL,
	"Employee_id" int4 NULL,
	"Tribe_large" text NULL,
	"Team_type_name" text NULL,
	"Team_name_full" text NULL,
	"Team_group_type_name" text NULL,
	"Role_team_name" text NULL,
	"Fblock_oss_tribe_name" text NULL,
	"Cluster_large" text NULL,
	"Lvl_06_org_name" text NULL,
	"Lvl_05_org_name" text NULL,
	"Lvl_04_org_name" text NULL,
	"Lvl_03_org_name" text NULL,
	"Lvl_02_org_name" text NULL,
	"Lvl_01_org_name" text NULL,
	"Type_prof_name" text NULL,
	"Profession_name" text NULL,
	"Town" text NULL,
	"Avg_duration" numeric NULL,
	"Cnt_trace" numeric NULL,
	"Expert_area" varchar NULL,
	"Second_role" varchar NULL,
	"Main_role" varchar NULL,
	"Role_trace" varchar NULL,
	"Name_as" varchar NULL,
	"Name_ke" varchar NULL,
	"Type_cmt" varchar NULL,
	"Task_key" varchar NULL,
	"Lng" varchar NULL,
	"Source_trace" varchar NULL,
	"Report_date" date NULL,
	"Pshe" numeric NULL,
	"Vac_cnt" numeric NULL,
	"Busy_cnt" numeric NULL,
	"Pos_cnt" numeric NULL,
	"Fact_cnt" numeric NULL,
	"Pos_pct" numeric NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY ("Pos_id");


-- source: greenplum/scripts/core/tables/t_dm_client_orgstructure.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dm_client_orgstructure (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_dm_client_orgstructure (
	report_dt date NULL,
	epk_id int8 NULL,
	cla_full_active_nflag int4 NULL,
	sd_dead_nflag int4 NULL,
	gosb_id int4 NULL,
	tb_id int4 NULL,
	address_vsp text NULL,
	gosb_name text NULL,
	tb_name text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=2,
	orientation=column
)
DISTRIBUTED BY (epk_id)
PARTITION BY RANGE(report_dt) 
          (
          START ('2023-01-31'::date) END ('2027-12-31'::date) EVERY ('1 mon'::interval) WITH (appendonly='true', compresstype=zstd, compresslevel='2', orientation='column') 
                    COLUMN report_dt ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN epk_id ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN cla_full_active_nflag ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN sd_dead_nflag ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN gosb_id ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN tb_id ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN address_vsp ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN gosb_name ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768) 
                    COLUMN tb_name ENCODING (compresstype=zstd, compresslevel=2, blocksize=32768)
          );


-- source: greenplum/scripts/core/tables/t_dm_initiative_major_cx.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dm_initiative_major_cx (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_dm_initiative_major_cx (
	insert_dt timestamp,
	initiative text,
	type_issue text,
	issuestatus text,
	summary text,
	description text,
	created text,
	resolutiondate text,
	division_initiator text,
	division_executor text,
	metric_prod1 text,
	metric_prod1_pln text,
	cat_metric text,
	metric_prod1_fct text,
	delta_metric_prod1_pln text,
	start_implement text,
	initiative_coordinator text,
	respons_implement text,
	expenses_opex text,
	reach text,
	income_value text,
	dt_inst_prom text,
	label text,
	now_status text
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (initiative);


-- source: greenplum/scripts/core/tables/t_dm_observability_dash_cx.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dm_observability_dash_cx (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_dm_observability_dash_cx (
	insert_dt timestamp,
	lvl_0 text,
	lvl_1 text,
	lvl_2 text,
	lvl_3 text,
	lvl_4 text,
	lvl_5 text,
	lvl_6 text,
	lvl_7 text,
	lvl_8 text,
	lvl_9 text,
	lvl_10 text,
	lvl_11 text,
	lvl_12 text,
	lvl_13 text,
	lvl_14 text,
	lvl_15 text,
	lvl_16 text,
	lvl_17 text,
	issuetype text,
	dt_inst_prom text,
	summary text,
	status text,
	assignee text,
	issue text,
	fix_version text,
	label text,
	division_executor text,
	epic_name text,
	division_initiator text,
	description text,
	reporter text,
	begin_dt text,
	duedate date,
	pln_start timestamp,
	pln_end timestamp,
	rsp_implm text
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (issue);


-- source: greenplum/scripts/core/tables/t_dm_outerloop.sql
-- object: s_grnplm_vd_rozn_ss_core.t_dm_outerloop (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_dm_outerloop (
	id_pokaz int4 NULL,
	pokaz_name text NULL,
	level_1 text NULL,
	level_2 text NULL,
	level_3 text NULL,
	level_4 text NULL,
	level_5 text NULL,
	level_6 text NULL,
	level_7 text NULL,
	level_8 text NULL,
	level_9 text NULL,
	level_10 text NULL,
	period_type text NULL,
	period_begin date NULL,
	period_end date NULL,
	val numeric NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/t_ecosys_clients_cx_day.sql
-- object: s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_day (table)
create table s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_day (
    epk_id bigint,
    day_dt date,
    serv_name_samokat int2,
    serv_name_kuper int2,
    serv_name_megamarket int2,
    serv_name_zvuk int2,
    serv_name_okko int2,
    serv_name_citydrive int2,
    serv_name_mobile int2,
    serv_name_afisha int2,
    serv_name_zdorovie int2,
    serv_name_eapteka int2,
    serv_name_device int2,
    serv_name_domclick int2,
    serv_name_sberauto int2,
    serv_name_rabotaru int2,
    serv_name_sberklass int2,
    serv_name_algoritmika int2,
    serv_name_foxford int2,
    serv_name_netologia int2,
    serv_name_doublegis int2,
    serv_name_otello int2,
    serv_num int4,
    prime_group text,
    package_detail text,
    segment_name text,
    load_dttm timestamp
)
with (appendonly = true, compresstype = zstd, compresslevel = 3, orientation = column )
	distributed by (epk_id)
partition by range (day_dt)
(
    start (date '2024-01-01') inclusive
    end (date '2027-01-01') exclusive
    every (interval '1 day')
);

alter table s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_day add default partition extra;


-- source: greenplum/scripts/core/tables/t_ecosys_clients_cx_month.sql
-- object: s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_month (table)
create table s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_month (
    epk_id bigint,
    month_dt date,
    serv_churn_rate text,
    serv_name_samokat int2,
    serv_name_kuper int2,
    serv_name_megamarket int2,
    serv_name_zvuk int2,
    serv_name_okko int2,
    serv_name_citydrive int2,
    serv_name_mobile int2,
    serv_name_afisha int2,
    serv_name_zdorovie int2,
    serv_name_eapteka int2,
    serv_name_device int2,
    serv_name_domclick int2,
    serv_name_sberauto int2,
    serv_name_rabotaru int2,
    serv_name_sberklass int2,
    serv_name_algoritmika int2,
    serv_name_foxford int2,
    serv_name_netologia int2,
    serv_name_doublegis int2,
    serv_name_otello int2,
    serv_num int4,
    prime_group text,
    package_detail text,
    segment_name text,
    load_dttm timestamp
)with (appendonly = true, compresstype = zstd, compresslevel = 3, orientation = column )
distributed by (epk_id)
partition by range (month_dt)
	(
	start (date '2024-01-01') inclusive
		end (date '2027-01-01') exclusive
		every (interval '1 month')
	);

alter table s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_month add default partition extra;


-- source: greenplum/scripts/core/tables/t_employees_profile_aggr.sql
-- object: s_grnplm_vd_rozn_ss_core.t_employees_profile_aggr (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_employees_profile_aggr (
	report_dt date NULL,
	dep_payroll_client_nflag int4 NULL,
	is_parental_leave int4 NULL,
	staff_group text NULL,
	per_grade_num int4 NULL,
	lvl_01_org_name text NULL,
	lvl_02_org_name text NULL,
	lvl_03_org_name text NULL,
	major_trx int4 NULL,
	nflag_zp_other_bank int4 NULL,
	nflag_uniq int4 NULL,
	out_m2m_bucket text NULL,
	segm_general varchar(32) NULL,
	nflag_first_payroll int4 NULL,
	nflag_hire_period int4 NULL,
	cnt_db_sbercard int8 NULL,
	cnt_act_db_sbercard int8 NULL,
	sum_in_payroll_amt numeric(38, 2) NULL,
	sum_med_in_payroll_amt float8 NULL,
	sum_out_total_cash_amt numeric(38, 2) NULL,
	sum_out_m2m numeric(38, 2) NULL,
	cnt_client int8 NULL,
	cnt_dst_client_dt int8 NULL,
	sum_profit_all_products numeric(38, 2) NULL,
	sum_aum_amt numeric(38, 2) NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/t_jira_lead_metric_dm_alpha.sql
-- object: s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_dm_alpha (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_dm_alpha (
    release_id text,
    release_issue text,
    release_num bigint,
    release_summ text,
    link_id text,
    link_issue text,
    link_issuenum bigint,
    story_point text,
    reporter text,
    issuetype text,
    summary text,
    description text,
    created timestamp,
    updated timestamp,
    resolutiondate timestamp,
    status text,
    assignee text,
    dt_start timestamp,
    dt_end timestamp,
    hours_spent float8,
    team_id bigint,
    team_name_full text,
    cluster_large text,
    tribe_large text,
    fblock_oss_name text,
    lvl_03_org_name text,
    lvl_04_org_name text,
    team_type_name text,
    sprint_id text,
    sprint_name text,
    sprint_start_date timestamp,
    sprint_end_date timestamp,
    add_sprint_after_start integer
)
WITH (
appendonly=true,
compresstype=zstd,
compresslevel=2,
orientation=column
)
distributed by (link_issue);


-- source: greenplum/scripts/core/tables/t_jira_lead_metric_dm_sigma.sql
-- object: s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_dm_sigma (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_dm_sigma (
    release_id text,
    release_issue text,
    release_num bigint,
    release_summ text,
    link_id text,
    link_issue text,
    link_issuenum bigint,
    story_point text,
    reporter text,
    issuetype text,
    summary text,
    description text,
    created timestamp,
    updated timestamp,
    resolutiondate timestamp,
    status text,
    assignee text,
    dt_start timestamp,
    dt_end timestamp,
    hours_spent float8,
    team_id bigint,
    team_name_full text,
    cluster_large text,
    tribe_large text,
    fblock_oss_name text,
    lvl_03_org_name text,
    lvl_04_org_name text,
    team_type_name text,
    sprint_id text,
    sprint_name text,
    sprint_start_date timestamp,
    sprint_end_date timestamp,
    add_sprint_after_start integer
)
WITH (
appendonly=true,
compresstype=zstd,
compresslevel=2,
orientation=column
)
distributed by (link_issue);


-- source: greenplum/scripts/core/tables/t_jira_lead_metric_task_hist_alpha.sql
-- object: s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_task_hist_alpha (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_task_hist_alpha (
    id text,
    release_issue text,
    release_num bigint,
    release_sum text,
    source text,
    issue text,
    issuenum bigint,
    reporter text,
    issuetype text,
    summary text,
    description text,
    issuestatus bigint,
    created timestamp,
    updated timestamp,
    resolutiondate timestamp,
    status text,
    assignee text,
    dt_start timestamp,
    dt_end timestamp,
    hours_spent float8
)
WITH (
appendonly=true,
compresstype=zstd,
compresslevel=2,
orientation=column
)
distributed by (issue);


-- source: greenplum/scripts/core/tables/t_jira_lead_metric_task_hist_sigma.sql
-- object: s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_task_hist_sigma (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_task_hist_sigma (
    id text,
    release_issue text,
    release_num bigint,
    release_sum text,
    source text,
    issue text,
    issuenum bigint,
    reporter text,
    issuetype text,
    summary text,
    description text,
    issuestatus bigint,
    created timestamp,
    updated timestamp,
    resolutiondate timestamp,
    status text,
    assignee text,
    dt_start timestamp,
    dt_end timestamp,
    hours_spent float8
)
WITH (
appendonly=true,
compresstype=zstd,
compresslevel=2,
orientation=column
)
distributed by (issue);


-- source: greenplum/scripts/core/tables/t_jira_lead_metric_task_link_alpha.sql
-- object: s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_task_link_alpha (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_task_link_alpha (
    id text,
    release_issue text,
    release_num bigint,
    release_sum text,
    source text,
    issue text,
    issuenum bigint,
    reporter text,
    assignee text,
    issuetype text,
    summary text,
    description text,
    issuestatus bigint,
    created timestamp,
    updated timestamp,
    resolutiondate timestamp
)
WITH (
appendonly=true,
compresstype=zstd,
compresslevel=2,
orientation=column
)
distributed by (issue);


-- source: greenplum/scripts/core/tables/t_jira_lead_metric_task_link_sigma.sql
-- object: s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_task_link_sigma (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_task_link_sigma (
    id text,
    release_issue text,
    release_num bigint,
    release_sum text,
    source text,
    issue text,
    issuenum bigint,
    reporter text,
    assignee text,
    issuetype text,
    summary text,
    description text,
    issuestatus bigint,
    created timestamp,
    updated timestamp,
    resolutiondate timestamp
)
WITH (
appendonly=true,
compresstype=zstd,
compresslevel=2,
orientation=column
)
distributed by (issue);


-- source: greenplum/scripts/core/tables/t_new_mill_pens.sql
-- object: s_grnplm_vd_rozn_ss_core.t_new_mill_pens (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_new_mill_pens (
	epk_id int8 NULL,
	first_pay date NULL,
	ins_date timestamp NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/t_pao_matrix_program.sql
-- object: s_grnplm_vd_rozn_ss_core.t_pao_matrix_program (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_pao_matrix_program (
	report_dt date NULL,
	assignmentstatus text NULL,
	questionnumber int4 NULL,
	questionname text NULL,
	answervariantnumber text NULL,
	answervariant text NULL,
	is_parental_leave int4 NULL,
	staff_group text NULL,
	per_grade_num int4 NULL,
	lvl_01_org_name text NULL,
	lvl_02_org_name text NULL,
	lvl_03_org_name text NULL,
	segm_general varchar(32) NULL,
	cnt int8 NULL,
	cnt_client int8 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/core/tables/t_payroll_inn_category.sql
-- object: s_grnplm_vd_rozn_ss_core.t_payroll_inn_category (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_payroll_inn_category (
	payer_tax_cd varchar(64) NOT NULL,
	category_cd varchar(64) NOT NULL,
	prolongation_only_flg bool NOT NULL,
	comment_txt text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (payer_tax_cd);


-- source: greenplum/scripts/core/tables/t_pens_channel.sql
-- object: s_grnplm_vd_rozn_ss_core.t_pens_channel (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_pens_channel (
	epk_id int8 NULL,
	appl_mnth date NULL,
	appl_mnth_3m date NULL,
	channel text NULL,
	priority int4 NULL
)
WITH (
appendonly=true,
orientation=column,
compresstype=zstd,
compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/t_pens_payment.sql
-- object: s_grnplm_vd_rozn_ss_core.t_pens_payment (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_pens_payment (
	targetday date NULL,
	epk_id int8 NULL,
	pens_type text NULL,
	tb int4 NULL,
	gosb varchar(8) NULL,
	amount numeric(38, 18) NULL,
	dead_flag int8 NULL,
	churn int8 NULL,
	inflow int8 NULL,
	seg_age text NULL,
	gender_cd text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=2
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/t_prep_outerloop_delta.sql
-- object: s_grnplm_vd_rozn_ss_core.t_prep_outerloop_delta (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_prep_outerloop_delta (
	id int8 NULL,
	pkey text NULL,
	issuenum int8 NULL,
	issuetype text NULL,
	pname text NULL,
	created timestamp NULL,
	start_dt_story timestamp NULL,
	updated timestamp NULL,
	resolutiondate timestamp NULL,
	story_points numeric NULL,
	date_from_sec timestamp NULL,
	date_change_sec timestamp NULL,
	time_in_status float8 NULL,
	time_in_status_new float8 NULL,
	from_status text NULL,
	typestatus text NULL,
	typestatus_new text NULL,
	to_status text NULL,
	time_to_resolve float8 NULL,
	time_to_resolve_new float8 NULL,
	team_name text NULL,
	cluster_large text NULL,
	tribe_large text NULL,
	jira_domain text NULL,
	team_type_name text NULL,
	block_time float8 NULL,
	non_blocked_time float8 NULL,
	block_time_new float8 NULL,
	non_blocked_time_new float8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/core/tables/t_prep_outerloop_sigma.sql
-- object: s_grnplm_vd_rozn_ss_core.t_prep_outerloop_sigma (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_prep_outerloop_sigma (
	id int8 NULL,
	pkey text NULL,
	issuenum int8 NULL,
	issuetype text NULL,
	pname text NULL,
	created timestamp NULL,
	start_dt_story timestamp NULL,
	updated timestamp NULL,
	resolutiondate timestamp NULL,
	story_points numeric NULL,
	date_from_sec timestamp NULL,
	date_change_sec timestamp NULL,
	time_in_status float8 NULL,
	time_in_status_new float8 NULL,
	from_status text NULL,
	typestatus text NULL,
	typestatus_new text NULL,
	to_status text NULL,
	time_to_resolve float8 NULL,
	time_to_resolve_new float8 NULL,
	team_name text NULL,
	cluster_large text NULL,
	tribe_large text NULL,
	jira_domain text NULL,
	team_type_name text NULL,
	block_time float8 NULL,
	non_blocked_time float8 NULL,
	block_time_new float8 NULL,
	non_blocked_time_new float8 NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/core/tables/t_rgs_holding.sql
-- object: s_grnplm_vd_rozn_ss_core.t_rgs_holding (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_rgs_holding (
	payer_tax_cd varchar(64) NULL,
	start_dttm timestamp NULL,
	end_dttm timestamp NULL,
	se_flag bool NULL,
	vhl_flag bool NULL,
	vhl_old_flag bool NULL,
	holding_nm text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (payer_tax_cd);


-- source: greenplum/scripts/stg/tables/t_scd_tariff_plan_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_scd_tariff_plan_union (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_scd_tariff_plan_union (
	row_actual_to_dt text NULL,
	source_system text NULL,
	epk_id int8 NULL,
	pprb_id text NULL,
	tp_kind_cd text NULL,
	tp_kind_name text NULL,
	status text NULL,
	close_reason_cd text NULL,
	status_reason text NULL,
	tp_connection_dt timestamp NULL,
	row_actual_to_dt_precalculated timestamp NULL,
	fact_end_date timestamp NULL,
	tp_vsp_cd numeric(9) NULL,
	tp_tb_cd numeric(9) NULL,
	tp_osb_cd numeric(9) NULL,
	tp_division_dk text NULL,
	vsp_start_id text NULL,
	operator_name text NULL,
	clerk_start_id numeric(9) NULL,
	start_channel text NULL,
	debtcash numeric(28, 2) NULL,
	last_debtday timestamp NULL,
	tp_offer_end_dt timestamp NULL,
	tp_offer_duration_mnths float8 NULL,
	tp_offer_id text NULL,
	tp_offer_name text NULL,
	row_actual_from_dt text NULL,
	isactual int4 NULL,
	row_hash text NULL,
	main_linked_product_id text NULL,
	product_num text NULL,
	campaign_type_code text NULL,
	campaign_period_end_dttm timestamp NULL,
	rolling_subscription_status numeric(1) NULL,
	next_pay_date timestamp NULL,
	block_dt timestamp NULL,
	grace_period_end_dt timestamp NULL,
	last_prolong_dt timestamp NULL,
	pay_day_cnt int4 NULL,
	payer_sid int8 NULL,
	time_zone_txt text NULL,
	description_txt text NULL,
	current_payment_dt timestamp NULL,
	for_pay_commission_flag bool NULL,
	mismatch_period_cnt int4 NULL,
	version_package_ord int4 NULL,
	sys_lastchange_package_dttm timestamp NULL,
	device_type_code text NULL,
	dependant_history_sid text NULL,
	dependant_load_task_sid text NULL,
	package_campaign_history_sid text NULL,
	rquid_sid text NULL,
	campaign_num text NULL,
	init_system_sid text NULL,
	init_subsystem_sid text NULL,
	calculated_privilege_level_code text NULL,
	service_code text NULL,
	contract_num text NULL,
	device_code text NULL,
	status_code text NULL,
	comment_txt text NULL,
	repeat_cnt int4 NULL,
	commission_invoice_sid text NULL,
	service_beneficiary_epk_id int8 NULL,
	private_service_package_history_sid text NULL,
	service_start_dttm timestamp NULL,
	status_dttm timestamp NULL,
	version_history_ord int4 NULL,
	sys_lastchange_package_history_dttm timestamp NULL,
	change_channel_code text NULL,
	application_dttm timestamp NULL,
	privilege_refresh_dt timestamp NULL,
	fixed_privilege_level_code text NULL,
	privilege_status_reason_txt text NULL,
	previous_owner_sid int8 NULL,
	settlement_dt timestamp NULL,
	tariff_plan_sid text NULL,
	actual_privilege_category_code text NULL,
	fixed_privilege_category_code text NULL,
	price_rub_amt numeric(10, 2) NULL,
	actual_privilege_level_code text NULL,
	application_id text NULL,
	pty_cod_id text NULL,
	untb_id numeric(9) NULL,
	"instance" text NULL,
	ctl_loading int4 NULL,
	ctl_validfrom timestamp NULL,
	ctl_action text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/_old_t_ss_marker_old_dep_agrmnt_list.sql
-- object: s_grnplm_vd_rozn_ss_core.t_ss_marker_old_dep_agrmnt_list (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.t_ss_marker_old_dep_agrmnt_list (
	dep_agrmnt_dk text NULL,
	start_dt date NULL,
	end_dt date NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (dep_agrmnt_dk);


-- source: greenplum/scripts/stg/tables/t_stg_agr_bal_prod.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_agr_bal_prod (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_agr_bal_prod (
	prod_type text NULL,
	host_agr_trade_id int8 NULL,
	host_coa_id int8 NULL,
	lst_month_report_dt date NULL,
	crncy_iso_cd text NULL,
	balance_rub_amt numeric NULL,
	cash_flow_rub_amt numeric NULL,
	market_flow_rub_amt numeric NULL,
	report_dt date NULL
)
DISTRIBUTED BY (report_dt);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_custom_field_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_alpha (
         archived	text,
         category	text,
         description	text,
         id	text,
         index	text,
         name	text,
         project_id	text,
         required	text,
         type	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_custom_field_option_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_option_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_option_alpha (
         archived	text,
         custom_field_id	text,
         id	text,
         index	text,
         name	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_custom_field_option_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_option_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_option_sigma (
         archived	text,
         custom_field_id	text,
         id	text,
         index	text,
         name	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_custom_field_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_sigma (
         archived	text,
         category	text,
         description	text,
         id	text,
         index	text,
         name	text,
         project_id	text,
         required	text,
         type	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_custom_field_value_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_value_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_value_alpha (
         boolean_value	text,
         custom_field_id	text,
         date_value	text,
         decimal_value	text,
         id	text,
         int_value	text,
         step_id	text,
         string_value	text,
         test_case_id	text,
         test_run_id	text,
         test_script_result_id	text,
         test_set_id	text,
         test_result_id	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_custom_field_value_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_value_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_value_sigma (
         boolean_value	text,
         custom_field_id	text,
         date_value	text,
         decimal_value	text,
         id	text,
         int_value	text,
         step_id	text,
         string_value	text,
         test_case_id	text,
         test_run_id	text,
         test_script_result_id	text,
         test_set_id	text,
         test_result_id	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_result_status_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_result_status_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_result_status_alpha (
         "color"	text,
         "default"	text,
         "description"	text,
         "group"	text,
         "i18n_key"	text,
         "icon_class"	text,
         "id"	text,
         "index"	text,
         "is_archived"	text,
         "name"	text,
         "project_id"	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by ("id");


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_result_status_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_result_status_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_result_status_sigma (
         "color"	text,
         "default"	text,
         "description"	text,
         "group"	text,
         "i18n_key"	text,
         "icon_class"	text,
         "id"	text,
         "index"	text,
         "is_archived"	text,
         "name"	text,
         "project_id"	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by ("id");


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_test_case_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_case_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_case_alpha (
         archived	text,
         average_time	text,
         component_id	text,
         created_by	text,
         created_on	text,
         estimated_time	text,
         folder_id	text,
         id	text,
         key	text,
         last_test_result_status_id	text,
         latest_version	text,
         major_version	text,
         name	text,
         objective	text,
         owner	text,
         precondition	text,
         priority_id	text,
         project_id	text,
         status_id	text,
         test_script_id	text,
         test_script_type	text,
         updated_by	text,
         updated_on	text,
         param_type	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_test_case_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_case_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_case_sigma (
         archived	text,
         average_time	text,
         component_id	text,
         created_by	text,
         created_on	text,
         estimated_time	text,
         folder_id	text,
         id	text,
         key	text,
         last_test_result_status_id	text,
         latest_version	text,
         major_version	text,
         name	text,
         objective	text,
         owner	text,
         precondition	text,
         priority_id	text,
         project_id	text,
         status_id	text,
         test_script_id	text,
         test_script_type	text,
         updated_by	text,
         updated_on	text,
         param_type	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_test_result_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_result_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_result_alpha (
         automated	text,
         comment	text,
         created_by	text,
         created_on	text,
         environment_id	text,
         estimated_time	text,
         execution_date	text,
         execution_time	text,
         id	text,
         index	text,
         last_test_result	text,
         test_case_id	text,
         test_result_status_id	text,
         test_run_id	text,
         test_run_item_id	text,
         updated_by	text,
         updated_on	text,
         user_key	text,
         planned_start_date	text,
         jira_version_id	text,
         key	text,
         planned_end_date	text,
         actual_start_date	text,
         assigned_to	text,
         sprint_id	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_ao_4d28dd_test_result_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_result_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_result_sigma (
         automated	text,
         comment	text,
         created_by	text,
         created_on	text,
         environment_id	text,
         estimated_time	text,
         execution_date	text,
         execution_time	text,
         id	text,
         index	text,
         last_test_result	text,
         test_case_id	text,
         test_result_status_id	text,
         test_run_id	text,
         test_run_item_id	text,
         updated_by	text,
         updated_on	text,
         user_key	text,
         planned_start_date	text,
         jira_version_id	text,
         key	text,
         planned_end_date	text,
         actual_start_date	text,
         assigned_to	text,
         sprint_id	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_ao_60db71_sprint_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_60db71_sprint_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_60db71_sprint_alpha (
         closed	text,
         complete_date	text,
         end_date	text,
         id	text,
         "name"	text,
         rapid_view_id	text,
         started	text,
         start_date	text,
         "sequence"	text,
         ctl_action	text,
         ctl_loading	bigint,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_ao_60db71_sprint_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ao_60db71_sprint_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_ao_60db71_sprint_sigma (
         closed	text,
         complete_date	text,
         end_date	text,
         id	text,
         "name"	text,
         rapid_view_id	text,
         started	text,
         start_date	text,
         "sequence"	text,
         ctl_action	text,
         ctl_loading	bigint,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_app_user.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_app_user (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_app_user (
	id numeric NULL,
	user_key text NULL,
	lower_user_name text NULL,
	ctl_validfrom timestamp NULL,
	ctl_action text NULL,
	ctl_loading int8 NULL,
	ctl_filename text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/t_stg_app_user_jira_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_app_user_jira_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_app_user_jira_alpha (
         id	numeric,
         user_key	text,
         lower_user_name	text,
         ctl_validfrom	timestamp,
         ctl_action	text,
         ctl_loading	int8,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed randomly;


-- source: greenplum/scripts/stg/tables/t_stg_bo_je_details_h.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_bo_je_details_h (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_bo_je_details_h (
	report_dt date NULL,
	epk_id int8 NULL,
	agrmnt_id int8 NULL,
	trans_type int4 NULL,
	currency varchar NULL,
	amount_lcl numeric(38) NULL
)
DISTRIBUTED BY (agrmnt_id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_changegroup_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_changegroup_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_changegroup_alpha (
         id	text,
         issueid	text,
         author	text,
         created	text,
         ctl_action	text,
         ctl_loading	int8,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_changegroup_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_changegroup_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_changegroup_sigma (
         id		text,
         issueid		text,
         author		text,
         created		text,
         ctl_action		text,
         ctl_loading		int8,
         ctl_validfrom		timestamp,
         ctl_filename		text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_changeitem_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_changeitem_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_changeitem_alpha (
         id	text,
         groupid	text,
         fieldtype	text,
         field	text,
         oldvalue	text,
         oldstring	text,
         newvalue	text,
         newstring	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_changeitem_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_changeitem_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_changeitem_sigma (
    id	text,
    groupid	text,
    fieldtype	text,
    field	text,
    oldvalue	text,
    oldstring	text,
    newvalue	text,
    newstring	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_checkrestrictionsevent.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_checkrestrictionsevent (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_checkrestrictionsevent (
	createdate text NULL,
	id text NULL,
	messageid text NULL,
	process text NULL,
	process_short_foreign_key text NULL,
	sourceid text NULL,
	transactionid text NULL,
	ucpid int8 NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_checkrestrictionsprocess.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_checkrestrictionsprocess (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_checkrestrictionsprocess (
	createdate text NULL,
	enddate text NULL,
	errorcode text NULL,
	errormessage text NULL,
	id text NULL,
	outcome text NULL,
	processinstanceid text NULL,
	status text NULL,
	taxidfound bool NULL,
	taxservicerejectionreasoncode text NULL,
	transactionid text NULL,
	ucpid int8 NULL,
	updatedate text NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_cirelationsm1.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_cirelationsm1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_cirelationsm1 (
	logical_name text NULL,
	tps_related_cis text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_client_operations.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_client_operations (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_client_operations (
         day_part text,
         sender_epk_id text,
         scenario text,
         receiver_ps_bank_id text,
         summarub decimal(38,2),
         sender_ps_bank_id text,
         receiver_epk_id text,
         product text,
         "system" text,
         direction text,
         p2p_m2m text,
         receiver_bank text,
         sender_bank text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (sender_epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_customfield_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_customfield_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_customfield_alpha (
         id	text,
         customfieldtypekey	text,
         customfieldsearcherkey	text,
         cfname	text,
         description	text,
         defaultvalue	text,
         fieldtype	text,
         project	text,
         issuetype	text,
         cfkey	text,
         ctl_action	text,
         ctl_loading	bigint,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_customfield_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_customfield_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_customfield_sigma (
         id	text,
         customfieldtypekey	text,
         customfieldsearcherkey	text,
         cfname	text,
         description	text,
         defaultvalue	text,
         fieldtype	text,
         project	text,
         issuetype	text,
         cfkey	text,
         ctl_action	text,
         ctl_loading	bigint,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_customfieldvalue_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_customfieldvalue_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_customfieldvalue_alpha (
         id	text,
         issue	text,
         customfield	text,
         parentkey	text,
         stringvalue	text,
         numbervalue	text,
         textvalue	text,
         datevalue	text,
         valuetype	text,
         updated	text,
         ctl_action	text,
         ctl_loading	int8,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_customfieldvalue_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_customfieldvalue_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_customfieldvalue_sigma (
    id text,
    issue  text,
    customfield    text,
    parentkey  text,
    stringvalue    text,
    numbervalue    text,
    textvalue  text,
    datevalue  text,
    valuetype  text,
    updated    text,
    ctl_action text,
    ctl_loading    int8,
    ctl_validfrom  timestamp,
    ctl_filename   text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_cwd_user.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_cwd_user (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_cwd_user (
	id text NULL,
	directory_id text NULL,
	user_name text NULL,
	lower_user_name text NULL,
	"active" text NULL,
	created_date text NULL,
	updated_date text NULL,
	first_name text NULL,
	lower_first_name text NULL,
	last_name text NULL,
	lower_last_name text NULL,
	display_name text NULL,
	lower_display_name text NULL,
	email_address text NULL,
	lower_email_address text NULL,
	credential text NULL,
	deleted_externally text NULL,
	external_id text NULL,
	ctl_action text NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL,
	ctl_filename text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/t_stg_cwd_user_jira_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_cwd_user_jira_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_cwd_user_jira_alpha (
         id	text,
         directory_id	text,
         user_name	text,
         lower_user_name	text,
         active	text,
         created_date text,
         updated_date	text,
         first_name	text,
         lower_first_name	text,
         last_name	text,
         lower_last_name	text,
         display_name	text,
         lower_display_name	text,
         email_address	text,
         lower_email_address	text,
         credential	text,
         deleted_externally	text,
         external_id	text,
         ctl_action	text,
         ctl_loading	int8,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed randomly;


-- source: greenplum/scripts/stg/tables/t_stg_dep_agrmnt_aggr.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_dep_agrmnt_aggr (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_dep_agrmnt_aggr (
	report_dt date NULL,
	epk_id int8 NULL,
	dep_agrmnt_dk text NULL,
	dep_curr_bal_rub_amt numeric(18, 2) NULL,
	dep_avg_mnth_bal_rub_amt numeric(18, 2) NULL,
	txn_inf_total_rub_amt numeric(18, 2) NULL,
	txn_inf_payroll_rub_amt numeric(18, 2) NULL,
	txn_inf_social_rub_amt numeric(18, 2) NULL,
	txn_inf_topup_rub_amt numeric(18, 2) NULL,
	txn_inf_new_acct_rub_amt numeric(18, 2) NULL,
	txn_inf_othr_rub_amt numeric(18, 2) NULL,
	txn_otf_wthdr_rub_amt numeric(18, 2) NULL,
	txn_otf_acct_clsr_rub_amt numeric(18, 2) NULL,
	txn_otf_othr_rub_amt numeric(18, 2) NULL,
	txn_otf_total_rub_amt numeric(18, 2) NULL
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_deposit.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_deposit (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_deposit (
	objectid varchar NULL,
	epkid varchar NULL,
	office numeric(9) NULL,
	openday varchar NULL,
	state numeric(5) NULL,
	opday varchar NULL,
	opkind numeric(5) NULL,
	expirationday text NULL,
	megaid numeric(9) NULL,
	cash5 numeric(9) NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (objectid);


-- source: greenplum/scripts/stg/tables/t_stg_device2m1.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_device2m1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_device2m1 (
	sb_it_leader_name text NULL,
	id text NULL,
	user_id text NULL,
	tps_up_ci_code text NULL,
	logical_name text NULL,
	tps_blocked text NULL,
	hpc_device_type_rus text NULL,
	tps_block text NULL,
	ci_name text NULL,
	display_name text NULL,
	sb_it_leader_id text NULL,
	tps_purchase_date timestamp NULL,
	tps_service_pack text NULL,
	tps_placement text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_dim_ecosys_dzo_client_agg_day.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day (
    bns_lty_amt numeric(18, 4),
    bns_lty_cnt int8,
    d1 date,
    d2 date,
    epk_id int8,
    evt_amt numeric(18, 4),
    evt_cnt int8,
    evt_id int4,
    evt_name text,
    evt_qty numeric(18, 4),
    host_user_id text,
    partner_id int8,
    partner_name text,
    period_id int4,
    purchase_flg text,
    row_loading_id int8,
    row_update_dtime timestamp(6),
    src_flg text,
    target_flg text
)
WITH (
appendonly=true,
orientation=column,
compresstype=zstd,
compresslevel=3
)
DISTRIBUTED by (epk_id);
comment on table s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day is 'Детальный дневной агрегат по событиям сервисов Экосистемы';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.bns_lty_amt is 'Сумма, оплаченная бонусами СПАСИБО';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.bns_lty_cnt is 'Кол-во платежей, оплаченных бонусами СПАСИБО';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.d1 is 'Дата начала периода';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.d2 is 'Дата окончания периода';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.epk_id is 'ID Клиента Банка';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.evt_amt is 'Денежная сумма (Руб.)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.evt_cnt is 'Количественный показатель (Шт.)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.evt_id is 'evt_id';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.evt_name is 'Наименование Действия / События';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.evt_qty is 'Количественный вещественный показатель, не связанный со стандартной единицей измерения';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.host_user_id is 'ID Клиента ДЗО';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.partner_id is 'ID Сервиса';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.partner_name is 'Наименование партнера сервиса';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.period_id is 'Периода (1-День, 2-Неделя, 3-Месяц)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.purchase_flg is 'Флаг финансового показателя';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.row_loading_id is 'Идентификатор загрузки';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.row_update_dtime is 'Дата изменения записи';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.src_flg is 'Источник события (trx, trx_dzo, dzo_mbx, dzo_etc)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day.target_flg is 'Флаг целевого действия';


-- source: greenplum/scripts/stg/tables/t_stg_dim_ecosys_dzo_client_agg_month.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month(
    bns_lty_amt numeric(18,4),
    bns_lty_cnt int8,
    d1 date,
    d2 date,
    epk_id int8,
    evt_amt numeric(18,4),
    evt_cnt int8,
    evt_id int4,
    evt_name text,
    evt_qty numeric(18,4),
    host_user_id text,
    partner_id int8,
    partner_name text,
    period_id int4,
    purchase_flg text,
    row_loading_id int8,
    row_update_dtime timestamp(6),
    src_flg text,
    target_flg text
)
WITH (
appendonly=true,
orientation=column,
compresstype=zstd,
compresslevel=3
)
DISTRIBUTED by (epk_id);
comment on table s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month is 'Детальный месячный агрегат по событиям сервисов Экосистемы';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.bns_lty_amt is 'Сумма, оплаченная бонусами СПАСИБО';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.bns_lty_cnt is 'Кол-во платежей, оплаченных бонусами СПАСИБО';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.d1 is 'Дата начала периода';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.d2 is 'Дата окончания периода';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.epk_id is 'ID Клиента Банка';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.evt_amt is 'Денежная сумма (Руб.)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.evt_cnt is 'Количественный показатель (Шт.)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.evt_id is 'evt_id';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.evt_name is 'Наименование Действия / События';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.evt_qty is 'Количественный вещественный показатель, не связанный со стандартной единицей измерения';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.host_user_id is 'ID Клиента ДЗО';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.partner_id is 'ID Сервиса';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.partner_name is 'Наименование партнера сервиса';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.period_id is 'Периода (1-День, 2-Неделя, 3-Месяц)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.purchase_flg is 'Флаг финансового показателя';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.row_loading_id is 'Идентификатор загрузки';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.row_update_dtime is 'Дата изменения записи';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.src_flg is 'Источник события (trx, trx_dzo, dzo_mbx, dzo_etc)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month.target_flg is 'Флаг целевого действия';


-- source: greenplum/scripts/stg/tables/t_stg_epk_campaign_daily.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_epk_campaign_daily (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_epk_campaign_daily (
	epk_id int8 NULL,
	cmpn_ctzshp_cntry_name text NULL,
	cmpn_doc_type_id int4 NULL,
	row_actual_from date NULL,
	row_actual_to date NULL,
	cmpn_nflag_empl_dzo_nflag int2 NULL,
	sbrf_employee_nflag int2 NULL
) with (appendonly=true, compresstype=zstd, compresslevel=3, orientation=column)
distributed by (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_epk_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_epk_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_epk_client (
	birth_dt date NULL,
	middle_name text NULL,
	epk_client_status text NULL,
	row_actual_from date NULL,
	birth_place text NULL,
	row_actual_to date NULL,
	first_name text NULL,
	last_name text NULL,
	epk_id int8 NULL,
	gender_cd text NULL,
	death_dt date NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_epkid_2_finalepkid.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_epkid_2_finalepkid (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_epkid_2_finalepkid (
	row_actual_to date NULL,
	row_actual_from date NULL,
	row_upd_dt timestamp NULL,
	part_1_day text NULL,
	last_merge_dt timestamp NULL,
	merge_epk_id int8 NULL,
	actual_epk_id int8 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (actual_epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_evk_dic.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_evk_dic (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_evk_dic (
    evk_type            text,
    sk_id	            bigint,
    product_name	    text,
    product_group_name	text,
    start_dt	        date,
    end_dt	            date,
    product_id	        text
) with (
appendonly=true,
orientation=column,
compresstype=zstd,
compresslevel=3)
  distributed by (sk_id);


-- source: greenplum/scripts/stg/tables/t_stg_evk_hist.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_evk_hist (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_evk_hist (
    evk_type 	text,
    sk_id		bigint,
    epk_id		bigint,
    start_dt 	date,
    end_dt		date,
    contact_ts	timestamp
) with (
appendonly=true,
orientation=column,
compresstype=zstd,
compresslevel=3)
  distributed by (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_ft_acct_state_daily_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ft_acct_state_daily_union (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ft_acct_state_daily_union (
	part_1_day date NULL,
	epk_id int8 NULL,
	agrmnt_id int8 NULL,
	int_paid_amt numeric NULL,
	penalty_repaym numeric NULL,
	ovd_amt numeric NULL,
	ovd_int_amt numeric NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_ft_client_aggr_mnth.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ft_client_aggr_mnth (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ft_client_aggr_mnth (
	cla_full_active_nflag int4 NULL,
	crd_cc_m2m_other_bank_amt numeric(18, 2) NULL,
	crd_cc_p2p_otf_sbp_amt numeric(18, 2) NULL,
	crd_cc_p2p_other_bank_amt numeric(18, 2) NULL,
	crd_cc_pos_clear_amt numeric(18, 2) NULL,
	crd_cc_tot_lim_rub_amt numeric(18, 2) NULL,
	crd_cc_tot_os_rub_amt numeric(18, 2) NULL,
	crd_dc_m2m_other_bank_amt numeric(18, 2) NULL,
	crd_dc_p2p_inf_sbp_amt numeric(18, 2) NULL,
	crd_dc_p2p_otf_sbp_amt numeric(18, 2) NULL,
	crd_dc_p2p_other_bank_amt numeric(18, 2) NULL,
	crd_dc_pos_clear_amt numeric(18, 2) NULL,
	crd_inf_cash_adv_rub_amt numeric(18, 2) NULL,
	crd_inf_cc_total_rub_amt numeric(18, 2) NULL,
	crd_otf_cash_rub_amt numeric(18, 2) NULL,
	crd_otf_cc_total_rub_amt numeric(18, 2) NULL,
	crd_otf_fee_rub_amt numeric(18, 2) NULL,
	crd_otf_loan_rub_amt numeric(18, 2) NULL,
	crd_otf_othr_rub_amt numeric(18, 2) NULL,
	crd_otf_total_rub_amt numeric(18, 2) NULL,
	crd_otf_trnf_org_rub_amt numeric(18, 2) NULL,
	crd_otf_trnf_pers_rub_amt numeric(18, 2) NULL,
	dep_inf_legal_entity_amt numeric(18, 2) NULL,
	dep_inf_payroll_rub_amt numeric(18, 2) NULL,
	dep_inf_social_rub_amt numeric(18, 2) NULL,
	dep_otf_acct_clsr_rub_amt numeric(18, 2) NULL,
	dep_payroll_client_nflag int4 NULL,
	epk_id int8 NULL,
	inv_bo_agrmnt_bal_tot_rub_amt numeric(28, 2) NULL,
	inv_mf_agrmnt_bal_rub_amt numeric(28, 2) NULL,
	inv_tm_agrmnt_bal_rub_amt numeric(28, 2) NULL,
	lne_act_mg_os_rub_amt numeric(18, 2) NULL,
	lne_act_pl_os_rub_amt numeric(18, 2) NULL,
	lne_curr_pmt_ann_mg_rub_amt numeric(18, 2) NULL,
	lne_curr_pmt_ann_pl_rub_amt numeric(18, 2) NULL,
	lne_curr_pmt_diff_mg_rub_amt numeric(18, 2) NULL,
	lne_curr_pmt_diff_pl_rub_amt numeric(18, 2) NULL,
	lne_mg_debt_due_rub_amt numeric(18, 2) NULL,
	lne_mg_debt_os_rub_amt numeric(18, 2) NULL,
	lne_mg_debt_ovrd_rub_amt numeric(18, 2) NULL,
	lne_mg_issued_ever_rub_amt numeric(18, 2) NULL,
	lne_mg_issued_open_rub_amt numeric(18, 2) NULL,
	lne_pl_debt_due_rub_amt numeric(18, 2) NULL,
	lne_pl_debt_os_rub_amt numeric(18, 2) NULL,
	lne_pl_debt_ovrd_rub_amt numeric(18, 2) NULL,
	lne_pl_issued_clsd_rub_amt numeric(18, 2) NULL,
	lne_pl_issued_ever_rub_amt numeric(18, 2) NULL,
	lne_pl_issued_open_rub_amt numeric(18, 2) NULL,
	report_dt date NULL,
	sd_age_yrs_comp_nv numeric(9) NULL,
	sd_dead_nflag int4 NULL,
	sd_gender_cd text NULL,
	seg_client_fl_segment_cd text NULL,
	seg_client_mp_segment_cd text NULL,
	srv_cc_m2m_otf_on_amt numeric(18, 2) NULL,
	srv_cc_p2p_inf_on_amt numeric(18, 2) NULL,
	srv_cc_p2p_otf_on_amt numeric(18, 2) NULL,
	srv_dc_m2m_otf_on_amt numeric(18, 2) NULL,
	srv_dc_p2p_inf_on_amt numeric(18, 2) NULL,
	srv_dc_p2p_otf_on_amt numeric(18, 2) NULL,
	sd_sbrf_employee_nflag int4 NULL,
	prl_employee_dzo_nflag int4 NULL,
	dep_tot_bal_rub_amt numeric(19, 2) NULL,
	inv_tot_bal_rub_amt numeric(20, 2) NULL,
	bal_invest_insur_life_amt numeric(28, 2) NULL,
	bal_nakop_insur_life_amt numeric(28, 2) NULL,
	prd_lst_prod_tb_cd text NULL,
	prd_lst_prod_osb_cd text NULL,
	prd_lst_prod_division_dk text NULL,
	crd_lst_agrmnt_tb_cd text NULL,
	crd_lst_agrmnt_osb_cd text NULL,
	crd_lst_agrmnt_vsp_cd text NULL,
	cla_all_active_1m_nflag int4 NULL,
	cla_all_active_last_dt date NULL,
	tp_active_kind_cd text NULL,
	seg_client_cx_segment_cd text NULL,
	seg_service_channel_cd text NULL,
	seg_client_ft_segment_cd text null
)
WITH (
appendonly=true,
compresstype=zstd,
compresslevel=6,
orientation=column
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_ft_client_benefit_monthly.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ft_client_benefit_monthly (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ft_client_benefit_monthly (
	report_dt date NULL,
	death_flag int2 NULL,
	product_id text NULL,
	row_upd_dttm timestamp NULL,
	category text NULL,
	month_benefit_amt numeric NULL,
	client_verified_flag int2 NULL,
	epk_id int8 NULL,
	currency text NULL,
	product_name text NULL,
	gender_cd text NULL,
	birth_dt date NULL,
	calc_dttm timestamp NULL,
	ctl_loading int8 NULL,
	sbrf_employee_nflag int2 NULL,
	product_type text NULL,
	seg_prime_cd text NULL,
	dzo_employee_nflag int2 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_ft_dep_agrmnt_txn_det_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ft_dep_agrmnt_txn_det_union (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ft_dep_agrmnt_txn_det_union (
	acct_cod_id text NULL,
	acct_corr_gl_nbr text NULL,
	acct_main_gl_nbr text NULL,
	ctl_action text NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL,
	day_part text NULL,
	dep_agrmnt_dk text NULL,
	division_dk text NULL,
	epk_id int8 NULL,
	opcode numeric NULL,
	orderno text NULL,
	pmnt_doc_id text NULL,
	pmnt_doc_purpose_txt text NULL,
	pmnt_doc_total_amt numeric NULL,
	pmnt_payer_bank_cd text NULL,
	pmnt_payer_coa_num text NULL,
	pmnt_payer_inn text NULL,
	pmnt_payer_name text NULL,
	pmnt_receiver_bank_cd text NULL,
	pmnt_receiver_coa_num text NULL,
	pmnt_receiver_name text NULL,
	pmnt_receiver_tax_cd text NULL,
	tb_cd numeric NULL,
	txn_ccy text NULL,
	txn_ccy_amt numeric NULL,
	txn_chnl_type_name text NULL,
	txn_chnl_type_rk numeric NULL,
	txn_cod_id text NULL,
	txn_cod_type_name text NULL,
	txn_cod_type_rk numeric NULL,
	txn_dic_type_id numeric NULL,
	txn_dt date NULL,
	txn_oper_acct_type_cd text NULL,
	txn_pension_type_id numeric NULL,
	txn_pmt_reg_type_name text NULL,
	txn_pmt_reg_type_rk numeric NULL,
	txn_rub_amt numeric NULL,
	txn_state_cd text NULL,
	id_service text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (dep_agrmnt_dk, tb_cd);


-- source: greenplum/scripts/stg/tables/t_stg_ft_sberprime.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ft_sberprime (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ft_sberprime (
	epk_id int8 NULL,
	id text NULL,
	"name" text NULL,
	packetid text NULL,
	packetname text NULL,
	packetcategory text NULL,
	customerid text NULL,
	state text NULL,
	integralstate text NULL,
	packetofferprice numeric(19, 4) NULL,
	expireddate timestamp NULL,
	recurrent bool NULL,
	trialenddate timestamp NULL,
	startdate timestamp NULL,
	startsystemid text NULL,
	startsubsystemid text NULL,
	activatedate timestamp NULL,
	closedate timestamp NULL,
	closesystemid text NULL,
	closesubsystemid text NULL,
	locationlongitude text NULL,
	locationlatitude text NULL,
	grace_expired timestamp NULL,
	frozen_begin timestamp NULL,
	frozen_expired timestamp NULL,
	subscriptionstatechanged timestamp NULL,
	paymentattempt text NULL,
	unitary bool NULL,
	lastpaymentid text NULL,
	lastsuccesspaymentid text NULL,
	promocodereserveid text NULL,
	bundleparentsubscriptionid text NULL,
	src_ctl_loading int8 NULL,
	row_upd_dttm timestamp NULL,
	ctl_loading int8 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_ft_txn_det_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ft_txn_det_union (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ft_txn_det_union (
	epk_id int8 NULL,
	local_amt numeric NULL,
	mcc_code varchar NULL,
	merchant_id text NULL,
	merchant_inn_num text NULL,
	trx_direction varchar NULL,
	evt_posted_dttm timestamp NULL,
	day_part date NULL,
	source_system varchar NULL,
	external_id text NULL,
	evt_id numeric NULL,
	merchant_name text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresslevel=5
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_individual_deathdate.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_individual_deathdate (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_individual_deathdate (
	deathflag bool NULL,
	enddate text NULL,
	id int8 NULL,
	serviceattributes text NULL,
	startdate text NULL,
	updatedatetime text NULL,
	value text NULL,
	"version" int4 NULL,
	versionstartdate text NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1,
	orientation=column
)
DISTRIBUTED BY ("key");


-- source: greenplum/scripts/stg/tables/t_stg_individual_frontmarker.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_individual_frontmarker (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_individual_frontmarker (
	enddate text NULL,
	frontmarker text NULL,
	frontmarker_short_foreign_key text NULL,
	id int8 NULL,
	reliable bool NULL,
	sourcesystem text NULL,
	sourcesystem_short_foreign_key text NULL,
	startdate text NULL,
	updatedatetime text NULL,
	"version" int4 NULL,
	versionstartdate text NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1,
	orientation=column
)
DISTRIBUTED BY ("key");


-- source: greenplum/scripts/stg/tables/t_stg_individual_individual.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_individual_individual (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_individual_individual (
	deathdate text NULL,
	enddate text NULL,
	id int8 NULL,
	preferences text NULL,
	startdate text NULL,
	updatedatetime text NULL,
	"version" int4 NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1,
	orientation=column
)
DISTRIBUTED BY ("key");


-- source: greenplum/scripts/stg/tables/t_stg_individual_preferences.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_individual_preferences (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_individual_preferences (
	customeravailabilitytime text NULL,
	customeravailabilitytime_short_foreign_key text NULL,
	customertimezone text NULL,
	customertimezone_short_foreign_key text NULL,
	enddate text NULL,
	frontmarkers text NULL,
	id int8 NULL,
	startdate text NULL,
	updatedatetime text NULL,
	"version" int4 NULL,
	versionstartdate text NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1,
	orientation=column
)
DISTRIBUTED BY ("key");


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_issuelink_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_issuelink_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_issuelink_alpha (
         id	text,
         linktype	text,
         source	text,
         destination	text,
         sequence	text,
         ctl_action	text,
         ctl_loading	int8,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_issuelink_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_issuelink_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_issuelink_sigma (
         id	text,
         linktype	text,
         source	text,
         destination	text,
         sequence	text,
         ctl_action	text,
         ctl_loading	int8,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_issuestatus_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_issuestatus_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_issuestatus_alpha (
         id	text,
         sequence	text,
         pname	text,
         description	text,
         iconurl	text,
         statuscategory	text,
         ctl_action	text,
         ctl_loading	int8,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_issuestatus_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_issuestatus_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_issuestatus_sigma (
    id	text,
    sequence	text,
    pname	text,
    description	text,
    iconurl	text,
    statuscategory	text,
    ctl_action	text,
    ctl_loading	int8,
    ctl_validfrom	timestamp,
    ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_jiraissue.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_jiraissue (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_jiraissue (
	id text NULL,
	pkey text NULL,
	issuenum text NULL,
	project text NULL,
	reporter text NULL,
	assignee text NULL,
	creator text NULL,
	issuetype text NULL,
	summary text NULL,
	description text NULL,
	environment text NULL,
	priority text NULL,
	resolution text NULL,
	issuestatus text NULL,
	created text NULL,
	updated text NULL,
	duedate text NULL,
	resolutiondate text NULL,
	votes text NULL,
	watches text NULL,
	timeoriginalestimate text NULL,
	timeestimate text NULL,
	timespent text NULL,
	workflow_id text NULL,
	"security" text NULL,
	fixfor text NULL,
	component text NULL,
	ctl_action text NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL,
	ctl_filename text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_jiraissue_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_jiraissue_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_jiraissue_alpha (
         id	text,
         pkey	text,
         issuenum	text,
         project	text,
         reporter	text,
         assignee	text,
         creator	text,
         issuetype	text,
         summary	text,
         description	text,
         environment	text,
         priority	text,
         resolution	text,
         issuestatus	text,
         created	text,
         updated	text,
         duedate	text,
         resolutiondate	text,
         votes	text,
         watches	text,
         timeoriginalestimate	text,
         timeestimate	text,
         timespent	text,
         workflow_id	text,
         security	text,
         fixfor	text,
         component	text,
         ctl_action	text,
         ctl_loading	int8,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_kfi.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_kfi (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_kfi (
	guid text NULL,
	sid text NULL,
	ccy_iso_code text NULL,
	rub_exchng_rate_amt numeric NULL,
	qty_ccy_cnt int4 NULL,
	exchng_rate_src_code varchar(10) NULL,
	source_system_code varchar(10) NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL,
	row_hash text NULL,
	start_dt date NULL,
	end_dt date NULL,
	ccy_digital_code text NULL,
	part_1_month varchar(10) NULL
) with (appendonly=true, compresstype=zstd, compresslevel=1)
distributed replicated;


-- source: greenplum/scripts/stg/tables/t_stg_label.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_label (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_label (
	id text NULL,
	fieldid text NULL,
	issue text NULL,
	"label" text NULL,
	ctl_action text NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL,
	ctl_filename text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/t_stg_major_mnth_det.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_major_mnth_det (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_major_mnth_det (
	report_dt date NULL,
	epk_id int8 NULL,
	major_trx_sbp int4 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_merchants_way_pprb.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_merchants_way_pprb (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_merchants_way_pprb (
	merchant_id text NULL,
	des_line1_txt text NULL,
	company_name text NULL
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_NODEASSOCIATION.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_nodeassociation (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_nodeassociation (
         SINK_NODE_ID	text,
         SOURCE_NODE_ID	text,
         SOURCE_NODE_ENTITY	text,
         ASSOCIATION_TYPE	text,
         SEQUENCE	text,
         SINK_NODE_ENTITY	text,
         CTL_VALIDFROM	timestamp
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed randomly;


-- source: greenplum/scripts/stg/tables/t_stg_parent_features_autopay_payments.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_parent_features_autopay_payments (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_parent_features_autopay_payments (
         fixedid decimal(19, 0),
         payment_dt timestamp(0),
         epk_id bigint,
         payment_amt numeric(20, 4)
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (fixedid);


-- source: greenplum/scripts/stg/tables/t_stg_parent_features_autopay_templates.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_parent_features_autopay_templates (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_parent_features_autopay_templates (
         fixedid decimal(19, 0),
         template_end_dt timestamp(0),
         service text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (fixedid);


-- source: greenplum/scripts/stg/tables/t_stg_prep_moskvenok_children_parent.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_prep_moskvenok_children_parent (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_prep_moskvenok_children_parent (
    parent_epk_id  BIGINT,       -- Идентификатор родителя
    child_epk_id   BIGINT,       -- Идентификатор ребёнка
    child_birth_dt DATE,         -- Дата рождения ребёнка
    report_dt      DATE          -- Дата отчёта
)
WITH (
    APPENDONLY = TRUE,           
    ORIENTATION = COLUMN,        
    COMPRESSLEVEL = 5,
    compresstype=zstd
)
DISTRIBUTED BY (parent_epk_id); -- Распределение по ключу parent_epk_id


-- =============================================
-- Блок: CI04097132_skvz
-- Коммит: 92d27825
-- Всего файлов: 17
-- =============================================;



-- source: greenplum/scripts/stg/tables/t_stg_private_option.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_private_option (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_private_option (
	ter_bank text NULL,
	id text NULL,
	option_code text NULL,
	status text NULL,
	status_reason text NULL,
	activation_date timestamp NULL,
	block_date timestamp NULL,
	cancellation_date timestamp NULL,
	client_registration_flag bool NULL,
	create_date timestamp NULL,
	last_update_date timestamp NULL,
	next_prolongation_date timestamp NULL,
	owner_id int8 NULL,
	payer_id int8 NULL,
	plan_end_date timestamp NULL,
	previous_owner_id int8 NULL,
	prolongation_day int4 NULL,
	reopen_count int4 NULL,
	service_package_count int4 NULL,
	"version" int4 NULL,
	source_name text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/t_stg_private_service_package.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_private_service_package (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_private_service_package (
	actual_privilege_category_code text NULL,
	code text NULL,
	fixed_privilege_category_code text NULL,
	status text NULL,
	status_reason text NULL,
	application_datetime text NULL,
	block_gdate timestamp NULL,
	campaign_period_end_date timestamp NULL,
	end_date timestamp NULL,
	fact_end_date timestamp NULL,
	grace_period_end_date timestamp NULL,
	last_prolong_date timestamp NULL,
	time_zone text NULL,
	change_channel text NULL,
	osb text NULL,
	ter_bank text NULL,
	main_linked_product_id text NULL,
	tariff_plan_id text NULL,
	actual_privilege_level_code text NULL,
	campaign_type text NULL,
	fixed_privilege_level_code text NULL,
	application_id text NULL,
	description text NULL,
	"name" text NULL,
	privilege_status_reason text NULL,
	current_payment_date text NULL,
	is_for_pay bool NULL,
	mismatch_period_count int4 NULL,
	previous_owner_id int8 NULL,
	price numeric NULL,
	sys_lastchangedate timestamp NULL,
	ctl_validfrom timestamp NULL,
	ctl_csn numeric NULL,
	ctl_loading int8 NULL,
	vsp text NULL,
	rolling_subscription_status int4 NULL,
	id text NULL,
	next_pay_date timestamp NULL,
	owner_id int8 NULL,
	pay_day int4 NULL,
	payer_id int8 NULL,
	privilege_refresh_date text NULL,
	settlement_date text NULL,
	start_date timestamp NULL,
	update_date timestamp NULL,
	"version" int4 NULL,
	source_name text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_project_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_project_alpha (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_project_alpha (
         description	text,
         id	text,
         pname	text,
         url	text,
         lead	text,
         pkey	text,
         pcounter	text,
         assigneetype	text,
         avatar	text,
         originalkey	text,
         projecttype	text,
         ctl_action	text,
         ctl_loading	int8,
         ctl_validfrom	timestamp,
         ctl_filename	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_project_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_project_sigma (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_project_sigma (
         description		text,
         id		text,
         pname		text,
         url		text,
         lead		text,
         pkey		text,
         pcounter		text,
         assigneetype		text,
         avatar		text,
         originalkey		text,
         projecttype		text,
         ctl_action		text,
         ctl_loading		int8,
         ctl_validfrom		timestamp,
         ctl_filename		text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed by (id);


-- source: greenplum/scripts/stg/tables/t_stg_PROJECTVERSION.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_projectversion (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_projectversion (
         RELEASED	text,
         ID	text,
         PROJECT	text,
         VNAME	text,
         SEQUENCE	text,
         ARCHIVED	text,
         CTL_VALIDFROM	timestamp,
         STARTDATE	text,
         RELEASEDATE	text,
         URL	text,
         DESCRIPTION	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed randomly;


-- source: greenplum/scripts/stg/tables/t_stg_ref_ecosys_ordinance_extbase.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase(
    eps_flag int4,
    insert_ts timestamp(6),
    partner_id int4,
    partner_name text,
    partner_type text,
    partner_type_id int4,
    report_flag int4,
    report_txn_dt date,
    sber_eco_d1_doc date,
    sber_eco_d2_doc date,
    sber_eco_flag int4,
    sql_text_1 text,
    sql_text_1_eps text,
    sql_text_2 text,
    sql_text_2_eps text,
    subscribe_flag int4,
    user_name text
)
WITH (
appendonly=true,
orientation=column,
compresstype=zstd,
compresslevel=3
)
DISTRIBUTED REPLICATED;
comment on table s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase is 'Справочник - Правила отбора сервисов экосистемы и конкурентов';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.eps_flag is 'Флаг условий по ЕПС';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.insert_ts is 'Дата изменения записи';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.partner_id is 'Идентификатор сервиса партнера';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.partner_name is 'Наименование партнера сервиса';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.partner_type is 'Категория партнера';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.partner_type_id is 'ID Категории партнера';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.report_flag is 'Флаг участия проверки в отчете';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.report_txn_dt is 'Дата включения условия в отчет';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.sber_eco_d1_doc is 'Дата начала периода принадлежности к Экосистеме';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.sber_eco_d2_doc is 'Дата окончания периода принадлежности к Экосистеме';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.sber_eco_flag is 'Флаг принадлежности к Экосистеме';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.sql_text_1 is 'Источник формирования по карточным операциям';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.sql_text_1_eps is 'Источник формирования по ЕПС';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.sql_text_2 is 'Условия отбора сервисов по карточным операциям';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.sql_text_2_eps is 'Условия отбора сервисов по ЕПС';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.subscribe_flag is 'Флаг подписки на сервис';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase.user_name is 'Пользователь';


-- source: greenplum/scripts/stg/tables/t_stg_ref_subscr_sberprime_dic.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic(
    flag_is_promo int,
    flg_migration int,
    packetgroup text,
    packetgroup_navigator text,
    packetgroup_qlik text,
    packetid text,
    packetname text,
    packetname_fabric text,
    packetname_russian text,
    packetterm text,
    packettrialterm text,
    packettype text,
    update_date date
)
WITH (
appendonly=true,
orientation=column,
compresstype=zstd,
compresslevel=3
)
DISTRIBUTED REPLICATED;
comment on table s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic is 'Справочник - Пакеты подписок СберПрайм';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.flag_is_promo is 'Флаг пакета промо';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.flg_migration is 'Флаг миграции';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packetgroup is 'Группировка пакета';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packetgroup_navigator is 'Группировка пакета navigator';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packetgroup_qlik is 'Группировка пакета qlik';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packetid is 'ID Пакета услуг';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packetname is 'Наименование пакета услуг';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packetname_fabric is 'Наименование пакета услуг (fabric)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packetname_russian is 'Наименование пакета услуг (rus)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packetterm is 'Длительность подписки (частота продления)';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packettrialterm is 'Флаг пакета триал';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.packettype is 'Тип подписки';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic.update_date is 'Дата обновления';


-- source: greenplum/scripts/stg/tables/t_stg_registrationbindevent.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_registrationbindevent (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_registrationbindevent (
	createdate text NULL,
	id text NULL,
	messageid text NULL,
	process text NULL,
	process_short_foreign_key text NULL,
	sourceid text NULL,
	transactionid text NULL,
	ucpid int8 NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_registrationprocess.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_registrationprocess (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_registrationprocess (
	createdate timestamp NULL,
	enddate text NULL,
	errorcode text NULL,
	errormessage text NULL,
	grantedpermissions text NULL,
	id text NULL,
	processinstanceid text NULL,
	registerdate text NULL,
	registrationtype text NULL,
	status text NULL,
	taxservicerejectionreasoncode text NULL,
	transactionid text NULL,
	ucpid int8 NULL,
	updatedate text NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_registrationregisterevent.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_registrationregisterevent (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_registrationregisterevent (
	activitycodes text NULL,
	createdate timestamp NULL,
	id text NULL,
	messageid text NULL,
	phone text NULL,
	process text NULL,
	process_short_foreign_key text NULL,
	regioncode text NULL,
	sourceid text NULL,
	transactionid text NULL,
	ucpid int8 NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_registrationregisterv0event.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_registrationregisterv0event (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_registrationregisterv0event (
	activitycodes text NULL,
	cardnumbers text NULL,
	createdate text NULL,
	id text NULL,
	messageid text NULL,
	phone text NULL,
	process text NULL,
	process_short_foreign_key text NULL,
	regioncode text NULL,
	sourceid text NULL,
	taxid text NULL,
	transactionid text NULL,
	ucpid int8 NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_scd_card_agrmnt_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_scd_card_agrmnt_union (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_scd_card_agrmnt_union (
	epk_id int8 NULL,
	agrmnt_acc_nmb text NULL,
	row_actual_to_dt date NULL,
	agrmnt_odhp_id int8 NULL,
	agrmnt_status_reason_name text NULL,
	agrmnt_tb_nmb text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zlib,
	compresslevel=5
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_scd_card_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_scd_card_union (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_scd_card_union (
	agrmnt_odhp_id int8 NULL,
	card_status_reason_name text NULL,
	card_group_name text NULL,
	card_tb_w4_nmb text NULL,
	card_id text NULL,
	epk_id int8 NULL,
	issue_card_tb int4 NULL,
	row_actual_from_dt text NULL,
	row_actual_to_dt text NULL,
	card_cat_cd text NULL,
	card_division_dk text NULL,
	card_issue_dt timestamp NULL,
	card_main text NULL,
	card_number text NULL,
	card_status_dt timestamp NULL,
	card_osb_w4_nmb text NULL,
	agrmnt_open_dt text NULL,
	card_actual_flag int4 NULL,
	plastic_type_name text NULL,
	agrmnt_client_w4_id numeric(18) NULL,
	agrmnt_epk_id int8 NULL,
	agrmnt_iso_crncy_cd text NULL,
	card_active_flg int4 NULL,
	card_expiration_dt timestamp NULL,
	card_idsgn_flg text NULL,
	card_info_id numeric(18) NULL,
	card_info_last_flg text NULL,
	card_iso_crncy_cd text NULL,
	card_status_reason_id numeric(18) NULL,
	nzd text NULL,
	card_vsp_w4_nmb text NULL,
	tariff_condition_code text NULL,
	card_status_pprb_name text NULL,
	status_reason_code text NULL,
	pprb_status text NULL,
	orderer_epk_id text
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zlib,
	compresslevel=6
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_scd_dep_agrmnt_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_scd_dep_agrmnt_union (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_scd_dep_agrmnt_union (
	acct_ccy text NULL,
	acct_division_dk text NULL,
	acct_nbr text NULL,
	acct_nbr_printable text NULL,
	acct_type_cd text NULL,
	agrmnt_cap_type_norm_id numeric NULL,
	agrmnt_cap_type_norm_name text NULL,
	agrmnt_ccy_type_name text NULL,
	agrmnt_close_actual_dt date NULL,
	agrmnt_close_plan_dt date NULL,
	agrmnt_dep_acct_term_cat_cd text NULL,
	agrmnt_dep_max_term_mnth_qty int8 NULL,
	agrmnt_dep_min_term_mnth_qty int8 NULL,
	agrmnt_dep_part_wthdr_flag text NULL,
	agrmnt_dep_prod_true_full_name text NULL,
	agrmnt_dep_prod_true_group_name text NULL,
	agrmnt_dep_prod_true_short_name text NULL,
	agrmnt_dep_term_group_name text NULL,
	agrmnt_dep_topup_flag text NULL,
	agrmnt_dep_type_id numeric NULL,
	agrmnt_dep_type_name text NULL,
	agrmnt_dwh_id int8 NULL,
	agrmnt_intrst_type_id numeric NULL,
	agrmnt_intrst_type_name text NULL,
	agrmnt_open_dt date NULL,
	agrmnt_prlng_last_dt date NULL,
	agrmnt_prlng_qty int8 NULL,
	agrmnt_product_desc text NULL,
	agrmnt_product_dk text NULL,
	agrmnt_product_kind_id numeric NULL,
	agrmnt_product_name text NULL,
	agrmnt_product_subkind_id numeric NULL,
	agrmnt_product_val_id numeric NULL,
	agrmnt_term_actual_days_qty int4 NULL,
	agrmnt_term_nominal_days_qty int4 NULL,
	bonus numeric NULL,
	bonus_rate numeric NULL,
	card_number text NULL,
	ctl_action text NULL,
	ctl_loading int8 NULL,
	ctl_validfrom date NULL,
	dep_agrmnt_dk text NULL,
	dep_chnl_type_rk numeric NULL,
	dep_init_bal_ccy_amt numeric NULL,
	dep_init_bal_rub_amt numeric NULL,
	dep_product_cat_cd text NULL,
	epk_id int8 NULL,
	interest_rate numeric NULL,
	min_acct_balance_rur numeric NULL,
	osb_cd text NULL,
	row_actual_from_dt timestamp NULL,
	row_actual_to_dt date NULL,
	row_hash text NULL,
	status_dep_agrmnt numeric NULL,
	tb_cd numeric NULL,
	vsp_cd text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (dep_agrmnt_dk, tb_cd);


-- source: greenplum/scripts/stg/tables/t_stg_servicedisableprocess.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_servicedisableprocess (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_servicedisableprocess (
	createdate text NULL,
	disabledate text NULL,
	disableend text NULL,
	disableerrorcode text NULL,
	disableerrormessage text NULL,
	disablestart text NULL,
	disablestatus text NULL,
	disablesuccessmessage text NULL,
	enddate text NULL,
	errorcode text NULL,
	errormessage text NULL,
	id text NULL,
	isresident bool NULL,
	processinstanceid text NULL,
	status text NULL,
	transactionid text NULL,
	ucpid int8 NULL,
	unbindend text NULL,
	unbinderrorcode text NULL,
	unbinderrormessage text NULL,
	unbindstart text NULL,
	unbindstatus text NULL,
	unbindsuccessmessage text NULL,
	unregisterdate text NULL,
	unregisterend text NULL,
	unregistererrorcode text NULL,
	unregistererrormessage text NULL,
	unregisterrejectionreason text NULL,
	unregisterstart text NULL,
	unregisterstatus text NULL,
	unregistersuccessmessage text NULL,
	unregistrationrequired bool NULL,
	updatedate text NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_servicedisablerequest.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_servicedisablerequest (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_servicedisablerequest (
	createdate text NULL,
	detachcards text NULL,
	id text NULL,
	messageid text NULL,
	process text NULL,
	process_short_foreign_key text NULL,
	requesttype text NULL,
	servicedisablecomment text NULL,
	servicedisablereasoncodes text NULL,
	sourceid text NULL,
	transactionid text NULL,
	ucpid int8 NULL,
	unregistrationreasoncode text NULL,
	unregistrationrequired bool NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_t_4_25.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_4_25 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_4_25 (
	account_num_dpc text NULL,
	amount numeric(38, 16) NULL,
	contract_date timestamp(6) NULL,
	contract_num text NULL,
	epk_id int8 NULL,
	id_mega numeric(9) NULL,
	inn_organization text NULL,
	insert_ts timestamp(6) NULL,
	name_organization text NULL,
	osb_num numeric(9) NULL,
	payment_system_type varchar(100) NULL,
	payment_type_case int4 NULL,
	payment_type_code varchar(50) NULL,
	payment_type_name text NULL,
	purpose text NULL,
	"source" int4 NULL,
	source_name text NULL,
	targetday timestamp(6) NULL,
	task_id numeric(38) NULL,
	type_reg numeric(2) NULL,
	vsp_num_dpc numeric(5) NULL,
	joinnumber int4 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (account_num_dpc);


-- source: greenplum/scripts/stg/tables/t_stg_t_agr_trade_coa_du_hist.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_agr_trade_coa_du_hist (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_agr_trade_coa_du_hist (
	host_agr_trade_id int8 NULL,
	agr_trade_num text NULL,
	host_coa_id int8 NULL,
	coa_num text NULL,
	host_cust_id int8 NULL,
	host_prod_id int8 NULL,
	prod_full_name text NULL,
	epk_id int8 NULL,
	coa_prod_start_dt date NULL,
	coa_prod_end_dt date NULL
)
DISTRIBUTED BY (coa_prod_end_dt);


-- source: greenplum/scripts/stg/tables/t_stg_t_agr_trade_coa_pif.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_agr_trade_coa_pif (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_agr_trade_coa_pif (
	host_agr_trade_id int8 NULL,
	host_cust_id int8 NULL,
	cust_ind_flag text NULL,
	cust_org_flag text NULL,
	host_prod_id int8 NULL,
	prod_name text NULL,
	prod_full_name text NULL,
	prod_categ_desc text NULL,
	prod_iso_crncy_cd text NULL,
	coa_num text NULL,
	open_dt date NULL,
	close_dt date NULL,
	create_dt date NULL,
	cust_qualif_inv_flag text NULL,
	cust_qualif_inv_dt date NULL,
	epk_id int8 NULL,
	pb_flag text NULL
)
DISTRIBUTED BY (host_agr_trade_id);


-- source: greenplum/scripts/stg/tables/t_stg_t_agr_trade_optn.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_agr_trade_optn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_agr_trade_optn (
	optn_type_name text NULL,
	optn_rub_amt numeric(28, 8) NULL,
	optn_dt date NULL,
	host_coa_id int8 NULL
)
DISTRIBUTED BY (optn_dt);


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_account.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_account (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_account (
	sid int8 NULL,
	agreement_sid varchar(20) NULL,
	agreement_num varchar(50) NULL,
	num varchar(50) NULL,
	open_dt date NULL,
	fact_close_dt date NULL,
	client_sid int8 NULL,
	product_type_name text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_client (
	epk_id int8 NULL,
	sid int8 NULL,
	client_type_code varchar(3) NULL,
	qual_investor_flag int2 NULL,
	qual_investor_receive_dt date NULL,
	segment_name varchar(10) NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_interaction_profile.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_interaction_profile (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_interaction_profile (
	epk_id int8 NOT NULL,
	source_name text NULL,
	source_code text NULL,
	"name" text NULL,
	type_code text NULL,
	active_flag int2 NULL,
	start_dt timestamp NULL,
	end_dt timestamp NULL,
	ctl_action text NULL,
	ctl_loading int8 NULL,
	ctl_validfrom timestamp NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_merchant.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_merchant (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_merchant (
      	ctl_validfrom timestamp,
      	row_hash text,
      	ctl_loading bigint,
		merchant_inn_num text,
		submerchant_inn_num text,
		merchant_sid text,
		merchant_id text,
		merchant_full_address_txt text,
		merchant_name text,
		source_system_code text,
		start_dt date,
		end_dt date
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
distributed by (merchant_sid);


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_operation_sbol.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_operation_sbol (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_operation_sbol (
	payer_epk_id text NULL,
	operation_create_dttm timestamp NULL,
	operation_status_code text NULL,
	operation_type_code text NULL,
	correspondent_type_code text NULL,
	part_1_day text NULL,
	operation_rub_amt numeric(28, 2) NULL,
	part_instance_code varchar NULL,
	operation_update_dttm text NULL,
	external_sid text NULL,
	external_system_code text NULL,
	part_1_year text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (payer_epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_operation_type.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_operation_type (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_operation_type (
	"name" varchar(100) NULL,
	sid text NULL,
	product_type_name text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_option.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_option (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_option (
	id text NULL,
	epk_id int8 NULL,
	create_dttm timestamp NULL,
	cancellation_dttm timestamp NULL,
	option_code text NULL,
	update_dttm timestamp NULL,
	service_code text NULL,
	history_comment_txt text NULL,
	row_hash text NULL,
	row_actual_from_dt text NULL,
	isactual_flag numeric NULL,
	ctl_loading int4 NULL,
	ctl_validfrom timestamp NULL,
	ctl_action text NULL,
	row_actual_to_dt text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_pif_rate.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_pif_rate (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_pif_rate (
	rub_amt numeric(38, 16) NULL,
	product_sid int8 NULL,
	report_dt text NULL,
	end_dt text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_product.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_product (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_product (
	full_name varchar(200) NULL,
	full_alt_name varchar(200) NULL,
	category_name varchar(100) NULL,
	iso_code varchar(3) NULL,
	sid int8 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_t_dim_sbol_form.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_sbol_form (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_sbol_form (
	form_name text NULL,
	form_description text NULL
)
WITH (
	appendonly=true,
	orientation=row,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_t_fct_balance.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_balance (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_balance (
	account_sid text NULL,
	product_type_name varchar(10) NULL,
	part_1_day text NULL,
	report_dt date NULL,
	iso_code text NULL,
	rub_amt numeric(38, 16) NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (account_sid);


-- source: greenplum/scripts/stg/tables/t_stg_t_fct_dep_optn.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_dep_optn (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_dep_optn (
	agrmnt_sid varchar NULL,
	pension_fund_accrual_type_code varchar NULL,
	op_dt date NULL,
	opkind_code varchar NULL,
	expiration_dt date NULL,
	tb_code varchar NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=6
)
DISTRIBUTED BY (agrmnt_sid);


-- source: greenplum/scripts/stg/tables/t_stg_t_fct_operation.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_operation (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_operation (
	account_sid varchar(20) NULL,
	report_dt date NULL,
	rub_amt numeric(38, 16) NULL,
	type_sid text NULL,
	part_1_day text NULL,
	product_type_name text NULL,
	product_qty text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (account_sid);


-- source: greenplum/scripts/stg/tables/t_stg_t_fct_product_attorney.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_product_attorney (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_product_attorney (
	part_1_month text NULL,
	guid text NULL,
	sid text NULL,
	product_sid text NULL,
	product_epk_id text NULL,
	attorney_epk_id text NULL,
	attorney_ord int4 NULL,
	product_tb_code text NULL,
	doc_oad_id text NULL,
	doc_num text NULL,
	doc_open_dt text NULL,
	doc_close_dt text NULL,
	doc_cancel_dt text NULL,
	issue_doc_tb_code text NULL,
	issue_doc_osb_code text NULL,
	issue_doc_vsp_code text NULL,
	cancel_doc_tb_code text NULL,
	cancel_doc_osb_code text NULL,
	cancel_doc_vsp_code text NULL,
	issue_doc_employee_name text NULL,
	issue_doc_organization_name text NULL,
	kind_code text NULL,
	kind_name text NULL,
	doc_status_code text NULL,
	optn_group_code text NULL,
	limit_ccy_amt numeric(38, 16) NULL,
	valid_channel_num text NULL,
	noncash_pay_permission_flag int4 NULL,
	notary_doc_fio_name text NULL,
	notary_doc_verify_result_flag int4 NULL,
	notary_doc_registry_num text NULL,
	notary_doc_registration_dt text NULL,
	bank_doc_registration_dt text NULL,
	source_system_code text NULL,
	report_dt date NULL,
	row_hash text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (guid);


-- source: greenplum/scripts/stg/tables/t_fct_salary_project_enrollment.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_salary_project_enrollment (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_salary_project_enrollment (
    part_1_day text,
    sid	text,
    document_sid text,
    registry_enrollment_sid	text,
    payer_epk_id text,
    receiver_epk_id	text,
    client_type_code text,
    registered_self_employed_flag int,
    phys_resident_flag int,
    legal_entity_resident_flag int,
    payer_inn_num text,
    registry_num text,
    agreement_num text,
    registry_receive_dttm timestamp,
    plan_enrollment_dt timestamp,
    fact_enrollment_dttm timestamp,
    operation_day_dt timestamp,
    registry_incoming_file_ccy_amt decimal(38,16),
    ccy_amt	decimal(38,16),
    control_sum_ccy_amt	decimal(38,16),
    status_code	text,
    registry_receiver_cnt int,
    type_code text,
    registry_tb_code text,
    account_gosb_code text,
    account_tb_department_code text,
    account_tb_department_name text,
    osb_code text,
    vsp_code text,
    vsp_operator_code text,
    operation_sid text,
    receiver_inn_num text,
    cor_acc_valuing_dttm timestamp,
    cor_acc_currency_code text,
    cor_acc_ccy_amt	decimal(38,16),
    receiver_acc_currency_code text,
    payer_name text,
    payer_account_num text,
    payer_bank_name	text,
    payer_bank_account_num text,
    payer_bank_bic_code	text,
    intermediary_bank_name text,
    intermediary_bank_account_num text,
    intermediary_bank_bic_code text,
    receiver_bank_name text,
    receiver_bank_account_num text,
    receiver_bank_bic_code text,
    receiver_full_name text,
    receiver_account_num text,
    purpose_txt	text,
    receiver_acc_owner_full_name text,
    debit_account_num text,
    credit_account_num text,
    service_sid	text,
    document_create_dttm timestamp,
    document_processing_code text,
    registry_type_code text,
    document_num text,
    digital_doc_origin_num text,
    digital_doc_origin_dt timestamp,
    digital_doc_originator_code	text,
    digital_doc_client_dt timestamp,
    pension_type_code text,
    receiver_card_account_flag int,
    ctl_action text,
    ctl_loading	bigint,
    ctl_validfrom timestamp,
    source_system_code text,
    tech_distr_name	text,
    row_hash text
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=2
)
DISTRIBUTED BY (receiver_epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_t_link_account_x_product.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_link_account_x_product (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_link_account_x_product (
	product_sid int8 NULL,
	create_dt date NULL,
	start_dt date NULL,
	end_dt date NULL,
	account_sid int8 NULL,
	product_type_name text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_t_netto_incom_outcom.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_netto_incom_outcom (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_netto_incom_outcom (
	dtoptndate date NULL,
	sdzoid text NULL,
	nclienttid int8 NULL,
	dvaluerur numeric NULL,
	sdicproductname text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (nclienttid);


-- source: greenplum/scripts/stg/tables/t_stg_t_netto_incom_outcom_m.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_netto_incom_outcom_m (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_netto_incom_outcom_m (
	dtoptndate date NULL,
	sdzoid text NULL,
	nclienttid int8 NULL,
	dvaluerur numeric NULL,
	sdicproductname text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (nclienttid);


-- source: greenplum/scripts/stg/tables/t_stg_t_rec_res_dir_sprelatives.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_t_rec_res_dir_sprelatives (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_t_rec_res_dir_sprelatives (
	report_dt date NULL,
	model_id numeric NULL,
	epk_id int8 NULL,
	epk_id_rltv int8 NULL,
	rltv_role text NULL,
	rltv_type int4 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_ucpclientdatachangeinitiator.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ucpclientdatachangeinitiator (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ucpclientdatachangeinitiator (
	code int8 NULL,
	description text NULL,
	id int8 NULL,
	"name" text NULL,
	objectid text NULL,
	partytype int8 NULL,
	recordid text NULL,
	secretname text NULL,
	startdate text NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_ucpfrontendclientmarker.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ucpfrontendclientmarker (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ucpfrontendclientmarker (
	code int8 NULL,
	description text NULL,
	id int8 NULL,
	markergroup text NULL,
	markergroup_short_foreign_key text NULL,
	"name" text NULL,
	objectid text NULL,
	recordid text NULL,
	startdate text NULL,
	"version" int8 NULL,
	"key" text NULL,
	ctl_action text NULL,
	ctl_validfrom text NULL,
	ctl_loading text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED REPLICATED;


-- source: greenplum/scripts/stg/tables/t_stg_uddk_matrix_clientucp.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_uddk_matrix_clientucp (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_uddk_matrix_clientucp (
	clientid int8 NULL,
	createddate date NULL,
	id int8 NULL,
	oldclientid int8 NULL,
	updatedate date NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (id);


-- source: greenplum/scripts/stg/tables/t_stg_uddk_matrix_relatedperson.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_uddk_matrix_relatedperson (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_uddk_matrix_relatedperson (
	isverified bool NULL,
	linkedpersonid int8 NULL,
	linkedpersonrole text NULL,
	linkedpersonrole_short_foreign_key text NULL,
	personid int8 NULL,
	personrole text NULL,
	personrole_short_foreign_key text NULL,
	startdate date NULL,
	uddkdocumentid text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (personid);


-- source: greenplum/scripts/stg/tables/t_stg_ul_balance.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_ul_balance (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_ul_balance (
	ucprbid text NULL,
	ucpkbid text NULL,
	ctl_action text NULL,
	inn text NULL,
	ctl_loading int8 NULL,
	balance numeric NULL,
	ctl_validfrom text NULL,
	reportdate text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=1,
	orientation=column
)
DISTRIBUTED BY (ucprbid);


-- source: greenplum/scripts/stg/tables/t_stg_v_ref_geostr_xmap_freeze_daily.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_v_ref_geostr_xmap_freeze_daily (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_v_ref_geostr_xmap_freeze_daily (
	dtfrom date NULL,
	dtto date NULL,
	ntbold int4 NULL,
	nosbold int4 NULL,
	nvspold int4 NULL,
	ntb int4 NULL,
	nosb int4 NULL,
	nvsp int4 NULL,
	stbname varchar(255) NULL,
	sosbname varchar(255) NULL,
	svspname varchar(255) NULL,
	ngosb int4 NULL,
	sgosbname varchar(512) NULL,
	nvsptype int4 NULL,
	nvspbad int2 NULL,
	nregioncode int4 NULL,
	sregionname varchar(512) NULL,
	scitytype varchar(150) NULL,
	scity varchar(255) NULL,
	svspaddress varchar(512) NULL,
	schief varchar(255) NULL,
	sphone varchar(255) NULL,
	nofficebtype int4 NULL,
	sofficetype varchar(150) NULL,
	svip varchar(41) NULL,
	dtreformat date NULL,
	ncluster int4 NULL,
	dtopen date NULL,
	rvspsquare float4 NULL,
	rvspoperationsquare float4 NULL,
	remployee float4 NULL,
	rbusinesswindows float4 NULL,
	rlatitude float4 NULL,
	rlongitude float4 NULL,
	biscik int2 NULL,
	sdtakey varchar(35) NULL,
	svspaddressshort varchar(512) NULL,
	svspaddresslev1 varchar(512) NULL,
	svspaddresslev2 varchar(512) NULL,
	svspaddresslev3 varchar(512) NULL,
	nordertbid int8 NULL,
	nordergosbid int8 NULL,
	norderosbid int8 NULL,
	nordervspid int8 NULL,
	nordervspaddrl1id int8 NULL,
	nordervspaddrl2id int8 NULL,
	nordervspaddrl3id int8 NULL,
	stbkey varchar(4) NULL,
	sosbkey varchar(5) NULL,
	svspkey varchar(6) NULL,
	ntechtbid int4 NULL,
	ntechgosbid int4 NULL,
	ntechosbid int4 NULL,
	ntechvspid int4 NULL,
	ntborig int4 NULL,
	stbnameorig varchar(255) NULL,
	ntechvspaddresslev1id int4 NULL,
	ntechvspaddresslev2id int4 NULL,
	ntechvspaddresslev3id int4 NULL
)
WITH (
appendonly=true,
compresstype=zstd,
compresslevel=6,
orientation=column
)
distributed replicated;


-- source: greenplum/scripts/stg/tables/t_stg_v_uvsk_clnt_sb1t.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1 (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1
(
  kmcode int8,
  position_id text,
  load_dt timestamp,
  team_id text,
  unit_urf_cd text,
  report_dt date,
  tab_num int4,
  segment_cd int4,
  divisioncode int8,
  epk_id int8
)
	with (
		appendonly = true,
		orientation = column,
		compresstype = zstd,
		compresslevel = 5
		)
	distributed by (epk_id);
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.kmcode is 'Код КМ';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.position_id is 'ИД позиции в КО';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.load_dt is 'Дата загрузки в таблицу';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.team_id is 'ИД команды обслуживания';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.unit_urf_cd is 'ТБ-ГОСБ-ВСП';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.report_dt is 'Отчетная дата';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.tab_num is 'Табельный номер КМ';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.segment_cd is 'Канал обслуживания';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.divisioncode is 'Код территории';
comment on column s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1.epk_id is 'ЕПК ИД клиента';


-- source: greenplum/scripts/stg/tables/t_stg_v_uvsk_pb_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client (
	tb_name varchar(100) NULL, -- Наименование ТБ
	load_dt timestamp NULL, -- Дата загрузки в таблицу
	report_dt date NULL, -- Отчетная дата
	epk_id int8 NULL, -- ЕПК ИД клиента
	gosb varchar(10) NULL, -- ГОСБ
	tb varchar(5) NULL, -- ТБ
	vsp varchar(10) NULL -- ВСП
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (epk_id);

-- Column comments

COMMENT ON COLUMN s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client.tb_name IS 'Наименование ТБ';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client.load_dt IS 'Дата загрузки в таблицу';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client.report_dt IS 'Отчетная дата';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client.epk_id IS 'ЕПК ИД клиента';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client.gosb IS 'ГОСБ';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client.tb IS 'ТБ';
COMMENT ON COLUMN s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client.vsp IS 'ВСП';


-- source: greenplum/scripts/stg/tables/t_stg_v_uvsk_prmp_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_prmp_client (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_prmp_client (
	channelowner text NULL,
	divisioncodeowner varchar(16) NULL,
	epk_id int8 NULL,
	kmcode int8 NULL,
	load_dt timestamp NULL,
	report_dt date NULL,
	segment_cd int4 NULL,
	tab_num int4 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/stg/tables/t_stg_vw_8_1.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_8_1 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_vw_8_1 (
	actual_date timestamp(6) NULL,
	busy_cnt numeric NULL,
	fact_cnt numeric NULL,
	i_pernr int4 NULL,
	job_code int4 NULL,
	load_date date NULL,
	mass_pos text NULL,
	pos_cnt numeric NULL,
	pos_id int4 NULL,
	pos_pct numeric NULL,
	pshe numeric NULL,
	report_date date NULL,
	vac_clear numeric NULL,
	vac_cnt numeric NULL,
	vac_date date NULL,
	vac_decr numeric NULL,
	vac_time numeric NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_vw_fos.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_fos (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_vw_fos (
	actual_date timestamp(6) NULL,
	agile_coach int4 NULL,
	busy_cnt numeric NULL,
	client_fblock_id int4 NULL,
	cluster_id int4 NULL,
	cluster_large text NULL,
	cluster_small text NULL,
	cur_tribe_i_pernr int4 NULL,
	cur_tribe_per_fio text NULL,
	cur_tribe_pos_id int4 NULL,
	cur_tribe_pos_name text NULL,
	date_archaic_pos_end date NULL,
	date_archaic_pos_start date NULL,
	expertise_area int4 NULL,
	fact_cnt int4 NULL,
	fblock int4 NULL,
	fblock_name text NULL,
	fblock_oss int4 NULL,
	fblock_oss_name text NULL,
	fblock_oss_tribe int4 NULL,
	fblock_oss_tribe_name text NULL,
	is_archaic_pos int4 NULL,
	is_scrum_master text NULL,
	is_service_architector text NULL,
	is_urm int4 NULL,
	it_lid_1_i_pernr int4 NULL,
	it_lid_1_per_fio text NULL,
	it_lid_2_lvl_i_pernr int4 NULL,
	it_lid_2_lvl_per_fio text NULL,
	it_lid_3_lvl_i_pernr int4 NULL,
	it_lid_3_lvl_per_fio text NULL,
	it_lid_cluster_i_pernr int4 NULL,
	it_lid_cluster_per_fio text NULL,
	it_lid_cluster_pos_id int4 NULL,
	it_lid_cluster_pos_name text NULL,
	it_lid_pos_name text NULL,
	it_lid_tribe_lvl2_pos_id int4 NULL,
	it_lid_tribe_lvl2_pos_name text NULL,
	it_lid_tribe_lvl3_pos_id int4 NULL,
	it_lid_tribe_lvl3_pos_name text NULL,
	it_lid_tribe_pos_id int4 NULL,
	i_pernr int4 NULL,
	lid_cluster_i_pernr int4 NULL,
	lid_cluster_per_fio text NULL,
	lid_cluster_pos_id int4 NULL,
	lid_cluster_pos_name text NULL,
	lid_tribe_i_pernr int4 NULL,
	lid_tribe_per_fio text NULL,
	lid_tribe_pos_id int4 NULL,
	lid_tribe_pos_name text NULL,
	load_date date NULL,
	lvl_01_code int4 NULL,
	lvl_01_org_name text NULL,
	lvl_02_code int4 NULL,
	lvl_02_org_name text NULL,
	lvl_03_code int4 NULL,
	lvl_03_org_name text NULL,
	lvl_04_code int4 NULL,
	lvl_04_org_name text NULL,
	lvl_05_code int4 NULL,
	lvl_05_org_name text NULL,
	lvl_06_code int4 NULL,
	lvl_06_org_name text NULL,
	mod_date timestamp(6) NULL,
	org_class_id int4 NULL,
	org_class_name text NULL,
	org_id int4 NULL,
	per_fio text NULL,
	position_in_team_full text NULL,
	position_in_team_id int4 NULL,
	position_in_team_name text NULL,
	pos_cnt int4 NULL,
	pos_full text NULL,
	pos_id int4 NULL,
	pos_id_po int4 NULL,
	pos_pct numeric NULL,
	po_i_pernr int4 NULL,
	po_per_fio text NULL,
	po_pos_name text NULL,
	pshe int4 NULL,
	report_date date NULL,
	role_team_id int4 NULL,
	role_team_name text NULL,
	sbergile_top_lvl_obj_type_id int4 NULL,
	state_description text NULL,
	team_group_type_id int4 NULL,
	team_group_type_name text NULL,
	team_id int4 NULL,
	team_name text NULL,
	team_name_full text NULL,
	team_name_short text NULL,
	team_type_id int4 NULL,
	team_type_name text NULL,
	town_description text NULL,
	tribe_id int4 NULL,
	tribe_large text NULL,
	tribe_mid text NULL,
	tribe_small text NULL,
	vac_clear numeric NULL,
	vac_cnt numeric NULL,
	vac_time numeric NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_vw_infotype_0009.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_infotype_0009 (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_vw_infotype_0009 (
	swift text NULL,
	actual_date timestamp NULL,
	date_start date NULL,
	load_date timestamp NULL,
	bkont int4 NULL,
	connection_type text NULL,
	bankn text NULL,
	date_finish date NULL,
	i_pernr int4 NULL,
	id_object int4 NULL,
	bankp int4 NULL,
	bankl int4 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_vw_oss.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_oss (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_vw_oss (
	actual_date timestamp(6) NULL,
	addr_id int8 NULL,
	balance_code text NULL,
	balance_text text NULL,
	boss_org_id int4 NULL,
	boss_org_name text NULL,
	boss_pos_id int4 NULL,
	boss_pos_name text NULL,
	character_work text NULL,
	client_data_level_access text NULL,
	cur_pos_name text NULL,
	date_archaic_oe_end date NULL,
	date_archaic_oe_start date NULL,
	date_archaic_pos_end date NULL,
	date_archaic_pos_start date NULL,
	district_description text NULL,
	et_pos_id int4 NULL,
	et_pos_name text NULL,
	et_pos_name_full text NULL,
	et_pos_name_sh text NULL,
	fblock int4 NULL,
	fblock_name text NULL,
	fblock_oss int8 NULL,
	gosb_name text NULL,
	gosb_new text NULL,
	gosb_new_name text NULL,
	gosb_num text NULL,
	hai_ind int2 NULL,
	hai_type text NULL,
	hext_prof_id text NULL,
	is_archaic int2 NULL,
	is_archaic_pos int2 NULL,
	is_boss int2 NULL,
	is_boss_num int4 NULL,
	is_urm int2 NULL,
	job_group int4 NULL,
	load_date timestamp(6) NULL,
	lvl_01_code int4 NULL,
	lvl_01_org_name text NULL,
	lvl_01_org_name_full text NULL,
	lvl_02_code int4 NULL,
	lvl_02_org_name text NULL,
	lvl_02_org_name_full text NULL,
	lvl_03_code int4 NULL,
	lvl_03_org_name text NULL,
	lvl_03_org_name_full text NULL,
	lvl_04_code int4 NULL,
	lvl_04_org_name text NULL,
	lvl_04_org_name_full text NULL,
	lvl_05_code int4 NULL,
	lvl_05_org_name text NULL,
	lvl_05_org_name_full text NULL,
	lvl_06_code int4 NULL,
	lvl_06_org_name text NULL,
	lvl_06_org_name_full text NULL,
	lvl_07_code int4 NULL,
	lvl_07_org_name text NULL,
	lvl_07_org_name_full text NULL,
	lvl_08_code int4 NULL,
	lvl_08_org_name text NULL,
	lvl_08_org_name_full text NULL,
	lvl_09_code int4 NULL,
	lvl_09_org_name text NULL,
	lvl_09_org_name_full text NULL,
	lvl_10_code int4 NULL,
	lvl_10_org_name text NULL,
	lvl_10_org_name_full text NULL,
	lvl_11_code int4 NULL,
	lvl_11_org_name text NULL,
	lvl_11_org_name_full text NULL,
	lvl_12_code int4 NULL,
	lvl_12_org_name text NULL,
	lvl_12_org_name_full text NULL,
	lvl_13_code int4 NULL,
	lvl_13_org_name text NULL,
	lvl_13_org_name_full text NULL,
	lvl_14_code int4 NULL,
	lvl_14_org_name text NULL,
	lvl_14_org_name_full text NULL,
	lvl_15_code int4 NULL,
	lvl_15_org_name text NULL,
	lvl_15_org_name_full text NULL,
	mod_date timestamp(6) NULL,
	org_curator int4 NULL,
	org_cur_pos_name text NULL,
	org_id int4 NULL,
	org_in_date date NULL,
	org_level int4 NULL,
	org_name text NULL,
	org_name_full text NULL,
	org_out_date date NULL,
	org_type_1 text NULL,
	org_type_2 text NULL,
	org_type_3 text NULL,
	org_type_4 text NULL,
	org_type_id int4 NULL,
	org_type_level int4 NULL,
	org_type_name text NULL,
	osb_name text NULL,
	osb_num text NULL,
	parent_org_id int4 NULL,
	parent_org_name text NULL,
	podft text NULL,
	podft_desc text NULL,
	podr_type_code int4 NULL,
	podr_type_name text NULL,
	pos_curator int4 NULL,
	pos_grade_id_max text NULL,
	pos_grade_id_min text NULL,
	pos_grade_num int4 NULL,
	pos_grade_text text NULL,
	pos_id int4 NULL,
	pos_id_lvl int4 NULL,
	pos_in_date date NULL,
	pos_name text NULL,
	pos_name_full text NULL,
	pos_out_date date NULL,
	profession_id int4 NULL,
	profession_name text NULL,
	remote_vsp int2 NULL,
	report_date date NULL,
	"segment" text NULL,
	start_date_fork date NULL,
	state_description text NULL,
	stop_date_fork date NULL,
	tariff_type text NULL,
	tariff_zone text NULL,
	tariff_zone_name text NULL,
	tb_num text NULL,
	town_description text NULL,
	tp_01_code int4 NULL,
	tp_01_name text NULL,
	tp_02_code int4 NULL,
	tp_02_name text NULL,
	tp_03_code int4 NULL,
	tp_03_name text NULL,
	tp_04_code int4 NULL,
	tp_04_name text NULL,
	tp_05_code int4 NULL,
	tp_05_name text NULL,
	tp_06_code int4 NULL,
	tp_06_name text NULL,
	tp_07_code int4 NULL,
	tp_07_name text NULL,
	type_pos_id int4 NULL,
	type_pos_name text NULL,
	type_pos_name_sh text NULL,
	type_prof_code text NULL,
	type_prof_id int4 NULL,
	type_prof_name text NULL,
	vertical_ca text NULL,
	village_description text NULL,
	vsp_name text NULL,
	vsp_num text NULL,
	vsp_num_new text NULL,
	vsp_type int4 NULL,
	vsp_type_name text NULL,
	vsp_type_name_full text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_vw_oss_dzo.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_oss_dzo (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_vw_oss_dzo (
	pos_grade_id_min text NULL,
	tariff_type text NULL,
	tariff_zone text NULL,
	pos_grade_text text NULL,
	tariff_zone_name text NULL,
	is_boss int2 NULL,
	org_level int4 NULL,
	lvl_07_org_name text NULL,
	lvl_12_org_name text NULL,
	cur_pos_name text NULL,
	lvl_02_org_name text NULL,
	report_date date NULL,
	is_archaic_pos int2 NULL,
	org_type_level int4 NULL,
	pos_out_date date NULL,
	lvl_03_org_name text NULL,
	org_cur_pos_name text NULL,
	lvl_05_org_name text NULL,
	lvl_10_org_name text NULL,
	actual_date timestamp NULL,
	lvl_07_code int4 NULL,
	lvl_12_code int4 NULL,
	boss_pos_id int4 NULL,
	tp_03_name text NULL,
	lvl_15_org_name text NULL,
	balance_text text NULL,
	district_description text NULL,
	tp_02_code int4 NULL,
	boss_pos_name text NULL,
	et_pos_name text NULL,
	org_out_date date NULL,
	is_archaic int2 NULL,
	village_description text NULL,
	is_urm int2 NULL,
	balance_code text NULL,
	tp_04_name text NULL,
	tp_03_code int4 NULL,
	lvl_03_code int4 NULL,
	org_in_date date NULL,
	lvl_06_code int4 NULL,
	town_description text NULL,
	et_pos_id int4 NULL,
	org_name text NULL,
	lvl_13_code int4 NULL,
	date_archaic_pos_end date NULL,
	pos_id int4 NULL,
	tp_02_name text NULL,
	parent_org_id int4 NULL,
	lvl_10_code int4 NULL,
	lvl_01_code int4 NULL,
	lvl_08_org_name text NULL,
	lvl_09_org_name text NULL,
	boss_org_id int4 NULL,
	addr_id int8 NULL,
	pos_curator int4 NULL,
	boss_org_name text NULL,
	lvl_15_code int4 NULL,
	fblock_oss int8 NULL,
	lvl_04_code int4 NULL,
	lvl_02_code int4 NULL,
	lvl_11_org_name text NULL,
	stop_date_fork date NULL,
	podr_type_name text NULL,
	org_curator int4 NULL,
	lvl_13_org_name text NULL,
	lvl_06_org_name text NULL,
	lvl_09_code int4 NULL,
	lvl_01_org_name text NULL,
	date_archaic_pos_start date NULL,
	start_date_fork date NULL,
	parent_org_name text NULL,
	state_description text NULL,
	lvl_04_org_name text NULL,
	lvl_11_code int4 NULL,
	lvl_08_code int4 NULL,
	date_archaic_oe_end date NULL,
	org_id int4 NULL,
	load_date timestamp NULL,
	date_archaic_oe_start date NULL,
	fblock int4 NULL,
	type_pos_name text NULL,
	type_pos_id int4 NULL,
	lvl_14_code int4 NULL,
	tp_04_code int4 NULL,
	pos_name text NULL,
	pos_in_date date NULL,
	lvl_14_org_name text NULL,
	lvl_05_code int4 NULL,
	tp_01_code int4 NULL,
	tp_01_name text NULL,
	org_type_1 text NULL,
	org_type_4 text NULL,
	org_type_id int4 NULL,
	podr_type_id int4 NULL,
	org_type_3 text NULL,
	org_type_2 text NULL,
	org_type_name text NULL,
	podft text NULL,
	remote_vsp int2 NULL,
	hai_type text NULL,
	mod_date date NULL,
	type_prof_name text NULL,
	"segment" text NULL,
	fblock_name text NULL,
	pos_grade_id_max text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_vw_pao_matrix_program.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_pao_matrix_program (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_vw_pao_matrix_program (
	actual_date timestamp NULL,
	testedpersonid text NULL,
	i_pernr int4 NULL,
	projectname text NULL,
	testid text NULL,
	testname text NULL,
	assignmentid text NULL,
	assignmentgroupid text NULL,
	assignmentgroupname text NULL,
	assignmentstartdate timestamp NULL,
	assignmentenddate timestamp NULL,
	assignmentstatus text NULL,
	retrynumber int4 NULL,
	retrystartdate timestamp NULL,
	retryenddate timestamp NULL,
	retrystatus text NULL,
	retrytime text NULL,
	retrycompletestatus text NULL,
	score int4 NULL,
	successscore int4 NULL,
	subjectid text NULL,
	subjectname text NULL,
	questionnumber int4 NULL,
	questionid text NULL,
	questionname text NULL,
	questioncomment text NULL,
	answervariantnumber text NULL,
	answervariant text NULL,
	answercomment text NULL,
	questionmaxscore int4 NULL,
	questionscore text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED BY (i_pernr);


-- source: greenplum/scripts/stg/tables/t_stg_vw_profile.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_profile (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_vw_profile (
	actual_date timestamp(6) NULL,
	age_y int4 NULL,
	agr_end_date date NULL,
	balance_code int4 NULL,
	birth_date date NULL,
	central_person text NULL,
	disability_category text NULL,
	disability_date date NULL,
	disability_group int4 NULL,
	education_code int2 NULL,
	education_name text NULL,
	employee_cell text NULL,
	employee_cityphn text NULL,
	employee_kipphn text NULL,
	employee_localphn text NULL,
	et_pos_id int4 NULL,
	et_pos_name text NULL,
	et_pos_name_full text NULL,
	ext_email text NULL,
	fblock int4 NULL,
	fblock_name text NULL,
	fblock_oss int8 NULL,
	fblock_type_name text NULL,
	gender text NULL,
	is_agr_timed int4 NULL,
	is_main_employee text NULL,
	is_on_trial int4 NULL,
	is_parental_leave int4 NULL,
	is_part_time text NULL,
	is_responsibilities text NULL,
	i_pernr int4 NULL,
	key_employee text NULL,
	kotr_pct int2 NULL,
	len_of_svc_days int4 NULL,
	len_of_svc_ym text NULL,
	load_date timestamp(6) NULL,
	maternity_leave_end_date date NULL,
	mod_date timestamp(6) NULL,
	nationality text NULL,
	nationality2 text NULL,
	org_id int4 NULL,
	org_name text NULL,
	org_name_full text NULL,
	out_worker text NULL,
	pernr text NULL,
	pers_area text NULL,
	per_fio text NULL,
	per_grade_num int4 NULL,
	per_grade_text text NULL,
	pos_id int4 NULL,
	pos_los_days int4 NULL,
	pos_los_y int4 NULL,
	pos_los_ym text NULL,
	pos_name text NULL,
	pos_name_full text NULL,
	pos_pct numeric NULL,
	pos_start_date date NULL,
	report_date date NULL,
	return_pao text NULL,
	sap_guid text NULL,
	sap_login text NULL,
	sber_los_cnt_days int4 NULL,
	sber_los_cnt_ym text NULL,
	sber_los_days int4 NULL,
	sber_los_ym text NULL,
	sf_login numeric NULL,
	staff_category text NULL,
	staff_group text NULL,
	start_date_salary date NULL,
	surv_type text NULL,
	tb_name text NULL,
	trial_end_date date NULL,
	trial_start_date date NULL,
	worker_id text NULL,
	workload_norm numeric NULL,
	workplan_desc text NULL,
	workplan_type int4 NULL,
	wrk_email text NULL,
	wrk_los_days int4 NULL,
	wrk_los_ym text NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=5
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_vw_profile_dzo.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_profile_dzo (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.t_stg_vw_profile_dzo (
	fblock int4 NULL,
	trial_start_date date NULL,
	sap_guid text NULL,
	out_worker text NULL,
	sber_los_cnt_ym text NULL,
	report_date date NULL,
	is_on_trial int4 NULL,
	org_name text NULL,
	i_pernr int4 NULL,
	ext_email text NULL,
	wrk_los_ym text NULL,
	pos_los_y int4 NULL,
	trial_end_date date NULL,
	sf_login numeric NULL,
	staff_group text NULL,
	per_grade_num int4 NULL,
	pos_id int4 NULL,
	et_pos_name text NULL,
	sber_los_cnt_days int4 NULL,
	pos_name text NULL,
	sap_login text NULL,
	workplan_desc text NULL,
	workload_norm numeric NULL,
	wrk_email text NULL,
	len_of_svc_days int4 NULL,
	pos_pct numeric NULL,
	start_date_salary date NULL,
	load_date timestamp NULL,
	pos_los_ym text NULL,
	age_y int4 NULL,
	fblock_name text NULL,
	is_parental_leave int4 NULL,
	birth_date date NULL,
	pos_los_days int4 NULL,
	wrk_los_days int4 NULL,
	is_agr_timed int4 NULL,
	gender text NULL,
	et_pos_id int4 NULL,
	sber_los_ym text NULL,
	actual_date timestamp NULL,
	surv_type text NULL,
	per_fio text NULL,
	pos_start_date date NULL,
	org_name_full text NULL,
	agr_end_date date NULL,
	workplan_type int4 NULL,
	worker_id text NULL,
	sber_los_days int4 NULL,
	len_of_svc_ym text NULL,
	pernr text NULL,
	staff_category text NULL,
	et_pos_name_full text NULL,
	pos_name_full text NULL,
	fblock_oss int8 NULL,
	org_id int4 NULL,
	return_dzo text NULL,
	mod_date date NULL,
	is_main_employee text NULL,
	is_responsibilities text NULL,
	fblock_type_name text NULL,
	is_part_time text NULL,
	balance_code text NULL,
	key_employee text NULL,
	employee_cell text NULL,
	per_grade_text text NULL,
	employee_kipphn text NULL,
	education_name text NULL,
	pers_area text NULL,
	nationality text NULL,
	maternity_leave_end_date date NULL,
	employee_localphn text NULL,
	kotr_pct int2 NULL,
	employee_cityphn text NULL,
	nationality2 text NULL,
	education_code int2 NULL,
	disability_date date NULL,
	disability_category text NULL,
	disability_group int4 NULL
)
WITH (
	appendonly=true,
	orientation=column,
	compresstype=zstd,
	compresslevel=1
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/t_stg_vw_ref_vw_ref_fos_jira.sql
-- object: s_grnplm_vd_rozn_ss_stg.t_stg_vw_ref_fos_jira (table)
create table s_grnplm_vd_rozn_ss_stg.t_stg_vw_ref_fos_jira (
         TEAM_JIRA_PRJ_SPACE_DOMAIN_NM	text,
         ACTUAL_DATE	timestamp(6),
         TEAM_JIRA_PRJ_END_DT	date,
         TEAM_JIRA_PRJ_START_DT	date,
         TEAM_JIRA_PRJ_SPACE_NAME	text,
         LOAD_DATE	date,
         TEAM_JIRA_PRJ_BOARD_URL	text,
         TEAM_CODE	int4,
         TEAM_JIRA_PRJ_SPACE_DOMAIN_ID	text
)
with (
    appendonly=true,
    orientation=column,
    compresstype=zstd,
    compresslevel=5
)
distributed randomly;


-- source: greenplum/scripts/core/tables/tch_clnt_marker.sql
-- object: s_grnplm_vd_rozn_ss_core.tch_clnt_marker (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.tch_clnt_marker (
	epk_id int8 NULL,
	se_flag bool NULL,
	se_last_dt date NULL,
	budzh_flag bool NULL,
	budzh_last_dt date NULL,
	vhl_flag bool NULL,
	vhl_last_dt date NULL,
	orphan_flag bool NULL,
	orphan_last_dt date NULL,
	alimony_flg bool NULL,
	bmm_flg bool NULL,
	inp_flg bool NULL,
	pms_flag bool NULL,
	pms_last_dt date NULL,
	ams_flag bool NULL,
	ams_last_dt date NULL,
	co1_flag bool NULL
)
WITH (
	appendonly=false
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/core/tables/tch_parent_features_children_actual.sql
-- object: s_grnplm_vd_rozn_ss_core.tch_parent_features_children_actual (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.tch_parent_features_children_actual (
	row_actual_from_dt date NOT NULL,
	row_actual_to_dt date NOT NULL,
	row_actual_flg bool NULL,
	parent_epk_id int8 NOT NULL,
	birth_dt date NOT NULL,
	twin_num int2 NOT NULL,
	child_epk_id int8 NULL,
	weight_prc numeric(20, 10) NOT NULL,
	source_cd varchar(64) NOT NULL,
	CONSTRAINT dm_parent_feature_children_1_prt_actual_check CHECK ((row_actual_flg = true))
)
DISTRIBUTED BY (parent_epk_id);


-- source: greenplum/scripts/core/tables/_old_tch_rgs_salary.sql
-- object: s_grnplm_vd_rozn_ss_core.tch_rgs_salary (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.tch_rgs_salary (
	dep_agrmnt_dk numeric(38) NULL,
	epk_id int8 NULL,
	txn_cod_type_rk int4 NULL,
	txn_dt date NULL,
	pmnt_payer_tax_cd varchar(60) NULL,
	se_flag bool NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (epk_id);


-- source: greenplum/scripts/exchange/tables/tduration_of_meetings_employee.sql
-- object: s_grnplm_vd_rozn_ss_exchange.tduration_of_meetings_employee (table)
create table s_grnplm_vd_rozn_ss_exchange.tduration_of_meetings_employee
(
	avg_duration double precision,
	tn varchar(100),
	period date
)
	with (appendonly = true, compresstype = zstd, compresslevel = 6)
	distributed randomly;


-- source: greenplum/scripts/stg/tables/tmp_ft_strategic_segment.sql
-- object: s_grnplm_vd_rozn_ss_stg.tmp_ft_strategic_segment (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.tmp_ft_strategic_segment (
	report_dt date NULL,
	epk_id int8 NULL,
	segm_id int8 NULL,
	subsegment_id int8 NULL
)
DISTRIBUTED BY (epk_id);

-- =============================================
-- Блок: CI04199644_srv
-- Коммит: fe491227
-- Всего файлов: 102
-- =============================================;



-- source: greenplum/scripts/stg/tables/_old_tmp_sbp_qts_documents.sql
-- object: s_grnplm_vd_rozn_ss_stg.tmp_sbp_qts_documents (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.tmp_sbp_qts_documents (
	opertm timestamp NULL,
	sender_epk_id text NULL,
	operationtype text NULL,
	reciever_banksbp_bic text NULL,
	amounttransfer numeric(17, 2) NULL,
	sender_banksbp_bic text NULL,
	reciever_epk_id text NULL,
	sender_phone_number text NULL,
	reciever_phone_number text NULL,
	sender_person_name text NULL,
	reciever_person_name text NULL,
	statusnspk text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED BY (sender_epk_id);


-- source: greenplum/scripts/exchange/tables/tpuls_role_employee.sql
-- object: s_grnplm_vd_rozn_ss_exchange.tpuls_role_employee (table)
create table s_grnplm_vd_rozn_ss_exchange.tpuls_role_employee
(
	expert_area varchar(4000),
	task_key varchar(4000),
	empperiod_key bigint,
	role_trace varchar(4000),
	name_ke varchar(4000),
	tn bigint,
	lng varchar(4000),
	second_role varchar(4000),
	cnt_trace double precision,
	main_role varchar(4000),
	type_cmt varchar(4000),
	name_as varchar(4000),
	period date,
	source_trace varchar(4000)
)
	with (appendonly = true, compresstype = zstd, compresslevel = 3)
	distributed by (tn);


-- source: greenplum/scripts/stg/tables/uudk_documentinstance.sql
-- object: s_grnplm_vd_rozn_ss_stg.uudk_documentinstance (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.uudk_documentinstance (
	cancelcode text NULL,
	canceldocument text NULL,
	canceldocument_short_foreign_key text NULL,
	datedocument text NULL,
	documentproducts text NULL,
	documentscans text NULL,
	documentstatus text NULL,
	documenttype text NULL,
	enddate text NULL,
	enotnumber text NULL,
	entrust bool NULL,
	expirydatedocument text NULL,
	"general" bool NULL,
	hashkey text NULL,
	isentrust bool NULL,
	isgeneral bool NULL,
	notaryname text NULL,
	notarypatronymic text NULL,
	notarysurname text NULL,
	numberdocument text NULL,
	objectid text NULL,
	operationday text NULL,
	relatedpersons text NULL,
	sdnumber text NULL,
	statusdate text NULL,
	uddkdocumentid text NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/uudk_documentproduct.sql
-- object: s_grnplm_vd_rozn_ss_stg.uudk_documentproduct (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.uudk_documentproduct (
	documentinstance text NULL,
	documentinstance_short_foreign_key text NULL,
	hashkey text NULL,
	objectid text NULL,
	productid text NULL,
	productname text NULL,
	producttypeid text NULL,
	serviceid text NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/uudk_incomerequest.sql
-- object: s_grnplm_vd_rozn_ss_stg.uudk_incomerequest (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.uudk_incomerequest (
	branchno text NULL,
	designtb text NULL,
	documentinstance text NULL,
	documentinstance_short_foreign_key text NULL,
	employeeid text NULL,
	hashkey text NULL,
	objectid text NULL,
	office text NULL,
	operationtype text NULL,
	rqtm text NULL,
	rquid text NULL,
	spname text NULL,
	systemid text NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;


-- source: greenplum/scripts/stg/tables/uudk_relatedperson.sql
-- object: s_grnplm_vd_rozn_ss_stg.uudk_relatedperson (table)
CREATE TABLE s_grnplm_vd_rozn_ss_stg.uudk_relatedperson (
	documentinstance text NULL,
	documentinstance_short_foreign_key text NULL,
	enddate text NULL,
	hashkey text NULL,
	linkedpartyid text NULL,
	linkedpartyrole text NULL,
	objectid text NULL,
	partyid text NULL,
	partyrole text NULL,
	startdate text NULL,
	"key" text NULL,
	ctl_validfrom text NULL,
	ctl_action text NULL,
	ctl_loading text NULL,
	ctl_csn text NULL
)
WITH (
	appendonly=true,
	compresstype=zstd,
	compresslevel=3
)
DISTRIBUTED RANDOMLY;

-- =============================================
-- Блок: CI08418162_source_stg
-- Коммит: 2d31524e
-- Всего файлов: 463
-- =============================================;



-- source: greenplum/scripts/core/tables/vsp_saphr_nrt_data.sql
-- object: s_grnplm_vd_rozn_ss_core.vsp_saphr_nrt_data (table)
CREATE TABLE s_grnplm_vd_rozn_ss_core.vsp_saphr_nrt_data (
	tab_num int4 NULL,
	report_date date NULL,
	chnl varchar(55) NULL
)
DISTRIBUTED RANDOMLY;

