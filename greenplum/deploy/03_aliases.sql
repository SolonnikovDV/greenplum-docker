-- Layer 0e: aliases after base tables (dm_client_marker)
\set ON_ERROR_STOP on

DROP VIEW IF EXISTS s_grnplm_vd_rozn_ss_core.dm_clnt_marker CASCADE;
CREATE VIEW s_grnplm_vd_rozn_ss_core.dm_clnt_marker AS
SELECT * FROM s_grnplm_vd_rozn_ss_core.dm_client_marker;
