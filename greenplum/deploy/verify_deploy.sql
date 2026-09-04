-- Post-deploy verification for dev_stand bundle
\set ON_ERROR_STOP on

\echo '=== schema count ==='
SELECT nspname
FROM pg_namespace
WHERE nspname LIKE 's_grnplm_vd_rozn_ss_%'
   OR nspname LIKE 's_grnplm_vd_rozn_mpp_%'
   OR nspname LIKE 's_grnplm_ld_rozn_%'
ORDER BY 1;

\echo '=== key types ==='
SELECT typname
FROM pg_type t
JOIN pg_namespace n ON n.oid = t.typnamespace
WHERE n.nspname = 's_grnplm_vd_rozn_ss_core'
  AND typname IN ('tp_log_entry', 'tp_log_instance', 'tp_parent_static');

\echo '=== object counts by schema/type ==='
SELECT n.nspname AS schema,
       CASE c.relkind
         WHEN 'r' THEN 'table'
         WHEN 'v' THEN 'view'
         WHEN 'S' THEN 'sequence'
         WHEN 'i' THEN 'index'
         ELSE c.relkind::text
       END AS kind,
       count(*) AS cnt
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname LIKE 's_grnplm_vd_rozn_ss_%'
GROUP BY 1, 2
ORDER BY 1, 2;

\echo '=== function counts ==='
SELECT n.nspname AS schema, count(*) AS fn_cnt
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
WHERE n.nspname LIKE 's_grnplm_vd_rozn_ss_%'
GROUP BY 1
ORDER BY 1;

\echo '=== key objects ==='
SELECT 'sq_procedure_run_id' AS obj,
       EXISTS (
         SELECT 1 FROM pg_class c
         JOIN pg_namespace n ON n.oid = c.relnamespace
         WHERE n.nspname = 's_grnplm_vd_rozn_ss_core'
           AND c.relname = 'sq_procedure_run_id'
       ) AS present
UNION ALL
SELECT 'dm_client_marker',
       EXISTS (
         SELECT 1 FROM pg_class c
         JOIN pg_namespace n ON n.oid = c.relnamespace
         WHERE n.nspname = 's_grnplm_vd_rozn_ss_core'
           AND c.relname = 'dm_client_marker'
       )
UNION ALL
SELECT 'srv_create_log',
       EXISTS (
         SELECT 1 FROM pg_proc p
         JOIN pg_namespace n ON n.oid = p.pronamespace
         WHERE n.nspname = 's_grnplm_vd_rozn_ss_core'
           AND p.proname = 'srv_create_log'
       )
UNION ALL
SELECT 'core_dm.dm_client_marker view',
       EXISTS (
         SELECT 1 FROM pg_class c
         JOIN pg_namespace n ON n.oid = c.relnamespace
         WHERE n.nspname = 's_grnplm_vd_rozn_ss_core_dm'
           AND c.relname = 'dm_client_marker'
       );

\echo '=== verify: OK ==='
