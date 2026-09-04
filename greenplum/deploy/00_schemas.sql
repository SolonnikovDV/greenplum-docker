-- Layer 0: schemas for dev_stand deploy bundle
\set ON_ERROR_STOP on

CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_core;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_stg;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_exchange;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_reports;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_core_dm;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_external_dm;

-- Upstream MPP / UDL schemas (stub objects in 02_mpp_stubs.sql)
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_mpp_daas_hdp_vd;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_udlprod;
CREATE SCHEMA IF NOT EXISTS s_grnplm_ld_rozn_electron_aaas_dm;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_mpp_aaas_vd;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_mpp_daas_bf_vd;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_mpp_daas_ub_vd;
CREATE SCHEMA IF NOT EXISTS s_grnplm_ld_rozn_electron_s;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_nps;
CREATE SCHEMA IF NOT EXISTS s_grnplm_vd_rozn_ss_users_temp;
