-- Layer 0c: minimal upstream stubs for compile-time dependencies
\set ON_ERROR_STOP on

CREATE SCHEMA IF NOT EXISTS s_grnplm_ld_rozn_electron_aaas_dm;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_mpp_aaas_vd;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_mpp_daas_bf_vd;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_mpp_daas_ub_vd;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_core;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_nps;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_stg;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_udlprod;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_users_temp;

DROP TABLE IF EXISTS s_grnplm_ld_rozn_electron_aaas_dm.lnk_epkid2epkid_fin CASCADE;
CREATE TABLE s_grnplm_ld_rozn_electron_aaas_dm.lnk_epkid2epkid_fin (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_aaas_vd.dim_ecosys_client_agg_day CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_aaas_vd.dim_ecosys_client_agg_day (stub_id int) DISTRIBUTED RANDOMLY;

DROP VIEW IF EXISTS s_grnplm_vd_rozn_mpp_daas_bf_vd.v_ref_geostr_xmap_freeze_daily_uq CASCADE;
CREATE VIEW s_grnplm_vd_rozn_mpp_daas_bf_vd.v_ref_geostr_xmap_freeze_daily_uq AS SELECT 1::int AS stub_id WHERE false;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.cod_dep_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.cod_dep_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.cod_dep_agrmnt_full CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.cod_dep_agrmnt_full (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.cod_dep_agrmnt_txn_det CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.cod_dep_agrmnt_txn_det (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.dep_agrmnt_state CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.dep_agrmnt_state (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.dep_agrmnt_txn_det CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.dep_agrmnt_txn_det (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.dm_card_merchants CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.dm_card_merchants (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_card_txn_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_card_txn_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_client_aggr_mnth CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_client_aggr_mnth (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_client_mnth_aggr CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_client_mnth_aggr (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_epk_campaign_daily CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_epk_campaign_daily (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_sberprime_sberprime CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ft_sberprime_sberprime (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_mcc CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_mcc (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_mcc_group CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_mcc_group (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_mcc_subgroup CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_mcc_subgroup (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_product CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_product (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_txn_type CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.ref_card_txn_type (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.scd_card_agrmnt_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.scd_card_agrmnt_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd.scd_card_card_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_mpp_daas_hdp_vd.scd_card_card_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP VIEW IF EXISTS s_grnplm_vd_rozn_mpp_daas_ub_vd.v_agr_bal_prod CASCADE;
CREATE VIEW s_grnplm_vd_rozn_mpp_daas_ub_vd.v_agr_bal_prod AS SELECT 1::int AS stub_id WHERE false;

DROP VIEW IF EXISTS s_grnplm_vd_rozn_mpp_daas_ub_vd.v_agr_trade_coa_du_hist CASCADE;
CREATE VIEW s_grnplm_vd_rozn_mpp_daas_ub_vd.v_agr_trade_coa_du_hist AS SELECT 1::int AS stub_id WHERE false;

DROP VIEW IF EXISTS s_grnplm_vd_rozn_mpp_daas_ub_vd.v_agr_trade_coa_pif CASCADE;
CREATE VIEW s_grnplm_vd_rozn_mpp_daas_ub_vd.v_agr_trade_coa_pif AS SELECT 1::int AS stub_id WHERE false;

DROP VIEW IF EXISTS s_grnplm_vd_rozn_mpp_daas_ub_vd.v_agr_trade_optn CASCADE;
CREATE VIEW s_grnplm_vd_rozn_mpp_daas_ub_vd.v_agr_trade_optn AS SELECT 1::int AS stub_id WHERE false;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_core.ext_transact_credit_main_loaner CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_core.ext_transact_credit_main_loaner (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_core.ext_vsp_saphr_nrt_data CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_core.ext_vsp_saphr_nrt_data (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_nps.epk_client CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_nps.epk_client (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_agr_trade_coa_du_hist CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_agr_trade_coa_du_hist (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_agr_trade_coa_pif CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_agr_trade_coa_pif (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_agr_trade_optn CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_agr_trade_optn (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_blago_agr_bal CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_blago_agr_bal (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_client_operations CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_client_operations (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_cod CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_cod (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_cod13_dep_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_cod13_dep_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_cod13_dep_agrmnt_txn_det CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_cod13_dep_agrmnt_txn_det (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_cod_dep_agrmnt_full CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_cod_dep_agrmnt_full (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_crncy_rate_pprb CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_crncy_rate_pprb (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_custcod_dm_tariff_plan_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_custcod_dm_tariff_plan_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_custcod_dm_tariff_plan_13 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_custcod_dm_tariff_plan_13 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_custepk_epkid_2_finalepkid CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_custepk_epkid_2_finalepkid (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_custom_rozn_autopay_payments CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_custom_rozn_autopay_payments (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_dep_agrmnt_aggr CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_dep_agrmnt_aggr (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_dep_agrmnt_txn_det_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_dep_agrmnt_txn_det_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_ft_acct_state_daily CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_ft_acct_state_daily (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_ft_client_aggr_mnth CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_ft_client_aggr_mnth (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_introd_orders_releases1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_introd_orders_releases1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_introd_orders_releases2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_introd_orders_releases2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_is0121_bo_je_details_h CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_is0121_bo_je_details_h (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_app_user1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_app_user1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_conf_el_options1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_conf_el_options1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_conf_el_values1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_conf_el_values1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_customfield_option1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_customfield_option1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_customfield_value1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_customfield_value1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_issue1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_issue1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_issue_status CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_issue_status (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_its_options1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_its_options1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_its_values1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_its_values1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_project1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_project1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_user1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_user1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_app_user2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_app_user2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_conf_el_options2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_conf_el_options2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_conf_el_values2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_conf_el_values2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_customfield_option2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_customfield_option2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_customfield_value2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_customfield_value2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_issue_status2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_issue_status2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_its_options2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_its_options2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_its_values2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_its_values2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_user2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_user2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jiraissue2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jiraissue2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jiraproject2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jiraproject2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_mark_deposit_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_mark_deposit_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_mark_deposit_new CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_mark_deposit_new (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_mark_offcashcomp_new CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_mark_offcashcomp_new (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_obesp1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_obesp1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_obesp2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_obesp2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_obesp_detail1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_obesp_detail1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_obesp_detail2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_obesp_detail2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_parent_features_autopay_templates CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_parent_features_autopay_templates (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_personal_data_sm_table1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_personal_data_sm_table1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_personal_data_sm_table2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_personal_data_sm_table2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pprb_transfers CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pprb_transfers (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_private_option_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_private_option_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_private_service_package_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_private_service_package_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_payment CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_payment (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_register CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_register (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_register_row CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_register_row (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_registerlink CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_registerlink (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_task CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_task (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_cod CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_cod (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_cod_deposit_new CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_cod_deposit_new (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_cod_depotrusted_new CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_cod_depotrusted_new (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_common_model_dictionary_ucpclientdatachangeinitiator CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_common_model_dictionary_ucpclientdatachangeinitiator (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_common_model_dictionary_ucpfrontendclientmarker CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_common_model_dictionary_ucpfrontendclientmarker (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_deathdate CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_deathdate (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_frontmarker CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_frontmarker (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_individual CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_individual (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_preferences CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_preferences (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_custom_rb_epk__epk_lnk_host_id CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_custom_rb_epk__epk_lnk_host_id (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_custom_rb_epk_client CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_custom_rb_epk_client (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_ft_master_hstg CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_ft_master_hstg (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_ft_sbercard_parent CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_ft_sbercard_parent (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_epkid_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_epkid_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_epkid_hist_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_epkid_hist_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_person_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_person_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_person_hist_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_person_hist_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_bankreq CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_bankreq (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_dogovors CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_dogovors (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_fl CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_fl (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_ul CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_ul (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_ndg_contracts CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_ndg_contracts (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_payment CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_payment (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_register CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_register (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_register_row CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_register_row (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_registerlink CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_registerlink (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_task CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_task (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_stg_custom_rb_cod_dep_agrmnt_txn_det_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_stg_custom_rb_cod_dep_agrmnt_txn_det_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_way4_custom_rb_card__card CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_way4_custom_rb_card__card (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_way4_custom_rb_card__card_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_way4_custom_rb_card__card_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_repl_intcod_client_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_repl_intcod_client_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_repl_intcod_client_13 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_repl_intcod_client_13 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_rprb_opfi_ru_sbrf_opf_mgmt_entity_privateoption CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_rprb_opfi_ru_sbrf_opf_mgmt_entity_privateoption (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_sbol_oper CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_sbol_oper (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_sbol_type_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_sbol_type_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_sbp_qts_documents CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_sbp_qts_documents (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_ssdwh_pxf_ft_sbercard_data CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_ssdwh_pxf_ft_sbercard_data (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_stg_custom_rb_cod_dep_agrmnt__ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_stg_custom_rb_cod_dep_agrmnt__ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_stg_mark_custcod_dep_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_stg_mark_custcod_dep_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_bo_je_details_h CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_bo_je_details_h (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_dep_agrmnt_aggr CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_dep_agrmnt_aggr (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_deposit CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_deposit (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_dq_test_dataflow CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_dq_test_dataflow (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_ft_client_aggr_mnth CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_ft_client_aggr_mnth (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_ft_dep_agrmnt_state_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_ft_dep_agrmnt_state_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_ft_txn_det_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_ft_txn_det_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_merchants_way_pprb CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_merchants_way_pprb (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_scd_card_agrmnt_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_scd_card_agrmnt_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_scd_dep_agrmnt_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_scd_dep_agrmnt_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_bal_prod CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_bal_prod (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_coa_du_hist CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_coa_du_hist (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_coa_pif CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_coa_pif (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_optn CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_optn (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_dim_agreement CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_dim_agreement (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_dim_dep_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_dim_dep_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_fct_dep_optn CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_fct_dep_optn (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_fct_je_details_h CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_fct_je_details_h (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_netto_incom_outcom CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_netto_incom_outcom (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_evk_dic CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_evk_dic (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_evk_hist CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_evk_hist (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_ref_subscr_sberprime_dic CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_ref_subscr_sberprime_dic (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_t_4_25 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_t_4_25 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_v_ref_geostr_xmap_freeze_daily CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_v_ref_geostr_xmap_freeze_daily (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_clnt_sb1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_clnt_sb1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_pb_client CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_pb_client (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_prmp_client CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_prmp_client (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_8_1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_8_1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_fos CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_fos (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_infotype_0009 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_infotype_0009 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_oss CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_oss (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_oss_dzo CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_oss_dzo (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_profile CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_profile (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_profile_dzo CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_profile_dzo (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_ref_fos_jira CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_ref_fos_jira (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_uudk_documentinstance CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_uudk_documentinstance (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_uudk_documentproduct CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_uudk_documentproduct (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_uudk_incomerequest CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_uudk_incomerequest (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_uudk_relatedperson CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_uudk_relatedperson (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_udlprod.svd_cxanalitics_kpe CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_udlprod.svd_cxanalitics_kpe (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_udlprod.svd_pens_kod_dict CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_udlprod.svd_pens_kod_dict (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_udlprod.svd_sberos_mrg CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_udlprod.svd_sberos_mrg (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_udlprod.t_rep_ekp_rkicp_tb CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_udlprod.t_rep_ekp_rkicp_tb (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_users_temp.bas_sik_chislennost_pao_view CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_users_temp.bas_sik_chislennost_pao_view (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_users_temp.fos_sberjile CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_users_temp.fos_sberjile (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_users_temp.fos_sberjile_max_dt2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_users_temp.fos_sberjile_max_dt2 (stub_id int) DISTRIBUTED RANDOMLY;

-- alias for typo dm_clnt_marker (view layer may reference before dm_client_marker exists)
-- Layer 0d: internal ext_* stubs (PXF placeholders)
\set ON_ERROR_STOP on

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_core.ext_transact_credit_main_loaner CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_core.ext_transact_credit_main_loaner (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_core.ext_vsp_saphr_nrt_data CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_core.ext_vsp_saphr_nrt_data (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_agr_trade_coa_du_hist CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_agr_trade_coa_du_hist (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_agr_trade_coa_pif CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_agr_trade_coa_pif (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_agr_trade_optn CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_agr_trade_optn (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_blago_agr_bal CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_blago_agr_bal (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_client_operations CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_client_operations (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_cod CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_cod (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_cod13_dep_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_cod13_dep_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_cod13_dep_agrmnt_txn_det CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_cod13_dep_agrmnt_txn_det (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_cod_dep_agrmnt_full CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_cod_dep_agrmnt_full (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_crncy_rate_pprb CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_crncy_rate_pprb (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_custcod_dm_tariff_plan_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_custcod_dm_tariff_plan_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_custcod_dm_tariff_plan_13 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_custcod_dm_tariff_plan_13 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_custepk_epkid_2_finalepkid CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_custepk_epkid_2_finalepkid (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_custom_rozn_autopay_payments CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_custom_rozn_autopay_payments (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_dep_agrmnt_aggr CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_dep_agrmnt_aggr (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_dep_agrmnt_txn_det_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_dep_agrmnt_txn_det_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_ft_acct_state_daily CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_ft_acct_state_daily (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_ft_client_aggr_mnth CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_ft_client_aggr_mnth (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_introd_orders_releases1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_introd_orders_releases1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_introd_orders_releases2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_introd_orders_releases2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_is0121_bo_je_details_h CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_is0121_bo_je_details_h (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_app_user1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_app_user1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_conf_el_options1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_conf_el_options1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_conf_el_values1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_conf_el_values1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_customfield_option1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_customfield_option1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_customfield_value1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_customfield_value1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_issue1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_issue1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_issue_status CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_issue_status (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_its_options1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_its_options1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_its_values1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_its_values1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_project1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_project1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_user1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_alpha_user1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_app_user2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_app_user2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_conf_el_options2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_conf_el_options2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_conf_el_values2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_conf_el_values2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_customfield_option2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_customfield_option2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_customfield_value2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_customfield_value2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_issue_status2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_issue_status2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_its_options2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_its_options2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_its_values2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_its_values2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jira_user2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jira_user2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jiraissue2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jiraissue2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_jiraproject2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_jiraproject2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_mark_deposit_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_mark_deposit_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_mark_deposit_new CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_mark_deposit_new (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_mark_offcashcomp_new CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_mark_offcashcomp_new (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_obesp1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_obesp1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_obesp2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_obesp2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_obesp_detail1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_obesp_detail1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_obesp_detail2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_obesp_detail2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_parent_features_autopay_templates CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_parent_features_autopay_templates (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_personal_data_sm_table1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_personal_data_sm_table1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_personal_data_sm_table2 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_personal_data_sm_table2 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pprb_transfers CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pprb_transfers (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_private_option_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_private_option_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_private_service_package_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_private_service_package_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_payment CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_payment (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_register CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_register (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_register_row CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_register_row (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_registerlink CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_registerlink (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_task CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_as_jupiter_pay_task (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_cod CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_cod (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_cod_deposit_new CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_cod_deposit_new (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_cod_depotrusted_new CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_cod_depotrusted_new (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_common_model_dictionary_ucpclientdatachangeinitiator CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_common_model_dictionary_ucpclientdatachangeinitiator (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_common_model_dictionary_ucpfrontendclientmarker CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_common_model_dictionary_ucpfrontendclientmarker (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_deathdate CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_deathdate (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_frontmarker CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_frontmarker (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_individual CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_individual (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_preferences CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_com_sbt_bm_ucp_retail_model_individual_preferences (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_custom_rb_epk__epk_lnk_host_id CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_custom_rb_epk__epk_lnk_host_id (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_custom_rb_epk_client CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_custom_rb_epk_client (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_ft_master_hstg CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_ft_master_hstg (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_ft_sbercard_parent CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_ft_sbercard_parent (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_epkid_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_epkid_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_epkid_hist_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_epkid_hist_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_person_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_person_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_person_hist_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_internal_cod_client_person_hist_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_bankreq CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_bankreq (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_dogovors CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_dogovors (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_fl CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_fl (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_ul CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_cl_ul (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_ndg_contracts CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_ndg_contracts (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_payment CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_payment (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_register CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_register (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_register_row CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_register_row (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_registerlink CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_registerlink (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_task CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_jupiter_pay_task (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_stg_custom_rb_cod_dep_agrmnt_txn_det_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_stg_custom_rb_cod_dep_agrmnt_txn_det_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_way4_custom_rb_card__card CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_way4_custom_rb_card__card (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_pxf_way4_custom_rb_card__card_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_pxf_way4_custom_rb_card__card_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_repl_intcod_client_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_repl_intcod_client_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_repl_intcod_client_13 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_repl_intcod_client_13 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_rprb_opfi_ru_sbrf_opf_mgmt_entity_privateoption CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_rprb_opfi_ru_sbrf_opf_mgmt_entity_privateoption (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_sbol_oper CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_sbol_oper (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_sbol_type_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_sbol_type_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_sbp_qts_documents CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_sbp_qts_documents (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_ssdwh_pxf_ft_sbercard_data CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_ssdwh_pxf_ft_sbercard_data (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_stg_custom_rb_cod_dep_agrmnt__ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_stg_custom_rb_cod_dep_agrmnt__ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_stg_mark_custcod_dep_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_stg_mark_custcod_dep_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_ CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_ (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_bo_je_details_h CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_bo_je_details_h (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_dep_agrmnt_aggr CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_dep_agrmnt_aggr (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_deposit CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_deposit (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_dq_test_dataflow CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_dq_test_dataflow (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_ft_client_aggr_mnth CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_ft_client_aggr_mnth (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_ft_dep_agrmnt_state_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_ft_dep_agrmnt_state_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_ft_txn_det_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_ft_txn_det_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_merchants_way_pprb CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_merchants_way_pprb (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_scd_card_agrmnt_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_scd_card_agrmnt_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_scd_dep_agrmnt_union CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_scd_dep_agrmnt_union (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_bal_prod CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_bal_prod (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_coa_du_hist CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_coa_du_hist (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_coa_pif CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_coa_pif (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_optn CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_agr_trade_optn (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_dim_agreement CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_dim_agreement (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_dim_dep_agrmnt CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_dim_dep_agrmnt (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_fct_dep_optn CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_fct_dep_optn (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_fct_je_details_h CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_fct_je_details_h (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_netto_incom_outcom CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_netto_incom_outcom (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_evk_dic CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_evk_dic (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_evk_hist CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_evk_hist (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_ref_subscr_sberprime_dic CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_ref_subscr_sberprime_dic (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_t_4_25 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_t_stg_t_4_25 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_v_ref_geostr_xmap_freeze_daily CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_v_ref_geostr_xmap_freeze_daily (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_clnt_sb1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_clnt_sb1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_pb_client CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_pb_client (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_prmp_client CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_v_uvsk_prmp_client (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_8_1 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_8_1 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_fos CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_fos (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_infotype_0009 CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_infotype_0009 (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_oss CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_oss (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_oss_dzo CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_oss_dzo (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_profile CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_profile (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_profile_dzo CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_profile_dzo (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_synt_vw_ref_fos_jira CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_synt_vw_ref_fos_jira (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_uudk_documentinstance CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_uudk_documentinstance (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_uudk_documentproduct CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_uudk_documentproduct (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_uudk_incomerequest CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_uudk_incomerequest (stub_id int) DISTRIBUTED RANDOMLY;

DROP TABLE IF EXISTS s_grnplm_vd_rozn_ss_stg.ext_uudk_relatedperson CASCADE;
CREATE TABLE s_grnplm_vd_rozn_ss_stg.ext_uudk_relatedperson (stub_id int) DISTRIBUTED RANDOMLY;
