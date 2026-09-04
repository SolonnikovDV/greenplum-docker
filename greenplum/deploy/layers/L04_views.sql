-- L04_views: 213 objects
\set ON_ERROR_STOP off

-- source: greenplum/scripts/core_dm/view/act_child_deposits.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.act_child_deposits (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.act_child_deposits
AS SELECT act_child_deposits.parent_epk_id,
    act_child_deposits.child_epk_id,
    act_child_deposits.kind_id,
    act_child_deposits.open_dt,
    act_child_deposits.close_dt,
    act_child_deposits.deposit_id,
    act_child_deposits.child_birth_dt
   FROM s_grnplm_vd_rozn_ss_core.act_child_deposits;


-- source: greenplum/scripts/exchange/view/act_child_deposits.sql
-- object: s_grnplm_vd_rozn_ss_exchange.act_child_deposits (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.act_child_deposits
AS SELECT act_child_deposits.parent_epk_id,
    act_child_deposits.child_epk_id,
    act_child_deposits.kind_id,
    act_child_deposits.open_dt,
    act_child_deposits.close_dt,
    act_child_deposits.deposit_id
   FROM s_grnplm_vd_rozn_ss_core.act_child_deposits;


-- source: greenplum/scripts/reports/view/ai_tools.sql
-- object: s_grnplm_vd_rozn_ss_reports.ai_tools (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.ai_tools
AS WITH upd_dt AS (
         SELECT 5001 AS id_pokaz,
            'Дата обновления'::text AS pokaz_name,
            NULL::text AS level_1,
            NULL::text AS level_2,
            NULL::text AS level_3,
            NULL::text AS level_4,
            NULL::text AS level_5,
            NULL::text AS level_6,
            'd'::text AS period_type,
            date_trunc('month'::text, 'now'::text::date::timestamp with time zone)::date AS period_begin,
            'now'::text::date AS period_end,
            1 AS val
        ), total_workers_m AS (
         SELECT 5002 AS id_pokaz,
            'Всего сотрудников'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            NULL::text AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'm'::text AS period_type,
            date_trunc('month'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.i_pernr) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'm'::text
          GROUP BY 5002::integer, 'Всего сотрудников'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, NULL::text, ai_all_tasks.flg_dit, 'm'::text, date_trunc('month'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        ), workers_with_tasks_m AS (
         SELECT 5003 AS id_pokaz,
            'Всего сотрудников с задачами'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            ai_all_tasks.project_label AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'm'::text AS period_type,
            date_trunc('month'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.i_pernr) FILTER (WHERE ai_all_tasks.issuekey IS NOT NULL) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'm'::text
          GROUP BY 5003::integer, 'Всего сотрудников с задачами'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, ai_all_tasks.project_label, ai_all_tasks.flg_dit, NULL::text, 'm'::text, date_trunc('month'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        ), total_tasks_m AS (
         SELECT 5004 AS id_pokaz,
            'Всего задач'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            ai_all_tasks.project_label AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'm'::text AS period_type,
            date_trunc('month'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.issuekey) FILTER (WHERE ai_all_tasks.issuekey IS NOT NULL) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'm'::text
          GROUP BY 5004::integer, 'Всего задач'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, ai_all_tasks.project_label, ai_all_tasks.flg_dit, NULL::text, 'm'::text, date_trunc('month'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        ), total_workers_q AS (
         SELECT 5002 AS id_pokaz,
            'Всего сотрудников'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            NULL::text AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'q'::text AS period_type,
            date_trunc('quarter'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.i_pernr) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'q'::text
          GROUP BY 5002::integer, 'Всего сотрудников'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, NULL::text, ai_all_tasks.flg_dit, 'q'::text, date_trunc('quarter'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        ), workers_with_tasks_q AS (
         SELECT 5003 AS id_pokaz,
            'Всего сотрудников с задачами'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            ai_all_tasks.project_label AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'q'::text AS period_type,
            date_trunc('quarter'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.i_pernr) FILTER (WHERE ai_all_tasks.issuekey IS NOT NULL) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'q'::text
          GROUP BY 5003::integer, 'Всего сотрудников с задачами'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, ai_all_tasks.project_label, ai_all_tasks.flg_dit, NULL::text, 'q'::text, date_trunc('quarter'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        ), total_tasks_q AS (
         SELECT 5004 AS id_pokaz,
            'Всего задач'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            ai_all_tasks.project_label AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'q'::text AS period_type,
            date_trunc('quarter'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.issuekey) FILTER (WHERE ai_all_tasks.issuekey IS NOT NULL) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'q'::text
          GROUP BY 5004::integer, 'Всего задач'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, ai_all_tasks.project_label, ai_all_tasks.flg_dit, NULL::text, 'q'::text, date_trunc('quarter'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        ), total_workers_y AS (
         SELECT 5002 AS id_pokaz,
            'Всего сотрудников'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            NULL::text AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'y'::text AS period_type,
            date_trunc('year'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.i_pernr) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'y'::text
          GROUP BY 5002::integer, 'Всего сотрудников'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, NULL::text, ai_all_tasks.flg_dit, 'y'::text, date_trunc('year'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        ), workers_with_tasks_y AS (
         SELECT 5003 AS id_pokaz,
            'Всего сотрудников с задачами'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            ai_all_tasks.project_label AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'y'::text AS period_type,
            date_trunc('year'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.i_pernr) FILTER (WHERE ai_all_tasks.issuekey IS NOT NULL) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'y'::text
          GROUP BY 5003::integer, 'Всего сотрудников с задачами'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, ai_all_tasks.project_label, ai_all_tasks.flg_dit, NULL::text, 'y'::text, date_trunc('year'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        ), total_tasks_y AS (
         SELECT 5004 AS id_pokaz,
            'Всего задач'::text AS pokaz_name,
            ai_all_tasks.tribe_large AS level_1,
            ai_all_tasks.cluster_large AS level_2,
            ai_all_tasks.team_name_full AS level_3,
            ai_all_tasks.project_label AS level_4,
            ai_all_tasks.flg_dit AS level_5,
            NULL::text AS level_6,
            'y'::text AS period_type,
            date_trunc('year'::text, ai_all_tasks.report_dt::timestamp with time zone)::date AS period_begin,
            ai_all_tasks.report_dt AS period_end,
            count(DISTINCT ai_all_tasks.issuekey) FILTER (WHERE ai_all_tasks.issuekey IS NOT NULL) AS val
           FROM s_grnplm_vd_rozn_ss_core.ai_all_tasks
          WHERE 1 = 1 AND ai_all_tasks.period_type = 'y'::text
          GROUP BY 5004::integer, 'Всего задач'::text, ai_all_tasks.tribe_large, ai_all_tasks.cluster_large, ai_all_tasks.team_name_full, ai_all_tasks.project_label, ai_all_tasks.flg_dit, NULL::text, 'y'::text, date_trunc('year'::text, ai_all_tasks.report_dt::timestamp with time zone)::date, ai_all_tasks.report_dt
        )
 SELECT upd_dt.id_pokaz,
    upd_dt.pokaz_name,
    upd_dt.level_1,
    upd_dt.level_2,
    upd_dt.level_3,
    upd_dt.level_4,
    upd_dt.level_5,
    upd_dt.level_6,
    upd_dt.period_type,
    upd_dt.period_begin,
    upd_dt.period_end,
    upd_dt.val
   FROM upd_dt
UNION ALL
 SELECT total_workers_m.id_pokaz,
    total_workers_m.pokaz_name,
    total_workers_m.level_1,
    total_workers_m.level_2,
    total_workers_m.level_3,
    total_workers_m.level_4,
    total_workers_m.level_5,
    total_workers_m.level_6,
    total_workers_m.period_type,
    total_workers_m.period_begin,
    total_workers_m.period_end,
    total_workers_m.val
   FROM total_workers_m
UNION ALL
 SELECT workers_with_tasks_m.id_pokaz,
    workers_with_tasks_m.pokaz_name,
    workers_with_tasks_m.level_1,
    workers_with_tasks_m.level_2,
    workers_with_tasks_m.level_3,
    workers_with_tasks_m.level_4,
    workers_with_tasks_m.level_5,
    workers_with_tasks_m.level_6,
    workers_with_tasks_m.period_type,
    workers_with_tasks_m.period_begin,
    workers_with_tasks_m.period_end,
    workers_with_tasks_m.val
   FROM workers_with_tasks_m
UNION ALL
 SELECT total_tasks_m.id_pokaz,
    total_tasks_m.pokaz_name,
    total_tasks_m.level_1,
    total_tasks_m.level_2,
    total_tasks_m.level_3,
    total_tasks_m.level_4,
    total_tasks_m.level_5,
    total_tasks_m.level_6,
    total_tasks_m.period_type,
    total_tasks_m.period_begin,
    total_tasks_m.period_end,
    total_tasks_m.val
   FROM total_tasks_m
UNION ALL
 SELECT total_workers_q.id_pokaz,
    total_workers_q.pokaz_name,
    total_workers_q.level_1,
    total_workers_q.level_2,
    total_workers_q.level_3,
    total_workers_q.level_4,
    total_workers_q.level_5,
    total_workers_q.level_6,
    total_workers_q.period_type,
    total_workers_q.period_begin,
    total_workers_q.period_end,
    total_workers_q.val
   FROM total_workers_q
UNION ALL
 SELECT workers_with_tasks_q.id_pokaz,
    workers_with_tasks_q.pokaz_name,
    workers_with_tasks_q.level_1,
    workers_with_tasks_q.level_2,
    workers_with_tasks_q.level_3,
    workers_with_tasks_q.level_4,
    workers_with_tasks_q.level_5,
    workers_with_tasks_q.level_6,
    workers_with_tasks_q.period_type,
    workers_with_tasks_q.period_begin,
    workers_with_tasks_q.period_end,
    workers_with_tasks_q.val
   FROM workers_with_tasks_q
UNION ALL
 SELECT total_tasks_q.id_pokaz,
    total_tasks_q.pokaz_name,
    total_tasks_q.level_1,
    total_tasks_q.level_2,
    total_tasks_q.level_3,
    total_tasks_q.level_4,
    total_tasks_q.level_5,
    total_tasks_q.level_6,
    total_tasks_q.period_type,
    total_tasks_q.period_begin,
    total_tasks_q.period_end,
    total_tasks_q.val
   FROM total_tasks_q
UNION ALL
 SELECT total_workers_y.id_pokaz,
    total_workers_y.pokaz_name,
    total_workers_y.level_1,
    total_workers_y.level_2,
    total_workers_y.level_3,
    total_workers_y.level_4,
    total_workers_y.level_5,
    total_workers_y.level_6,
    total_workers_y.period_type,
    total_workers_y.period_begin,
    total_workers_y.period_end,
    total_workers_y.val
   FROM total_workers_y
UNION ALL
 SELECT workers_with_tasks_y.id_pokaz,
    workers_with_tasks_y.pokaz_name,
    workers_with_tasks_y.level_1,
    workers_with_tasks_y.level_2,
    workers_with_tasks_y.level_3,
    workers_with_tasks_y.level_4,
    workers_with_tasks_y.level_5,
    workers_with_tasks_y.level_6,
    workers_with_tasks_y.period_type,
    workers_with_tasks_y.period_begin,
    workers_with_tasks_y.period_end,
    workers_with_tasks_y.val
   FROM workers_with_tasks_y
UNION ALL
 SELECT total_tasks_y.id_pokaz,
    total_tasks_y.pokaz_name,
    total_tasks_y.level_1,
    total_tasks_y.level_2,
    total_tasks_y.level_3,
    total_tasks_y.level_4,
    total_tasks_y.level_5,
    total_tasks_y.level_6,
    total_tasks_y.period_type,
    total_tasks_y.period_begin,
    total_tasks_y.period_end,
    total_tasks_y.val
   FROM total_tasks_y;


-- source: greenplum/scripts/exchange/view/chaild_cards_detail.sql
-- object: s_grnplm_vd_rozn_ss_exchange.chaild_cards_detail (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.chaild_cards_detail
AS SELECT stg_child_sbercard_agg.report_dt,
    stg_child_sbercard_agg.card_odhp_id,
    stg_child_sbercard_agg.epk_id,
    stg_child_sbercard_agg.card_first_trx_dt,
    stg_child_sbercard_agg.gender_cd,
    stg_child_sbercard_agg.desing,
    stg_child_sbercard_agg.age,
    stg_child_sbercard_agg.tb,
    stg_child_sbercard_agg.closed,
    stg_child_sbercard_agg.blocked,
    stg_child_sbercard_agg.given,
    stg_child_sbercard_agg.given_mnth,
    stg_child_sbercard_agg.activated,
    stg_child_sbercard_agg.current_1000,
    stg_child_sbercard_agg.active_1m,
    stg_child_sbercard_agg.active_1d,
    stg_child_sbercard_agg.f_issue,
    stg_child_sbercard_agg.cl_closed,
    stg_child_sbercard_agg.cl_blocked,
    stg_child_sbercard_agg.cl_given,
    stg_child_sbercard_agg.cl_given_mnth,
    stg_child_sbercard_agg.cl_activated,
    stg_child_sbercard_agg.cl_current_1000,
    stg_child_sbercard_agg.cl_active_1m,
    stg_child_sbercard_agg.cl_active_1d,
    stg_child_sbercard_agg.cl_f_issue
   FROM s_grnplm_vd_rozn_ss_stg.stg_child_sbercard_agg;


-- source: greenplum/scripts/reports/view/client_inflow_outflow_agg.sql
-- object: s_grnplm_vd_rozn_ss_reports.client_inflow_outflow_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.client_inflow_outflow_agg
AS SELECT client_inflow_outflow_agg.sd_dead_nflag,
    client_inflow_outflow_agg.active_flag,
    client_inflow_outflow_agg.prev_active,
    client_inflow_outflow_agg.cur_segment,
    client_inflow_outflow_agg.prev_segment,
    client_inflow_outflow_agg.status_flag,
    client_inflow_outflow_agg.active_dc_1m,
    client_inflow_outflow_agg.active_cc_1m,
    client_inflow_outflow_agg.active_td_1m,
    client_inflow_outflow_agg.active_ca_1m,
    client_inflow_outflow_agg.is_active_payments_1m,
    client_inflow_outflow_agg.is_active_p2p_1m,
    client_inflow_outflow_agg.is_active_pl_1m,
    client_inflow_outflow_agg.is_active_mg_1m,
    client_inflow_outflow_agg.is_active_sbol_1m,
    client_inflow_outflow_agg.is_active_mb_1m,
    client_inflow_outflow_agg.is_active_invest_1m,
    client_inflow_outflow_agg.is_active_ins,
    client_inflow_outflow_agg.base,
    client_inflow_outflow_agg.ins_dt,
    client_inflow_outflow_agg.report_dt::date AS report_dt
   FROM s_grnplm_vd_rozn_ss_core.client_inflow_outflow_agg;


-- source: greenplum/scripts/core_dm/view/dm_client_marker.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.dm_client_marker (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.dm_client_marker
AS SELECT dm_client_marker.epk_id,
    dm_client_marker.marker_cd,
    dm_client_marker.start_dt,
    dm_client_marker.end_dt
   FROM s_grnplm_vd_rozn_ss_core.dm_client_marker;


-- source: greenplum/scripts/core_dm/view/dm_parent_feature_children.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.dm_parent_feature_children (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.dm_parent_feature_children
AS SELECT dm_parent_feature_children.row_actual_from_dt,
    dm_parent_feature_children.row_actual_to_dt,
    dm_parent_feature_children.row_actual_flg,
    dm_parent_feature_children.parent_epk_id,
    dm_parent_feature_children.birth_dt,
    dm_parent_feature_children.twin_num,
    dm_parent_feature_children.child_epk_id,
    dm_parent_feature_children.weight_prc,
    dm_parent_feature_children.source_cd
   FROM s_grnplm_vd_rozn_ss_core.dm_parent_feature_children;


-- source: greenplum/scripts/exchange/view/dm_parent_feature_children.sql
-- object: s_grnplm_vd_rozn_ss_exchange.dm_parent_feature_children (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.dm_parent_feature_children
AS SELECT dm_parent_feature_children.row_actual_from_dt,
    dm_parent_feature_children.row_actual_to_dt,
    dm_parent_feature_children.row_actual_flg,
    dm_parent_feature_children.parent_epk_id,
    dm_parent_feature_children.birth_dt,
    dm_parent_feature_children.twin_num,
    dm_parent_feature_children.child_epk_id,
    dm_parent_feature_children.weight_prc,
    dm_parent_feature_children.source_cd
   FROM s_grnplm_vd_rozn_ss_core.dm_parent_feature_children;


-- source: greenplum/scripts/exchange/view/ft_cash_flow_detail_transfers.sql
-- object: s_grnplm_vd_rozn_ss_exchange.ft_cash_flow_detail_transfers (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.ft_cash_flow_detail_transfers
AS SELECT ft_cash_flow_detail_transfers.report_dt,
    ft_cash_flow_detail_transfers.epk_id,
    ft_cash_flow_detail_transfers.operation_type,
    ft_cash_flow_detail_transfers.direction,
    ft_cash_flow_detail_transfers.bank,
    ft_cash_flow_detail_transfers.summa_rub
   FROM s_grnplm_vd_rozn_ss_core.ft_cash_flow_detail_transfers;


-- source: greenplum/scripts/exchange/view/ft_churn_2_0.sql
-- object: s_grnplm_vd_rozn_ss_exchange.ft_churn_2_0 (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.ft_churn_2_0
AS SELECT ft_cash_flow_all_agg.report_dt,
    ft_cash_flow_all_agg.epk_id,
    ft_cash_flow_all_agg.in_cash_amt,
    ft_cash_flow_all_agg.in_dep_cash_amt,
    ft_cash_flow_all_agg.in_payroll_amt,
    ft_cash_flow_all_agg.in_social_amt,
    ft_cash_flow_all_agg.in_p2p_amt,
    ft_cash_flow_all_agg.in_legal_entity_amt,
    ft_cash_flow_all_agg.in_noncard_inflow_amt,
    ft_cash_flow_all_agg.in_total_amt,
    ft_cash_flow_all_agg.in_main_source,
    ft_cash_flow_all_agg.in_main_source_amt,
    ft_cash_flow_all_agg.balance_dc_prev,
    ft_cash_flow_all_agg.balance_dc_inflow_amt,
    ft_cash_flow_all_agg.balance_dc_outflow_amt,
    ft_cash_flow_all_agg.balance_dc_netchange_amt,
    ft_cash_flow_all_agg.balance_dc_cur,
    ft_cash_flow_all_agg.balance_ca_prev,
    ft_cash_flow_all_agg.balance_ca_inflow_amt,
    ft_cash_flow_all_agg.balance_ca_outflow_amt,
    ft_cash_flow_all_agg.balance_ca_netchange_amt,
    ft_cash_flow_all_agg.balance_ca_cur,
    ft_cash_flow_all_agg.balance_sa_prev,
    ft_cash_flow_all_agg.balance_sa_inflow_amt,
    ft_cash_flow_all_agg.balance_sa_outflow_amt,
    ft_cash_flow_all_agg.balance_sa_netchange_amt,
    ft_cash_flow_all_agg.balance_sa_cur,
    ft_cash_flow_all_agg.balance_td_prev,
    ft_cash_flow_all_agg.balance_td_inflow_amt,
    ft_cash_flow_all_agg.balance_td_outflow_amt,
    ft_cash_flow_all_agg.balance_td_netchange_amt,
    ft_cash_flow_all_agg.balance_td_cur,
    ft_cash_flow_all_agg.balance_escr_prev,
    ft_cash_flow_all_agg.balance_escr_inflow_amt,
    ft_cash_flow_all_agg.balance_escr_outflow_amt,
    ft_cash_flow_all_agg.balance_escr_netchange_amt,
    ft_cash_flow_all_agg.balance_escr_cur,
    ft_cash_flow_all_agg.balance_total,
    ft_cash_flow_all_agg.balance_total_inflow_amt,
    ft_cash_flow_all_agg.balance_total_outflow_amt,
    ft_cash_flow_all_agg.balance_total_netchange_amt,
    ft_cash_flow_all_agg.balance_ma_prev,
    ft_cash_flow_all_agg.balance_ma_inflow_amt,
    ft_cash_flow_all_agg.balance_ma_outflow_amt,
    ft_cash_flow_all_agg.balance_ma_netchange_amt,
    ft_cash_flow_all_agg.balance_ma_cur,
    ft_cash_flow_all_agg.balance_pif_prev,
    ft_cash_flow_all_agg.balance_pif_inflow_amt,
    ft_cash_flow_all_agg.balance_pif_outflow_amt,
    ft_cash_flow_all_agg.balance_pif_netchange_amt,
    ft_cash_flow_all_agg.balance_pif_cur,
    ft_cash_flow_all_agg.balance_ba_prev,
    ft_cash_flow_all_agg.balance_ba_inflow_amt,
    ft_cash_flow_all_agg.balance_ba_outflow_amt,
    ft_cash_flow_all_agg.balance_ba_netchange_amt,
    ft_cash_flow_all_agg.balance_ba_cur,
    ft_cash_flow_all_agg.balance_mc_prev,
    ft_cash_flow_all_agg.balance_mc_inflow_amt,
    ft_cash_flow_all_agg.balance_mc_outflow_amt,
    ft_cash_flow_all_agg.balance_mc_netchange_amt,
    ft_cash_flow_all_agg.balance_mc_cur,
    ft_cash_flow_all_agg.balance_total_savings_and_inv_cur,
    ft_cash_flow_all_agg.out_cards_cash_amt,
    ft_cash_flow_all_agg.out_cards_pos_amt,
    ft_cash_flow_all_agg.out_cards_p2p_to_sber_amt,
    ft_cash_flow_all_agg.out_cards_p2p_to_other_banks_amt,
    ft_cash_flow_all_agg.out_cards_m2m_amt,
    ft_cash_flow_all_agg.out_cards_loan_amt,
    ft_cash_flow_all_agg.out_cards_invest_amt,
    ft_cash_flow_all_agg.out_cards_lc_amt,
    ft_cash_flow_all_agg.out_cards_orgs_amt,
    ft_cash_flow_all_agg.out_cards_other_amt,
    ft_cash_flow_all_agg.out_deps_cash_amt,
    ft_cash_flow_all_agg.out_deps_p2p_to_sber_amt,
    ft_cash_flow_all_agg.out_deps_p2p_to_other_banks_amt,
    ft_cash_flow_all_agg.out_deps_loan_amt,
    ft_cash_flow_all_agg.out_deps_invest_amt,
    ft_cash_flow_all_agg.out_deps_lc_amt,
    ft_cash_flow_all_agg.out_deps_orgs_amt,
    ft_cash_flow_all_agg.out_deps_other_amt,
    ft_cash_flow_all_agg.out_total_cash_amt,
    ft_cash_flow_all_agg.out_total_p2p_to_sber_amt,
    ft_cash_flow_all_agg.out_total_p2p_to_other_banks_amt,
    ft_cash_flow_all_agg.out_total_loan_amt,
    ft_cash_flow_all_agg.out_total_invest_amt,
    ft_cash_flow_all_agg.out_total_lc_amt,
    ft_cash_flow_all_agg.out_total_orgs_amt,
    ft_cash_flow_all_agg.out_total_other_amt,
    ft_cash_flow_all_agg.out_total_spends,
    ft_cash_flow_all_agg.out_total_transfers,
    ft_cash_flow_all_agg.out_total,
    ft_cash_flow_all_agg.cc_limit_total,
    ft_cash_flow_all_agg.cc_limit_available,
    ft_cash_flow_all_agg.cc_debt_prev,
    ft_cash_flow_all_agg.cc_inflow_amt,
    ft_cash_flow_all_agg.cc_outflow_amt,
    ft_cash_flow_all_agg.cc_intrest_payments_amt,
    ft_cash_flow_all_agg.cc_flow_net_change_amt,
    ft_cash_flow_all_agg.cc_debt_cur,
    ft_cash_flow_all_agg.cc_debt_net_change,
    ft_cash_flow_all_agg.cc_balance_own_amt,
    ft_cash_flow_all_agg.cc_overdue_amt,
    ft_cash_flow_all_agg.pl_debt_prev,
    ft_cash_flow_all_agg.pl_inflow_amt,
    ft_cash_flow_all_agg.pl_outflow_amt,
    ft_cash_flow_all_agg.pl_flow_net_change,
    ft_cash_flow_all_agg.pl_debt_cur,
    ft_cash_flow_all_agg.pl_debt_net_change,
    ft_cash_flow_all_agg.mg_debt_prev,
    ft_cash_flow_all_agg.mg_inflow_amt,
    ft_cash_flow_all_agg.mg_outflow_amt,
    ft_cash_flow_all_agg.mg_flow_net_change,
    ft_cash_flow_all_agg.mg_debt_cur,
    ft_cash_flow_all_agg.mg_debt_net_change,
    ft_cash_flow_all_agg.debt_total_cur,
    ft_cash_flow_all_agg.otf_total_spend_amt,
    ft_cash_flow_all_agg.otf_total_move_amt,
    ft_cash_flow_all_agg.balance_td_net_change_amt,
    ft_cash_flow_all_agg.balance_td_net_change_percent,
    ft_cash_flow_all_agg.total_money_withdrawal,
    ft_cash_flow_all_agg.churn_dep_segment_id,
    ft_cash_flow_all_agg.churn_dep_amt,
    ft_cash_flow_all_agg.in_sbp_m2m_amt,
    ft_cash_flow_all_agg.out_sbp_m2m_amt,
    ft_cash_flow_all_agg.out_sbp_m2m_pull_amt,
    ft_cash_flow_all_agg.out_pprb_transfer_other_banks_amt
   FROM s_grnplm_vd_rozn_ss_core.ft_cash_flow_all_agg;


-- source: greenplum/scripts/core_dm/view/ft_custepk_epkid_2_finalepkid.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.ft_custepk_epkid_2_finalepkid (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.ft_custepk_epkid_2_finalepkid
AS SELECT x.actual_epk_id,
    x.merge_epk_id
   FROM ( SELECT stg_custepk_epkid_2_finalepkid.actual_epk_id,
            stg_custepk_epkid_2_finalepkid.merge_epk_id,
            count(stg_custepk_epkid_2_finalepkid.actual_epk_id) OVER (PARTITION BY stg_custepk_epkid_2_finalepkid.merge_epk_id) AS rn
           FROM s_grnplm_vd_rozn_ss_stg.stg_custepk_epkid_2_finalepkid) x
  WHERE x.rn = 1;


-- source: greenplum/scripts/core_dm/view/ft_payroll_jup.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.ft_payroll_jup (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.ft_payroll_jup
AS SELECT basis.epk_id,
    basis.targetday,
    basis.id_mega,
    basis.osb_num,
    basis.vsp_num_dpc,
    basis.partyinn,
    basis.account_num_dpc,
    basis.amount,
    basis.enrollment_type,
    basis.typecode,
    basis.purpose,
    basis.contract_num,
    basis.contract_date
   FROM s_grnplm_vd_rozn_ss_core.ft_payroll_jup basis;


-- source: greenplum/scripts/exchange/view/ft_pens_pre_result_agg.sql
-- object: s_grnplm_vd_rozn_ss_exchange.ft_pens_pre_result_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.ft_pens_pre_result_agg
AS SELECT ft_pens_pre_result_agg.report_dt,
    ft_pens_pre_result_agg.epk_id,
    ft_pens_pre_result_agg.age_group,
    ft_pens_pre_result_agg.sex,
    ft_pens_pre_result_agg.seg_age,
    ft_pens_pre_result_agg.segment_money,
    ft_pens_pre_result_agg.pens_pred_pens,
    ft_pens_pre_result_agg.flg_n2b,
    ft_pens_pre_result_agg.flg_act,
    ft_pens_pre_result_agg.flg_zp,
    ft_pens_pre_result_agg.death_flg,
    ft_pens_pre_result_agg.flg_age_pens,
    ft_pens_pre_result_agg.flg_social_pens,
    ft_pens_pre_result_agg.flg_disable_pens,
    ft_pens_pre_result_agg.flg_nakop_pens,
    ft_pens_pre_result_agg.first_date,
    ft_pens_pre_result_agg.last_date,
    ft_pens_pre_result_agg.cnt_total,
    ft_pens_pre_result_agg.amount_age,
    ft_pens_pre_result_agg.amount_social,
    ft_pens_pre_result_agg.amount_disable,
    ft_pens_pre_result_agg.amount_nakop,
    ft_pens_pre_result_agg.segm_general,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.ft_pens_pre_result_agg;


-- source: greenplum/scripts/reports/view/ft_special_needs_epk.sql
-- object: s_grnplm_vd_rozn_ss_reports.ft_special_needs_epk (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.ft_special_needs_epk
AS SELECT a.attrib_name,
    a.attrib_param,
    a.pokaz_attrib,
    a.pokaz_type,
    a.param_type,
    a.report_dt,
    a.tvalue::real AS tvalue
   FROM ( SELECT 'Спецпотребности'::text AS attrib_name,
            'Новые анкеты (всего)'::text AS attrib_param,
            daily.fm_name AS pokaz_attrib,
            'day'::text AS pokaz_type,
            'Факт'::text AS param_type,
            daily.report_dt,
            sum(daily.count) AS tvalue
           FROM ( SELECT ft_special_needs_epk.startdate::date AS report_dt,
                    ft_special_needs_epk.fm_name,
                    'Day'::text AS type,
                    count(DISTINCT ft_special_needs_epk.epk_id) AS count
                   FROM s_grnplm_vd_rozn_ss_core.ft_special_needs_epk
                  WHERE ft_special_needs_epk.skipdatetime::date = '9999-12-31'::date AND ft_special_needs_epk.cdci_name <> 'CRM Sibel'::text
                  GROUP BY ft_special_needs_epk.startdate::date, ft_special_needs_epk.fm_name, 'Day'::text) daily
          GROUP BY 'Спецпотребности'::text, 'Новые анкеты (всего)'::text, daily.fm_name, 'day'::text, 'Факт'::text, daily.report_dt) a
UNION ALL
 SELECT 'Спецпотребности'::text AS attrib_name,
    'Новые анкеты (всего)'::text AS attrib_param,
    weekly.fm_name AS pokaz_attrib,
    'week'::text AS pokaz_type,
    'Факт'::text AS param_type,
    weekly.report_dt::date AS report_dt,
    sum(weekly.count) AS tvalue
   FROM ( SELECT date_trunc('week'::text, ft_special_needs_epk.startdate::date::timestamp with time zone) + '6 days'::interval AS report_dt,
            ft_special_needs_epk.fm_name,
            'week'::text AS type,
            count(DISTINCT ft_special_needs_epk.epk_id) AS count
           FROM s_grnplm_vd_rozn_ss_core.ft_special_needs_epk
          WHERE ft_special_needs_epk.skipdatetime::date = '9999-12-31'::date AND ft_special_needs_epk.cdci_name <> 'CRM Sibel'::text
          GROUP BY date_trunc('week'::text, ft_special_needs_epk.startdate::date::timestamp with time zone) + '6 days'::interval, ft_special_needs_epk.fm_name, 'week'::text) weekly
  GROUP BY 'Спецпотребности'::text, 'Новые анкеты (всего)'::text, weekly.fm_name, 'week'::text, 'Факт'::text, weekly.report_dt::date
UNION ALL
 SELECT 'Спецпотребности'::text AS attrib_name,
    'Новые анкеты (всего)'::text AS attrib_param,
    monthly.fm_name AS pokaz_attrib,
    'month'::text AS pokaz_type,
    'Факт'::text AS param_type,
    monthly.report_dt,
    sum(monthly.count) AS tvalue
   FROM ( SELECT last_day(ft_special_needs_epk.startdate)::date AS report_dt,
            ft_special_needs_epk.fm_name,
            'month'::text AS type,
            count(DISTINCT ft_special_needs_epk.epk_id) AS count
           FROM s_grnplm_vd_rozn_ss_core.ft_special_needs_epk
          WHERE ft_special_needs_epk.skipdatetime::date = '9999-12-31'::date AND ft_special_needs_epk.cdci_name <> 'CRM Sibel'::text
          GROUP BY last_day(ft_special_needs_epk.startdate)::date, ft_special_needs_epk.fm_name, 'month'::text) monthly
  GROUP BY 'Спецпотребности'::text, 'Новые анкеты (всего)'::text, monthly.fm_name, 'month'::text, 'Факт'::text, monthly.report_dt
UNION ALL
 SELECT 'Спецпотребности'::text AS attrib_name,
    'Новые анкеты (накопительным всего)'::text AS attrib_param,
    'Накоп'::text AS pokaz_attrib,
    'month'::text AS pokaz_type,
    'Факт'::text AS param_type,
    goo.report_dt,
    sum(goo.countat) OVER (ORDER BY goo.report_dt ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS tvalue
   FROM ( SELECT foo.report_dt,
            sum(foo.count) AS countat
           FROM ( SELECT last_day(ft_special_needs_epk.startdate)::date AS report_dt,
                    ft_special_needs_epk.fm_name,
                    'month'::text AS type,
                    count(DISTINCT ft_special_needs_epk.epk_id) AS count
                   FROM s_grnplm_vd_rozn_ss_core.ft_special_needs_epk
                  WHERE ft_special_needs_epk.skipdatetime::date = '9999-12-31'::date AND ft_special_needs_epk.cdci_name <> 'CRM Sibel'::text
                  GROUP BY last_day(ft_special_needs_epk.startdate)::date, ft_special_needs_epk.fm_name, 'month'::text) foo
          GROUP BY foo.report_dt) goo
UNION ALL
 SELECT 'Спецпотребности'::text AS attrib_name,
    'Новые анкеты (накопительным всего)'::text AS attrib_param,
    'Накоп'::text AS pokaz_attrib,
    'week'::text AS pokaz_type,
    'Факт'::text AS param_type,
    goo.report_dt::date AS report_dt,
    sum(goo.countat) OVER (ORDER BY goo.report_dt ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS tvalue
   FROM ( SELECT foo.report_dt,
            sum(foo.count) AS countat
           FROM ( SELECT date_trunc('week'::text, ft_special_needs_epk.startdate::date::timestamp with time zone) + '6 days'::interval AS report_dt,
                    ft_special_needs_epk.fm_name,
                    'week'::text AS type,
                    count(DISTINCT ft_special_needs_epk.epk_id) AS count
                   FROM s_grnplm_vd_rozn_ss_core.ft_special_needs_epk
                  WHERE ft_special_needs_epk.skipdatetime::date = '9999-12-31'::date AND ft_special_needs_epk.cdci_name <> 'CRM Sibel'::text
                  GROUP BY date_trunc('week'::text, ft_special_needs_epk.startdate::date::timestamp with time zone) + '6 days'::interval, ft_special_needs_epk.fm_name, 'week'::text) foo
          GROUP BY foo.report_dt) goo
UNION ALL
 SELECT 'Спецпотребности'::text AS attrib_name,
    'Новые анкеты (накопительным всего)'::text AS attrib_param,
    'Накоп'::text AS pokaz_attrib,
    'day'::text AS pokaz_type,
    'Факт'::text AS param_type,
    goo.report_dt,
    sum(goo.countat) OVER (ORDER BY goo.report_dt ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS tvalue
   FROM ( SELECT foo.report_dt,
            sum(foo.count) AS countat
           FROM ( SELECT ft_special_needs_epk.startdate::date AS report_dt,
                    ft_special_needs_epk.fm_name,
                    'Day'::text AS type,
                    count(DISTINCT ft_special_needs_epk.epk_id) AS count
                   FROM s_grnplm_vd_rozn_ss_core.ft_special_needs_epk
                  WHERE ft_special_needs_epk.skipdatetime::date = '9999-12-31'::date AND ft_special_needs_epk.cdci_name <> 'CRM Sibel'::text
                  GROUP BY ft_special_needs_epk.startdate::date, ft_special_needs_epk.fm_name, 'Day'::text) foo
          GROUP BY foo.report_dt) goo;


-- source: greenplum/scripts/exchange/view/ft_ss_hshtg_gp.sql
-- object: s_grnplm_vd_rozn_ss_exchange.ft_ss_hshtg_gp (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.ft_ss_hshtg_gp
AS SELECT pn_decoded.epk_id,
    pn_decoded.nsi_id::character varying(30) AS nsi_id,
    1::character varying(30) AS score_amt,
    'ft_gp_ss_mrk_hshtg'::character varying(30) AS source_code,
    (now() - '1 day'::interval)::timestamp without time zone AS report_ts,
    pn_decoded.row_insert_dt::timestamp(0) without time zone AS row_insert_ts,
    to_char(('now'::text::date - 1)::timestamp with time zone, 'YYYY-MM-DD'::text) AS report_dt,
    to_char(pn_decoded.row_insert_dt::timestamp with time zone, 'YYYY-MM-DD'::text) AS row_insert_dt,
    mod(pn_decoded.nsi_id, 10::bigint)::character varying(30) AS nsi_id_part
   FROM ( SELECT dm_cm.epk_id,
                CASE
                    WHEN dm_cm.marker_cd::text = 'RGS'::text THEN 34600::bigint
                    WHEN dm_cm.marker_cd::text = 'MZP'::text THEN 34601::bigint
                    WHEN dm_cm.marker_cd::text = 'GPK'::text THEN 14208::bigint
                    WHEN dm_cm.marker_cd::text = 'INP'::text THEN 14209::bigint
                    WHEN dm_cm.marker_cd::text = 'SCH'::text THEN 14227::bigint
                    WHEN dm_cm.marker_cd::text = 'CO1'::text THEN 34602::bigint
                    WHEN dm_cm.marker_cd::text = 'BMM'::text THEN 14226::bigint
                    WHEN dm_cm.marker_cd::text = 'PCA'::text THEN 14206::bigint
                    WHEN dm_cm.marker_cd::text = 'AMS'::text THEN 39094::bigint
                    WHEN dm_cm.marker_cd::text = 'SP3'::text THEN 39246::bigint
                    WHEN dm_cm.marker_cd::text = 'SF3'::text THEN 39247::bigint
                    WHEN dm_cm.marker_cd::text = 'PB3'::text THEN 39248::bigint
                    WHEN dm_cm.marker_cd::text = 'SP4'::text THEN 40062::bigint
                    WHEN dm_cm.marker_cd::text = 'CO2'::text THEN 40063::bigint
                    WHEN dm_cm.marker_cd::text = 'CO3'::text THEN 40064::bigint
                    WHEN dm_cm.marker_cd::text = 'CO4'::text THEN 40065::bigint
                    WHEN dm_cm.marker_cd::text = 'CO5'::text THEN 41356::bigint
                    WHEN dm_cm.marker_cd::text = 'CO6'::text THEN 41357::bigint
                    WHEN dm_cm.marker_cd::text = 'CO7'::text THEN 41365::bigint
                    WHEN dm_cm.marker_cd::text = 'MET'::text THEN 40477::bigint
                    WHEN dm_cm.marker_cd::text = 'RKO'::text THEN 41227::bigint
                    WHEN dm_cm.marker_cd::text = 'PT1'::text THEN 41510::bigint
                    WHEN dm_cm.marker_cd::text = 'VP'::text THEN 41623::bigint
                    WHEN dm_cm.marker_cd::text = 'VBD'::text THEN 41531::bigint
                    WHEN dm_cm.marker_cd::text = 'VBDK'::text THEN 41624::bigint
                    WHEN dm_cm.marker_cd::text = 'PRP'::text THEN 40953::bigint
                    ELSE NULL::bigint
                END AS nsi_id,
            max(dm_cm.last_upd_dt) OVER () AS row_insert_dt,
            dm_cm.start_dt,
            dm_cm.end_dt
           FROM s_grnplm_vd_rozn_ss_core.dm_client_marker dm_cm
          WHERE 1 = 1 AND dm_cm.end_dt >= 'now'::text::date AND (dm_cm.marker_cd::text = ANY (ARRAY['RGS'::text, 'MZP'::text, 'GPK'::text, 'INP'::text, 'SCH'::text, 'CO1'::text, 'BMM'::text, 'PCA'::text, 'AMS'::text, 'SP3'::text, 'SF3'::text, 'PB3'::text, 'SP4'::text, 'CO2'::text, 'CO3'::text, 'CO4'::text, 'CO5'::text, 'CO6'::text, 'CO7'::text, 'MET'::text, 'RKO'::text, 'PT1'::text, 'VP'::text, 'VBD'::text, 'VBDK'::text, 'PRP'::text]))) pn_decoded
  GROUP BY pn_decoded.epk_id, pn_decoded.nsi_id::character varying(30), 1::character varying(30), 'ft_gp_ss_mrk_hshtg'::character varying(30), (now() - '1 day'::interval)::timestamp without time zone, pn_decoded.row_insert_dt::timestamp(0) without time zone, to_char(('now'::text::date - 1)::timestamp with time zone, 'YYYY-MM-DD'::text), to_char(pn_decoded.row_insert_dt::timestamp with time zone, 'YYYY-MM-DD'::text), mod(pn_decoded.nsi_id, 10::bigint)::character varying(30);


-- source: greenplum/scripts/core_dm/view/ft_strategic_segment.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.ft_strategic_segment (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.ft_strategic_segment
AS SELECT ft.report_dt,
    ft.epk_id,
    segm.segm_name AS segment_name,
    subsegm.segm_subsegment_name AS subsegment_name
   FROM s_grnplm_vd_rozn_ss_core.ft_strategic_segment ft
     JOIN s_grnplm_vd_rozn_ss_core.ref_segments segm ON ft.segm_id = segm.segm_id AND (segm.segm_name <> ALL (ARRAY['MILITARY'::text, 'MILITARY PENS'::text, 'GOV'::text]))
     LEFT JOIN s_grnplm_vd_rozn_ss_core.ref_subsegments subsegm ON subsegm.segm_id = segm.segm_id AND ft.subsegment_id = subsegm.segm_subsegment_id;


-- source: greenplum/scripts/exchange/view/ft_strategic_segment.sql
-- object: s_grnplm_vd_rozn_ss_exchange.ft_strategic_segment (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.ft_strategic_segment
AS SELECT ft.report_dt,
    ft.epk_id,
    segm.segm_name AS segment_name,
    subsegm.segm_subsegment_name AS subsegment_name
   FROM s_grnplm_vd_rozn_ss_core.ft_strategic_segment ft
     JOIN s_grnplm_vd_rozn_ss_core.ref_segments segm ON ft.segm_id = segm.segm_id AND (segm.segm_name <> ALL (ARRAY['MILITARY'::text, 'MILITARY PENS'::text, 'MILITARY AND MP'::text, 'GOV'::text]))
     LEFT JOIN s_grnplm_vd_rozn_ss_core.ref_subsegments subsegm ON subsegm.segm_id = segm.segm_id AND ft.subsegment_id = subsegm.segm_subsegment_id;


-- source: greenplum/scripts/exchange/view/ft_strategic_segment_aggr.sql
-- object: s_grnplm_vd_rozn_ss_exchange.ft_strategic_segment_aggr (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.ft_strategic_segment_aggr
AS SELECT ft.report_dt,
    segm.segm_name AS segment_name,
    subsegm.segm_subsegment_name AS subsegment_name,
    count(1) AS cnt
   FROM s_grnplm_vd_rozn_ss_core.ft_strategic_segment ft
     JOIN s_grnplm_vd_rozn_ss_core.ref_segments segm ON ft.segm_id = segm.segm_id
     LEFT JOIN s_grnplm_vd_rozn_ss_core.ref_subsegments subsegm ON subsegm.segm_id = segm.segm_id AND ft.subsegment_id = subsegm.segm_subsegment_id
  GROUP BY ft.report_dt, segm.segm_name, subsegm.segm_subsegment_name;


-- source: greenplum/scripts/reports/view/jira_sigma_alpha_releases.sql
-- object: s_grnplm_vd_rozn_ss_reports.jira_sigma_alpha_releases (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.jira_sigma_alpha_releases
AS SELECT jira_sigma_alpha_releases.block,
    jira_sigma_alpha_releases.dit,
    jira_sigma_alpha_releases.tribe,
    jira_sigma_alpha_releases.team,
    jira_sigma_alpha_releases.product,
    jira_sigma_alpha_releases.project_name,
    jira_sigma_alpha_releases.release_num,
    jira_sigma_alpha_releases.release_url,
    jira_sigma_alpha_releases.release_topic,
    jira_sigma_alpha_releases.release_created,
    jira_sigma_alpha_releases.release_status,
    jira_sigma_alpha_releases.it_object_num,
    jira_sigma_alpha_releases.it_object_name,
    jira_sigma_alpha_releases.platform_sber,
    jira_sigma_alpha_releases.ci_num,
    jira_sigma_alpha_releases.ci_name,
    jira_sigma_alpha_releases.release_type,
    jira_sigma_alpha_releases.date_prom_install,
    jira_sigma_alpha_releases.description,
    jira_sigma_alpha_releases.reporter,
    jira_sigma_alpha_releases.assignee,
    jira_sigma_alpha_releases.rov_num,
    jira_sigma_alpha_releases.rov_url,
    jira_sigma_alpha_releases.rov_topic,
    jira_sigma_alpha_releases.rov_status,
    jira_sigma_alpha_releases.start_dt_integration,
    jira_sigma_alpha_releases.end_dt_integration,
    jira_sigma_alpha_releases.rov_dt_update,
    jira_sigma_alpha_releases.providing_unit_block,
    jira_sigma_alpha_releases.providing_unit_detail,
    jira_sigma_alpha_releases.unavailability_servers,
    jira_sigma_alpha_releases.fio_it_manager,
    jira_sigma_alpha_releases.internal_email_manager,
    jira_sigma_alpha_releases.external_email_manager,
    jira_sigma_alpha_releases.time_unavailability,
    jira_sigma_alpha_releases.start_dt_unavailability,
    jira_sigma_alpha_releases.end_dt_unavailability,
    jira_sigma_alpha_releases.flg_dt_unavailability_correction
   FROM s_grnplm_vd_rozn_ss_core.jira_sigma_alpha_releases;


-- source: greenplum/scripts/reports/view/navi_agg_params_d.sql
-- object: s_grnplm_vd_rozn_ss_reports.navi_agg_params_d (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.navi_agg_params_d
AS SELECT ft_navi_agg_params_d.report_dt,
    ft_navi_agg_params_d.period,
    ft_navi_agg_params_d.param_name,
    ft_navi_agg_params_d.sub_param,
    ft_navi_agg_params_d.param,
    ft_navi_agg_params_d.kid_flg,
    ft_navi_agg_params_d.fvalue
   FROM s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_d;


-- source: greenplum/scripts/reports/view/navi_agg_params_m.sql
-- object: s_grnplm_vd_rozn_ss_reports.navi_agg_params_m (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.navi_agg_params_m
AS SELECT ft_navi_agg_params_m.report_dt,
    ft_navi_agg_params_m.period,
    ft_navi_agg_params_m.param_name,
    ft_navi_agg_params_m.sub_param,
    ft_navi_agg_params_m.param,
    ft_navi_agg_params_m.kid_flg,
    ft_navi_agg_params_m.fvalue
   FROM s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_m;


-- source: greenplum/scripts/reports/view/navi_agg_params_w.sql
-- object: s_grnplm_vd_rozn_ss_reports.navi_agg_params_w (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.navi_agg_params_w
AS SELECT ft_navi_agg_params_w.report_dt,
    ft_navi_agg_params_w.period,
    ft_navi_agg_params_w.param_name,
    ft_navi_agg_params_w.sub_param,
    ft_navi_agg_params_w.param,
    ft_navi_agg_params_w.kid_flg,
    ft_navi_agg_params_w.fvalue
   FROM s_grnplm_vd_rozn_ss_core.ft_navi_agg_params_w;


-- source: greenplum/scripts/exchange/view/pens_pre_result_gosb.sql
-- object: s_grnplm_vd_rozn_ss_exchange.pens_pre_result_gosb (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.pens_pre_result_gosb
AS SELECT t1.report_dt,
    t1.epk_id,
    t1.age_group,
    t1.sex,
    t1.seg_age,
    t1.segment_money,
    t1.segm_general,
    t1.flg_n2b,
    t1.pens_pred_pens,
    t1.flg_act,
    t1.flg_zp,
    t1.death_flg,
    t1.flg_age_pens,
    t1.flg_social_pens,
    t1.flg_disable_pens,
    t1.flg_nakop_pens,
    t1.one_pay,
    t1.dep_product_cat_cd,
    t1.product_name,
    t1.region_bank_name,
    t1.gosb_name,
    t1.product_rank,
    t1.amount,
    t1.amount_age,
    t1.amount_social,
    t1.amount_disable,
    t1.amount_nakop,
    t1.single_payment_type_client,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.pens_pre_result_gosb t1;


-- source: greenplum/scripts/exchange/view/pens_pre_result_gosb_agg.sql
-- object: s_grnplm_vd_rozn_ss_exchange.pens_pre_result_gosb_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.pens_pre_result_gosb_agg
AS SELECT pens.report_dt,
    names.tb_cd AS tb,
    names.osb_cd AS gosb,
    pens.gosb_name,
    sum(pens.amount) AS amount
   FROM s_grnplm_vd_rozn_ss_exchange.pens_pre_result_gosb pens
     LEFT JOIN s_grnplm_vd_rozn_ss_core.ref_devision_gosb_names names ON pens.gosb_name::text = names.gosb_name::text AND pens.region_bank_name::text = names.region_bank_name::text
  GROUP BY pens.report_dt, names.tb_cd, pens.region_bank_name, names.osb_cd, pens.gosb_name;


-- source: greenplum/scripts/core_dm/view/rep_pens_churn_agg.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.rep_pens_churn_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.rep_pens_churn_agg
AS SELECT t1.report_dt,
    t1.epk_id,
    s_grnplm_vd_rozn_ss_core.srv_last_day((t1.last_date + '1 mon'::interval)::date) AS month_churn,
    t1.age_group,
    t1.sex,
    t1.segm_general,
    t1.pens_pred_pens,
    t1.flg_act,
    t1.flg_zp,
    t1.death_flg,
    t1.flg_age_pens,
    t1.flg_social_pens,
    t1.flg_disable_pens,
    t1.dep_product_cat_cd,
    t1.product_name,
    t1.region_bank_name AS tb_name,
    t1.gosb_name,
    t1.product_rank
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn t1
  WHERE t1.mnth_btw_name::text = 'ottok'::text;


-- source: greenplum/scripts/exchange/view/rep_pens_churn_agg.sql
-- object: s_grnplm_vd_rozn_ss_exchange.rep_pens_churn_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.rep_pens_churn_agg
AS SELECT t1.report_dt,
    t1.epk_id,
    s_grnplm_vd_rozn_ss_core.srv_last_day((t1.last_date + '1 mon'::interval)::date) AS month_churn,
    t1.age_group,
    t1.sex,
    t1.segm_general,
    t1.pens_pred_pens,
    t1.flg_act,
    t1.flg_zp,
    t1.death_flg,
    t1.flg_age_pens,
    t1.flg_social_pens,
    t1.flg_disable_pens,
    t1.flg_nakop_pens,
    t1.dep_product_cat_cd,
    t1.product_name,
    t1.region_bank_name AS tb_name,
    t1.gosb_name,
    t1.product_rank,
        CASE
            WHEN t3.num_mnth_nopay >= 3 AND t3.num_mnth_nopay <= 12 THEN 'react_4_12'::text
            WHEN t3.num_mnth_nopay > 12 THEN 'react_over_12'::text
            ELSE NULL::text
        END AS react_flg,
    t1.pfr_code_changed,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn t1
     LEFT JOIN s_grnplm_vd_rozn_ss_core.rep_pens_events_mnth t2 ON t2.epk_id = t1.epk_id AND t2.report_dt > t1.report_dt AND t2.num_mnth_nopay = 0
     LEFT JOIN s_grnplm_vd_rozn_ss_core.rep_pens_events_mnth t3 ON t3.epk_id = t1.epk_id AND t3.report_dt >= t1.report_dt AND t3.num_mnth_nopay >= 3 AND t3.report_dt < t2.report_dt
  WHERE t1.mnth_btw_name::text = 'ottok'::text
  GROUP BY t1.report_dt, t1.epk_id, s_grnplm_vd_rozn_ss_core.srv_last_day((t1.last_date + '1 mon'::interval)::date), t1.age_group, t1.sex, t1.segm_general, t1.pens_pred_pens, t1.flg_act, t1.flg_zp, t1.death_flg, t1.flg_age_pens, t1.flg_social_pens, t1.flg_disable_pens,t1.flg_nakop_pens, t1.dep_product_cat_cd, t1.product_name, t1.region_bank_name, t1.gosb_name, t1.product_rank,
        CASE
            WHEN t3.num_mnth_nopay >= 3 AND t3.num_mnth_nopay <= 12 THEN 'react_4_12'::text
            WHEN t3.num_mnth_nopay > 12 THEN 'react_over_12'::text
            ELSE NULL::text
        END, t1.pfr_code_changed,
        CASE
             WHEN pens_pred_pens IS TRUE THEN 'age_pens'
             WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
             WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
             WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
        END;



-- source: greenplum/scripts/reports/view/rep_pens_churn_dash.sql
-- object: s_grnplm_vd_rozn_ss_reports.rep_pens_churn_dash (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.rep_pens_churn_dash
AS SELECT pens_influx_churn.report_dt,
    pens_influx_churn.last_date AS month_churn,
    pens_influx_churn.age_group,
    pens_influx_churn.sex,
    pens_influx_churn.segm_general,
    pens_influx_churn.flg_act,
    pens_influx_churn.flg_zp,
    pens_influx_churn.death_flg,
    pens_influx_churn.dep_product_cat_cd,
    pens_influx_churn.product_name,
    pens_influx_churn.region_bank_name AS tb_name,
    pens_influx_churn.gosb_name,
    pens_influx_churn.product_rank,
    bool_or(pens_influx_churn.pens_pred_pens) AS pens_pred_pens,
    bool_or(pens_influx_churn.flg_age_pens) AS flg_age_pens,
    bool_or(pens_influx_churn.flg_social_pens) AS flg_social_pens,
    bool_or(pens_influx_churn.flg_disable_pens) AS flg_disable_pens,
    bool_or(pens_influx_churn.flg_nakop_pens) AS flg_nakop_pens,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn
  WHERE pens_influx_churn.mnth_btw_name::text = 'ottok'::text
  GROUP BY pens_influx_churn.report_dt, pens_influx_churn.last_date, pens_influx_churn.age_group, pens_influx_churn.sex, pens_influx_churn.segm_general, pens_influx_churn.flg_act, pens_influx_churn.flg_zp, pens_influx_churn.death_flg, pens_influx_churn.dep_product_cat_cd, pens_influx_churn.product_name, pens_influx_churn.region_bank_name, pens_influx_churn.gosb_name, pens_influx_churn.product_rank,
      CASE
             WHEN pens_pred_pens IS TRUE THEN 'age_pens'
             WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
             WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
             WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
      END;


-- source: greenplum/scripts/reports/view/rep_pens_dash.sql
-- object: s_grnplm_vd_rozn_ss_reports.rep_pens_dash (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.rep_pens_dash
AS SELECT rep_pens_operational_agg.report_dt,
    rep_pens_operational_agg.age_group,
    rep_pens_operational_agg.sex,
    rep_pens_operational_agg.seg_age,
    rep_pens_operational_agg.segment_money,
    rep_pens_operational_agg.pens_pred_pens,
    rep_pens_operational_agg.flg_n2b,
    rep_pens_operational_agg.flg_act,
    rep_pens_operational_agg.flg_zp,
    rep_pens_operational_agg.death_flg,
    rep_pens_operational_agg.flg_age_pens,
    rep_pens_operational_agg.flg_social_pens,
    rep_pens_operational_agg.flg_disable_pens,
    rep_pens_operational_agg.flg_nakop_pens,
    rep_pens_operational_agg.one_pay,
    rep_pens_operational_agg.cnt_total,
    rep_pens_operational_agg.amount_age,
    rep_pens_operational_agg.amount_social,
    rep_pens_operational_agg.amount_disable,
    rep_pens_operational_agg.amount_nakop,
    rep_pens_operational_agg.segm_general,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.rep_pens_operational_agg;


-- source: greenplum/scripts/reports/view/rep_pens_dash_gosb.sql
-- object: s_grnplm_vd_rozn_ss_reports.rep_pens_dash_gosb (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.rep_pens_dash_gosb
AS SELECT rep_pens_gosb_agg.report_dt,
    rep_pens_gosb_agg.age_group,
    rep_pens_gosb_agg.sex,
    rep_pens_gosb_agg.seg_age,
    rep_pens_gosb_agg.segment_money,
    rep_pens_gosb_agg.flg_n2b,
    rep_pens_gosb_agg.pens_pred_pens,
    rep_pens_gosb_agg.flg_act,
    rep_pens_gosb_agg.flg_zp,
    rep_pens_gosb_agg.death_flg,
    rep_pens_gosb_agg.flg_age_pens,
    rep_pens_gosb_agg.flg_social_pens,
    rep_pens_gosb_agg.flg_disable_pens,
    rep_pens_gosb_agg.flg_nakop_pens,
    rep_pens_gosb_agg.one_pay,
    rep_pens_gosb_agg.dep_product_cat_cd,
    rep_pens_gosb_agg.product_name,
    rep_pens_gosb_agg.region_bank_name,
    rep_pens_gosb_agg.gosb_name,
    rep_pens_gosb_agg.product_rank,
    rep_pens_gosb_agg.segm_general,
    rep_pens_gosb_agg.amount_age,
    rep_pens_gosb_agg.amount_social,
    rep_pens_gosb_agg.amount_disable,
    rep_pens_gosb_agg.amount_nakop,
    rep_pens_gosb_agg.cnt,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.rep_pens_gosb_agg;


-- source: greenplum/scripts/exchange/view/rep_pens_events.sql
-- object: s_grnplm_vd_rozn_ss_exchange.rep_pens_events (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.rep_pens_events
AS SELECT rep_pens_events_mnth.report_dt,
    rep_pens_events_mnth.epk_id,
    rep_pens_events_mnth.num_mnth_nopay
   FROM s_grnplm_vd_rozn_ss_core.rep_pens_events_mnth;


-- source: greenplum/scripts/core_dm/view/rep_pens_grayzone_agg.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.rep_pens_grayzone_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.rep_pens_grayzone_agg
AS SELECT pens_influx_churn.report_dt,
    pens_influx_churn.epk_id,
    pens_influx_churn.last_date AS month_grayz,
    pens_influx_churn.num_mnth_nopay AS grayzon_mnth,
    pens_influx_churn.age_group,
    pens_influx_churn.sex,
    pens_influx_churn.segm_general,
    pens_influx_churn.pens_pred_pens,
    pens_influx_churn.flg_act,
    pens_influx_churn.flg_zp,
    pens_influx_churn.death_flg,
    pens_influx_churn.flg_age_pens,
    pens_influx_churn.flg_social_pens,
    pens_influx_churn.flg_disable_pens,
    pens_influx_churn.dep_product_cat_cd,
    pens_influx_churn.product_name,
    pens_influx_churn.region_bank_name AS tb_name,
    pens_influx_churn.gosb_name,
    pens_influx_churn.product_rank
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn
  WHERE pens_influx_churn.mnth_btw_name::text = 'grey_zone'::text;


-- source: greenplum/scripts/exchange/view/rep_pens_grayzone_agg.sql
-- object: s_grnplm_vd_rozn_ss_exchange.rep_pens_grayzone_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.rep_pens_grayzone_agg
AS SELECT pens_influx_churn.report_dt,
    pens_influx_churn.epk_id,
    pens_influx_churn.last_date AS month_grayz,
    pens_influx_churn.num_mnth_nopay AS grayzon_mnth,
    pens_influx_churn.age_group,
    pens_influx_churn.sex,
    pens_influx_churn.segm_general,
    pens_influx_churn.pens_pred_pens,
    pens_influx_churn.flg_act,
    pens_influx_churn.flg_zp,
    pens_influx_churn.death_flg,
    pens_influx_churn.flg_age_pens,
    pens_influx_churn.flg_social_pens,
    pens_influx_churn.flg_disable_pens,
    pens_influx_churn.flg_nakop_pens,
    pens_influx_churn.dep_product_cat_cd,
    pens_influx_churn.product_name,
    pens_influx_churn.region_bank_name AS tb_name,
    pens_influx_churn.gosb_name,
    pens_influx_churn.product_rank,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn
  WHERE pens_influx_churn.mnth_btw_name::text = 'grey_zone'::text;


-- source: greenplum/scripts/reports/view/rep_pens_grayzone_dash.sql
-- object: s_grnplm_vd_rozn_ss_reports.rep_pens_grayzone_dash (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.rep_pens_grayzone_dash
AS SELECT pens_influx_churn.report_dt,
    pens_influx_churn.last_date AS month_grayz,
    pens_influx_churn.num_mnth_nopay AS grayzon_mnth,
    pens_influx_churn.age_group,
    pens_influx_churn.sex,
    pens_influx_churn.segm_general,
    pens_influx_churn.flg_act,
    pens_influx_churn.flg_zp,
    pens_influx_churn.death_flg,
    pens_influx_churn.dep_product_cat_cd,
    pens_influx_churn.product_name,
    pens_influx_churn.region_bank_name AS tb_name,
    pens_influx_churn.gosb_name,
    pens_influx_churn.product_rank,
    bool_or(pens_influx_churn.pens_pred_pens) AS pens_pred_pens,
    bool_or(pens_influx_churn.flg_age_pens) AS flg_age_pens,
    bool_or(pens_influx_churn.flg_social_pens) AS flg_social_pens,
    bool_or(pens_influx_churn.flg_disable_pens) AS flg_disable_pens,
    bool_or(pens_influx_churn.flg_nakop_pens) AS flg_nakop_pens,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn
  WHERE pens_influx_churn.mnth_btw_name::text = 'grey_zone'::text
  GROUP BY pens_influx_churn.report_dt, pens_influx_churn.last_date, pens_influx_churn.num_mnth_nopay, pens_influx_churn.age_group, pens_influx_churn.sex, pens_influx_churn.segm_general, pens_influx_churn.flg_act, pens_influx_churn.flg_zp, pens_influx_churn.death_flg, pens_influx_churn.dep_product_cat_cd, pens_influx_churn.product_name, pens_influx_churn.region_bank_name, pens_influx_churn.gosb_name, pens_influx_churn.product_rank,
      CASE
             WHEN pens_pred_pens IS TRUE THEN 'age_pens'
             WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
             WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
             WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
      END;


-- source: greenplum/scripts/core_dm/view/rep_pens_influx_agg.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.rep_pens_influx_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.rep_pens_influx_agg
AS SELECT pens_influx_churn.report_dt,
    pens_influx_churn.last_date AS first_influx,
    pens_influx_churn.epk_id,
    pens_influx_churn.mnth_btw_name AS react_sign,
    pens_influx_churn.age_group,
    pens_influx_churn.sex,
    pens_influx_churn.segm_general,
    pens_influx_churn.flg_n2b,
    pens_influx_churn.pens_pred_pens,
    pens_influx_churn.flg_act,
    pens_influx_churn.flg_zp,
    pens_influx_churn.flg_age_pens,
    pens_influx_churn.flg_social_pens,
    pens_influx_churn.flg_disable_pens,
    pens_influx_churn.dep_product_cat_cd,
    pens_influx_churn.product_name,
    pens_influx_churn.region_bank_name AS tb_name,
    pens_influx_churn.gosb_name,
    pens_influx_churn.product_rank
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn
  WHERE pens_influx_churn.num_mnth_nopay = 0 AND pens_influx_churn.mnth_btw_name::text <> 'stab_base'::text;


-- source: greenplum/scripts/exchange/view/rep_pens_influx_agg.sql
-- object: s_grnplm_vd_rozn_ss_exchange.rep_pens_influx_agg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.rep_pens_influx_agg
AS SELECT pens_influx_churn.report_dt,
    pens_influx_churn.last_date AS first_influx,
    pens_influx_churn.epk_id,
    pens_influx_churn.mnth_btw_name AS react_sign,
    pens_influx_churn.age_group,
    pens_influx_churn.sex,
    pens_influx_churn.segm_general,
    pens_influx_churn.flg_n2b,
    pens_influx_churn.pens_pred_pens,
    pens_influx_churn.flg_act,
    pens_influx_churn.flg_zp,
    pens_influx_churn.flg_age_pens,
    pens_influx_churn.flg_social_pens,
    pens_influx_churn.flg_disable_pens,
    pens_influx_churn.flg_nakop_pens,
    pens_influx_churn.dep_product_cat_cd,
    pens_influx_churn.product_name,
    pens_influx_churn.region_bank_name AS tb_name,
    pens_influx_churn.gosb_name,
    pens_influx_churn.product_rank,
        CASE
            WHEN chnl.channel IS NULL THEN 'Автоназначение'::text
            ELSE chnl.channel
        END AS channel,
    CASE
           WHEN pens_influx_churn.pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_influx_churn.pens_pred_pens IS FALSE AND pens_influx_churn.flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_influx_churn.pens_pred_pens IS FALSE AND pens_influx_churn.flg_age_pens IS FALSE AND (pens_influx_churn.flg_social_pens IS TRUE OR pens_influx_churn.flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_influx_churn.pens_pred_pens IS FALSE AND pens_influx_churn.flg_nakop_pens IS TRUE AND pens_influx_churn.flg_age_pens IS FALSE AND pens_influx_churn.flg_social_pens IS FALSE AND pens_influx_churn.flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn pens_influx_churn
     LEFT JOIN s_grnplm_vd_rozn_ss_core.pens_appl_all_uniq_for_enter chnl ON pens_influx_churn.epk_id::text = chnl.epk_id::text AND pens_influx_churn.report_dt = chnl.month_pens AND chnl.rnk_ = 1
  WHERE pens_influx_churn.num_mnth_nopay = 0 AND pens_influx_churn.mnth_btw_name::text <> 'stab_base'::text;


-- source: greenplum/scripts/reports/view/rep_pens_influx_dash.sql
-- object: s_grnplm_vd_rozn_ss_reports.rep_pens_influx_dash (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.rep_pens_influx_dash
AS SELECT pens_influx_churn.report_dt,
    pens_influx_churn.age_group,
    pens_influx_churn.sex,
    pens_influx_churn.segm_general,
    pens_influx_churn.flg_act,
    pens_influx_churn.flg_zp,
    pens_influx_churn.dep_product_cat_cd,
    pens_influx_churn.product_name,
    pens_influx_churn.region_bank_name AS tb_name,
    pens_influx_churn.gosb_name,
    pens_influx_churn.mnth_btw_name AS react_sign,
    pens_influx_churn.product_rank,
    bool_or(pens_influx_churn.flg_n2b) AS flg_n2b,
    bool_or(pens_influx_churn.pens_pred_pens) AS pens_pred_pens,
    bool_or(pens_influx_churn.flg_age_pens) AS flg_age_pens,
    bool_or(pens_influx_churn.flg_social_pens) AS flg_social_pens,
    bool_or(pens_influx_churn.flg_disable_pens) AS flg_disable_pens,
    bool_or(pens_influx_churn.flg_nakop_pens) AS flg_nakop_pens,
    CASE
           WHEN pens_pred_pens IS TRUE THEN 'age_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
           WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
           WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
    END AS class_pens
   FROM s_grnplm_vd_rozn_ss_core.pens_influx_churn
  WHERE pens_influx_churn.num_mnth_nopay = 0 AND pens_influx_churn.mnth_btw_name::text <> 'stab_base'::text
  GROUP BY pens_influx_churn.report_dt, pens_influx_churn.age_group, pens_influx_churn.sex, pens_influx_churn.segm_general, pens_influx_churn.flg_act, pens_influx_churn.flg_zp, pens_influx_churn.dep_product_cat_cd, pens_influx_churn.product_name, pens_influx_churn.region_bank_name, pens_influx_churn.gosb_name, pens_influx_churn.mnth_btw_name, pens_influx_churn.product_rank,
      CASE
             WHEN pens_pred_pens IS TRUE THEN 'age_pens'
             WHEN pens_pred_pens IS FALSE AND flg_age_pens IS TRUE THEN 'early_pens'
             WHEN pens_pred_pens IS FALSE AND flg_age_pens IS FALSE AND (flg_social_pens IS TRUE OR flg_disable_pens IS TRUE) THEN 'social_pens'
             WHEN pens_pred_pens IS FALSE AND flg_nakop_pens IS TRUE AND flg_age_pens IS FALSE AND flg_social_pens IS FALSE AND flg_disable_pens IS FALSE THEN 'nakop_pens'
      END;


-- source: greenplum/scripts/exchange/view/rep_pens_payroll_pfr_mpp.sql
-- object: s_grnplm_vd_rozn_ss_exchange.rep_pens_payroll_pfr_mpp (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.rep_pens_payroll_pfr_mpp
AS SELECT ft_payroll_pfr_mpp.txn_cod_id,
    ft_payroll_pfr_mpp.targetday,
    ft_payroll_pfr_mpp.epk_id,
    ft_payroll_pfr_mpp.amount,
    ft_payroll_pfr_mpp.type_pf,
    ft_payroll_pfr_mpp.inn_organization,
    ft_payroll_pfr_mpp.contract_num,
    ft_payroll_pfr_mpp.contract_date,
    ft_payroll_pfr_mpp.account,
    ft_payroll_pfr_mpp.tb,
    ft_payroll_pfr_mpp.osb_num,
    ft_payroll_pfr_mpp.vsp,
    ft_payroll_pfr_mpp.tb_open,
    ft_payroll_pfr_mpp.osb_open,
    ft_payroll_pfr_mpp.vsp_open,
    ft_payroll_pfr_mpp.dep_product_cat_cd,
    ft_payroll_pfr_mpp.agrmnt_dep_prod_true_group_name,
    ft_payroll_pfr_mpp.card_number,
    ft_payroll_pfr_mpp.type_pens,
    ft_payroll_pfr_mpp.type_code
   FROM s_grnplm_vd_rozn_ss_core.ft_payroll_pfr_mpp;


-- source: greenplum/scripts/reports/view/_old_rep_segments_penetration.sql
-- object: s_grnplm_vd_rozn_ss_reports.rep_segments_penetration (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.rep_segments_penetration
AS SELECT rep_segments_penetration.report_dt,
    rep_segments_penetration.seg_client_rb_segment_cd,
    rep_segments_penetration.seg_age_segment,
    rep_segments_penetration.seg_service_channel_cd,
    rep_segments_penetration.tp_active_kind_cd,
    rep_segments_penetration.new_segmentation_detail,
    rep_segments_penetration.disable_flag,
    rep_segments_penetration.parent_segm_flag,
    rep_segments_penetration.foreign_flag,
    rep_segments_penetration.rgs_militpens_flag,
    rep_segments_penetration.budzh_flag,
    rep_segments_penetration.rgs_militpens_holding_nm,
    rep_segments_penetration.budzh_holding_nm,
    rep_segments_penetration.sbrf_employee_flag,
    rep_segments_penetration.special_solution_segm,
    rep_segments_penetration.tb_flag,
    rep_segments_penetration.gosb_flag,
    rep_segments_penetration.payroll_flag,
    rep_segments_penetration.moscow_sitizen_flag,
    rep_segments_penetration.act_dc,
    rep_segments_penetration.act_cc,
    rep_segments_penetration.act_sbol,
    rep_segments_penetration.act_sbol_mp,
    rep_segments_penetration.act_cbol_web,
    rep_segments_penetration.act_sbol_atm,
    rep_segments_penetration.act_mb_90d,
    rep_segments_penetration.act_pay,
    rep_segments_penetration.act_p2p,
    rep_segments_penetration.act_accn,
    rep_segments_penetration.act_dep,
    rep_segments_penetration.act_loan,
    rep_segments_penetration.act_mg,
    rep_segments_penetration.act_oms,
    rep_segments_penetration.act_pif,
    rep_segments_penetration.act_du,
    rep_segments_penetration.act_bo,
    rep_segments_penetration.invest,
    rep_segments_penetration.ins_life,
    rep_segments_penetration.ins_non_life,
    rep_segments_penetration.ins_cred,
    rep_segments_penetration.ins_pens,
    rep_segments_penetration.act_sps,
    rep_segments_penetration.product,
    rep_segments_penetration.cnt_clnt,
    rep_segments_penetration.od,
    rep_segments_penetration.od_dc,
    rep_segments_penetration.od_cc,
    rep_segments_penetration.od_loan,
    rep_segments_penetration.od_mg,
    rep_segments_penetration.od_dep,
    rep_segments_penetration.od_accn,
    rep_segments_penetration.od_other,
    rep_segments_penetration.act_iszh,
    rep_segments_penetration.act_nszh,
    rep_segments_penetration.act_citymobil,
    rep_segments_penetration.act_sberzdrav,
    rep_segments_penetration.act_sberfood,
    rep_segments_penetration.act_deliveryclub,
    rep_segments_penetration.act_rambler_kassa,
    rep_segments_penetration.act_sberlogistic,
    rep_segments_penetration.act_okko,
    rep_segments_penetration.act_youdrive,
    rep_segments_penetration.act_sber_market,
    rep_segments_penetration.act_samokat,
    rep_segments_penetration.act_performance_group,
    rep_segments_penetration.act_sber_device,
    rep_segments_penetration.act_apteka,
    rep_segments_penetration.act_job,
    rep_segments_penetration.act_sberprime,
    rep_segments_penetration.act_sber_mobile,
    rep_segments_penetration.act_sber_auto,
    rep_segments_penetration.act_domclick,
    rep_segments_penetration.act_sbersound,
    rep_segments_penetration.act_localkitchen,
    rep_segments_penetration.act_sbermegamarket,
    rep_segments_penetration.act_sberuslugi,
    rep_segments_penetration.act_sberdisk,
    rep_segments_penetration.act_sberprime_plus,
    rep_segments_penetration.act_sberprime_no_plus,
    rep_segments_penetration.product_dzo,
    rep_segments_penetration.dzo,
    rep_segments_penetration.postup_amt,
    rep_segments_penetration.zp_3m_avg,
    rep_segments_penetration.zp_3m_avg_act,
    rep_segments_penetration.p2p_dc_wo_m2m_amt,
    rep_segments_penetration.p2p_dc_wo_m2m_act,
    rep_segments_penetration.p2p_m2m_amt,
    rep_segments_penetration.p2p_m2m_act,
    rep_segments_penetration.p2p_dc_sbp_amt,
    rep_segments_penetration.p2p_dc_sbp_act,
    rep_segments_penetration.pos_dc_amt,
    rep_segments_penetration.pos_dc_act,
    rep_segments_penetration.pos_cc_amt,
    rep_segments_penetration.pos_cc_act,
    rep_segments_penetration.pos_all_amt,
    rep_segments_penetration.pos_all_act,
    rep_segments_penetration.crd_otf_cash_rub_amt,
    rep_segments_penetration.crd_otf_cash_act,
    rep_segments_penetration.bal_tot,
    rep_segments_penetration.bal_tot_with_sb_cert,
    rep_segments_penetration.bal_dc,
    rep_segments_penetration.temp_dep_bal,
    rep_segments_penetration.curr_bal,
    rep_segments_penetration.inv_total_bal,
    rep_segments_penetration.oms_bal,
    rep_segments_penetration.loan_ost_amt,
    rep_segments_penetration.mg_ost_amt,
    rep_segments_penetration.sum_pos_auto_all_amt,
    rep_segments_penetration.sum_pos_beuaty_all_amt,
    rep_segments_penetration.sum_pos_clothes_all_amt,
    rep_segments_penetration.sum_pos_dept_stores_all_amt,
    rep_segments_penetration.sum_pos_eat_out_all_amt,
    rep_segments_penetration.sum_pos_groceries_all_amt,
    rep_segments_penetration.sum_pos_healthcare_all_amt,
    rep_segments_penetration.sum_pos_home_repair_all_amt,
    rep_segments_penetration.sum_pos_leisure_all_amt,
    rep_segments_penetration.sum_pos_pc_it_all_amt,
    rep_segments_penetration.sum_pos_special_all_amt,
    rep_segments_penetration.sum_pos_telecom_all_amt,
    rep_segments_penetration.sum_pos_tourism_all_amt,
    rep_segments_penetration.sum_pos_utilities_all_amt,
    rep_segments_penetration.sum_pos_money_trf_all_amt,
    rep_segments_penetration.sum_pos_othr_all_amt
   FROM s_grnplm_vd_rozn_ss_core.rep_segments_penetration;


-- source: greenplum/scripts/reports/view/sberprime.sql
-- object: s_grnplm_vd_rozn_ss_reports.sberprime (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.sberprime
AS SELECT sberprime.report_dt,
    sberprime.dat,
    sberprime.id,
    sberprime.customerid,
    sberprime.packetid,
    sberprime.bundleparentsubscriptionid,
    sberprime.segm_general,
    sberprime.segm_general2
   FROM s_grnplm_vd_rozn_ss_core.sberprime;


-- source: greenplum/scripts/exchange/view/svd_cxanalitics_kpe.sql
-- object: s_grnplm_vd_rozn_ss_exchange.svd_cxanalitics_kpe (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.svd_cxanalitics_kpe
AS SELECT svd_cxanalitics_kpe.load_dt,
    svd_cxanalitics_kpe.id_name,
    svd_cxanalitics_kpe.id_pokaz,
    svd_cxanalitics_kpe.period_begin,
    svd_cxanalitics_kpe.period_end,
    svd_cxanalitics_kpe.level_name,
    svd_cxanalitics_kpe.level_value,
    svd_cxanalitics_kpe.period_type,
    svd_cxanalitics_kpe.fact
   FROM s_grnplm_vd_rozn_ss_core.svd_cxanalitics_kpe;


-- source: greenplum/scripts/reports/view/svd_sberos_mrg.sql
-- object: s_grnplm_vd_rozn_ss_reports.svd_sberos_mrg (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.svd_sberos_mrg
AS select 
    os,
    pcname,
    jobtitle,
    dep_org,
    tb,
    tribe_b2c,
    vsp_num,
    mac,
    serial,
    ipaddress,
    last_inventary,
    manufacturer,
    model,
    hdd_type,
    proc_name,
    hdd_ssd_size,
    ram_size,
    freespace_hdd,
    printer_all,
    lex_flag,
    webcam,
    tm_infocript,
    tm_aladin,
    scanshk,
    model_pos,
    smart_pos,
    pos,
    cash_cabin_flag,
    as_list,
    ab_mgr,
    doos,
    ready,
    mgr_collect,
    os_now,
    dt_check,
    dt_add_col_mgr,
    dt_plan_mgr,
    fact_dt_mgr,
    term_day,
    err_code,
    cause,
    err_text,
    err_dt,
    rej_period,
    attemp_mgr,
    attemp_mgr_now_cod,
    installdate,
    report_date
    from s_grnplm_vd_rozn_ss_core.svd_sberos_mrg
   -- where dl_create_date = (select max(dl_create_date) FROM  s_grnplm_vd_rozn_ss_udlprod.svd_sberos_mrg);


-- source: greenplum/scripts/exchange/view/tech_ft_payroll_pfr_mpp.sql
-- object: s_grnplm_vd_rozn_ss_exchange.tech_ft_payroll_pfr_mpp (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.tech_ft_payroll_pfr_mpp
AS SELECT t1.txn_cod_id,
    t1.targetday,
    t1.epk_id,
    t1.amount,
    t1.type_pf,
    t1.inn_organization,
    t1.contract_num,
    t1.contract_date,
    t1.account,
    t1.tb,
    t1.osb_num,
    t1.vsp,
    t1.tb_open,
    t1.osb_open,
    t1.vsp_open,
    t1.dep_product_cat_cd,
    t1.agrmnt_dep_prod_true_group_name,
    t1.card_number,
    t1.type_pens,
    t1.type_code
   FROM s_grnplm_vd_rozn_ss_core.ft_payroll_pfr_mpp t1;


-- source: greenplum/scripts/exchange/view/tech_ft_strategic_segment.sql
-- object: s_grnplm_vd_rozn_ss_exchange.tech_ft_strategic_segment (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.tech_ft_strategic_segment
AS SELECT ft.report_dt,
    ft.epk_id,
    segm.segm_name AS segment_name,
    subsegm.segm_subsegment_name AS subsegment_name
   FROM s_grnplm_vd_rozn_ss_core.ft_strategic_segment ft
     JOIN s_grnplm_vd_rozn_ss_core.ref_segments segm ON ft.segm_id = segm.segm_id
     LEFT JOIN s_grnplm_vd_rozn_ss_core.ref_subsegments subsegm ON subsegm.segm_id = segm.segm_id AND ft.subsegment_id = subsegm.segm_subsegment_id;


-- source: greenplum/scripts/exchange/view/tech_pens_gosb_distr.sql
-- object: s_grnplm_vd_rozn_ss_exchange.tech_pens_gosb_distr (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.tech_pens_gosb_distr
AS SELECT t1.epk_id,
    t1.report_dt,
    t1.tb_gosb
   FROM s_grnplm_vd_rozn_ss_core.pens_gosb_distr t1;


-- source: greenplum/scripts/exchange/view/tech_ref_devision_gosb_names.sql
-- object: s_grnplm_vd_rozn_ss_exchange.tech_ref_devision_gosb_names (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.tech_ref_devision_gosb_names
AS SELECT t1.tb_cd,
    t1.osb_cd,
    t1.region_bank_name,
    t1.gosb_name,
    t1.gosb3,
    t1.insdt
   FROM s_grnplm_vd_rozn_ss_core.ref_devision_gosb_names t1;


-- source: greenplum/scripts/exchange/view/tech_ref_inn_gosb_link.sql
-- object: s_grnplm_vd_rozn_ss_exchange.tech_ref_inn_gosb_link (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.tech_ref_inn_gosb_link
AS SELECT t1.inn_org,
    t1.tb_gosb,
    t1.insdt
   FROM s_grnplm_vd_rozn_ss_core.ref_inn_gosb_link t1;


-- source: greenplum/scripts/exchange/view/tech_ref_pens_type_pf.sql
-- object: s_grnplm_vd_rozn_ss_exchange.tech_ref_pens_type_pf (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.tech_ref_pens_type_pf
AS SELECT t1.type_pf_cd,
    t1.type_pf_nm,
    t1.type_pens,
    t1.start_dt,
    t1.end_dt,
    t1.insert_dt
   FROM s_grnplm_vd_rozn_ss_core.ref_pens_type_pf t1;


-- source: greenplum/scripts/reports/view/v_autoregression_test_cases.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_autoregression_test_cases (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_autoregression_test_cases
AS WITH upd_dt AS (
         SELECT 4001::bigint AS id_pokaz,
            'Дата обновления'::text AS pokaz_name,
            NULL::text AS level_1,
            NULL::text AS level_2,
            NULL::text AS level_3,
            NULL::text AS level_4,
            NULL::text AS level_5,
            NULL::text AS level_6,
            'd'::text AS period_type,
            'now'::text::date AS period_mnth,
            1 AS val
        ), months AS (
         SELECT generate_series(1, 12) AS month_num
        ), all_tests AS (
         SELECT 4002::bigint AS id_pokaz,
            'Кол-во тест-кейсов по датам запуска'::text AS pokaz_name,
            vit."Трайб" AS level_1,
            vit."Кластер" AS level_2,
            vit."Флаг reg" AS level_3,
            vit."Флаг auto" AS level_4,
            vit."ID кейса" AS level_5,
            vit."Команда" AS level_6,
            'm'::text AS period_type,
            make_date(date_part('year'::text, 'now'::text::date)::integer, m.month_num, 1) AS period_mnth,
            count(DISTINCT vit."ID кейса") AS val
           FROM s_grnplm_vd_rozn_ss_core.t_core_mart_test_sigma_alpha_vitrina vit
             CROSS JOIN months m
          WHERE 1 = 1 AND (vit."Месяц запуска" = (date_trunc('year'::text, 'now'::text::date::timestamp with time zone) + (m.month_num - 1)::double precision * '1 mon'::interval) OR vit."Месяц обновления" = (date_trunc('year'::text, 'now'::text::date::timestamp with time zone) + (m.month_num - 1)::double precision * '1 mon'::interval))
          GROUP BY 4002::bigint, 'Кол-во тест-кейсов по датам запуска'::text, vit."Трайб", vit."Кластер", vit."Флаг reg", vit."Флаг auto", vit."ID кейса", vit."Команда", 'm'::text, make_date(date_part('year'::text, 'now'::text::date)::integer, m.month_num, 1)
        ), created_test_cases AS (
         SELECT 4003::bigint AS id_pokaz,
            'Кол-во тест-кейсов по датам создания'::text AS pokaz_name,
            t_core_mart_test_sigma_alpha_vitrina."Трайб" AS level_1,
            t_core_mart_test_sigma_alpha_vitrina."Кластер" AS level_2,
            t_core_mart_test_sigma_alpha_vitrina."Флаг reg" AS level_3,
            t_core_mart_test_sigma_alpha_vitrina."Флаг auto" AS level_4,
            NULL::text AS level_5,
            t_core_mart_test_sigma_alpha_vitrina."Команда" AS level_6,
            'm'::text AS period_type,
            date_trunc('month'::text, t_core_mart_test_sigma_alpha_vitrina."Дата создания"::timestamp with time zone)::date AS period_mnth,
            count(DISTINCT t_core_mart_test_sigma_alpha_vitrina."ID кейса") AS val
           FROM s_grnplm_vd_rozn_ss_core.t_core_mart_test_sigma_alpha_vitrina
          WHERE 1 = 1 AND date_trunc('year'::text, t_core_mart_test_sigma_alpha_vitrina."Дата создания"::timestamp with time zone) = date_trunc('year'::text, 'now'::text::date::timestamp with time zone)
          GROUP BY 4003::bigint, 'Кол-во тест-кейсов по датам создания'::text, t_core_mart_test_sigma_alpha_vitrina."Трайб", t_core_mart_test_sigma_alpha_vitrina."Кластер", t_core_mart_test_sigma_alpha_vitrina."Флаг reg", t_core_mart_test_sigma_alpha_vitrina."Флаг auto", NULL::text, t_core_mart_test_sigma_alpha_vitrina."Команда", 'm'::text, date_trunc('month'::text, t_core_mart_test_sigma_alpha_vitrina."Дата создания"::timestamp with time zone)::date
        )
 SELECT upd_dt.id_pokaz,
    upd_dt.pokaz_name,
    upd_dt.level_1,
    upd_dt.level_2,
    upd_dt.level_3,
    upd_dt.level_4,
    upd_dt.level_5,
    upd_dt.level_6,
    upd_dt.period_type,
    upd_dt.period_mnth,
    upd_dt.val
   FROM upd_dt
UNION ALL
 SELECT all_tests.id_pokaz,
    all_tests.pokaz_name,
    all_tests.level_1,
    all_tests.level_2,
    all_tests.level_3,
    all_tests.level_4,
    all_tests.level_5,
    all_tests.level_6,
    all_tests.period_type,
    all_tests.period_mnth,
    all_tests.val
   FROM all_tests
UNION ALL
 SELECT created_test_cases.id_pokaz,
    created_test_cases.pokaz_name,
    created_test_cases.level_1,
    created_test_cases.level_2,
    created_test_cases.level_3,
    created_test_cases.level_4,
    created_test_cases.level_5,
    created_test_cases.level_6,
    created_test_cases.period_type,
    created_test_cases.period_mnth,
    created_test_cases.val
   FROM created_test_cases;


-- source: greenplum/scripts/reports/view/v_self_employed_report.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_business_showcase_final (view)
create view s_grnplm_vd_rozn_ss_reports.v_business_showcase_final as
select
    total_count as count,
    count_success,
    period_date as date,
    par_date,
    status,
    channel,
    registration_type,
    success_flag as success
from s_grnplm_vd_rozn_ss_core.t_business_showcase_final
where period_date >= '2025-01-01'
;


-- source: greenplum/scripts/exchange/view/v_cx_jira_lead_metric.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_cx_jira_lead_metric (view)
create or replace view s_grnplm_vd_rozn_ss_exchange.v_cx_jira_lead_metric as
select
    'alpha' as domain_task,
    release_id,
    release_issue,
    release_num,
    release_summ,
    link_id,
    link_issue,
    link_issuenum,
    story_point,
    reporter,
    issuetype,
    summary,
    description,
    created,
    updated,
    resolutiondate,
    status,
    assignee,
    dt_start,
    dt_end,
    hours_spent,
    team_id,
    team_name_full,
    cluster_large,
    tribe_large,
    fblock_oss_name,
    lvl_03_org_name,
    lvl_04_org_name,
    team_type_name,
    sprint_id,
    sprint_name,
    sprint_start_date,
    sprint_end_date,
    add_sprint_after_start
from s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_dm_alpha
union all
select
    'sigma'  as domain_task,
    release_id,
    release_issue,
    release_num,
    release_summ,
    link_id,
    link_issue,
    link_issuenum,
    story_point,
    reporter,
    issuetype,
    summary,
    description,
    created,
    updated,
    resolutiondate,
    status,
    assignee,
    dt_start,
    dt_end,
    hours_spent,
    team_id,
    team_name_full,
    cluster_large,
    tribe_large,
    fblock_oss_name,
    lvl_03_org_name,
    lvl_04_org_name,
    team_type_name,
    sprint_id,
    sprint_name,
    sprint_start_date,
    sprint_end_date,
    add_sprint_after_start
from s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_dm_sigma;



-- source: greenplum/scripts/reports/view/v_cx_jira_lead_metric.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_cx_jira_lead_metric (view)
create or replace view s_grnplm_vd_rozn_ss_reports.v_cx_jira_lead_metric as
select
    'alpha' as domain_task,
    release_id,
    release_issue,
    release_num,
    release_summ,
    link_id,
    link_issue,
    link_issuenum,
    story_point,
    reporter,
    issuetype,
    summary,
    description,
    created,
    updated,
    resolutiondate,
    status,
    assignee,
    dt_start,
    dt_end,
    hours_spent,
    team_id,
    team_name_full,
    cluster_large,
    tribe_large,
    fblock_oss_name,
    lvl_03_org_name,
    lvl_04_org_name,
    team_type_name,
    sprint_id,
    sprint_name,
    sprint_start_date,
    sprint_end_date,
    add_sprint_after_start
from s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_dm_alpha
union all
select
    'sigma'  as domain_task,
    release_id,
    release_issue,
    release_num,
    release_summ,
    link_id,
    link_issue,
    link_issuenum,
    story_point,
    reporter,
    issuetype,
    summary,
    description,
    created,
    updated,
    resolutiondate,
    status,
    assignee,
    dt_start,
    dt_end,
    hours_spent,
    team_id,
    team_name_full,
    cluster_large,
    tribe_large,
    fblock_oss_name,
    lvl_03_org_name,
    lvl_04_org_name,
    team_type_name,
    sprint_id,
    sprint_name,
    sprint_start_date,
    sprint_end_date,
    add_sprint_after_start
from s_grnplm_vd_rozn_ss_core.t_jira_lead_metric_dm_sigma;



-- source: greenplum/scripts/reports/view/v_cx_package_navi.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_cx_package_navi (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_cx_package_navi
AS SELECT t_cx_package_navi.report_dt,
    t_cx_package_navi.bundle_name,
    t_cx_package_navi.period,
    t_cx_package_navi.fact
   FROM s_grnplm_vd_rozn_ss_core.t_cx_package_navi;


-- source: greenplum/scripts/exchange/view/v_deposit_trust_new_source_full.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_deposit_trust_new_source_full (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_deposit_trust_new_source_full
AS SELECT deposit_trust_new_source_full.objectid,
    deposit_trust_new_source_full.numberdocument,
    deposit_trust_new_source_full.documenttype,
    deposit_trust_new_source_full.datedocument,
    deposit_trust_new_source_full.expirydatedocument,
    deposit_trust_new_source_full.enddate,
    deposit_trust_new_source_full.documentstatus,
    deposit_trust_new_source_full.owner_epk,
    deposit_trust_new_source_full.owner_age,
    deposit_trust_new_source_full.gend_owner,
    deposit_trust_new_source_full.owner_segm,
    deposit_trust_new_source_full.owner_sbrf_employee_flag,
    deposit_trust_new_source_full.trust_epk,
    deposit_trust_new_source_full.trust_age,
    deposit_trust_new_source_full.gend_trust,
    deposit_trust_new_source_full.trust_segm,
    deposit_trust_new_source_full.trust_sbrf_employee_flag,
    deposit_trust_new_source_full.acct_nbr,
    deposit_trust_new_source_full.product_code,
    deposit_trust_new_source_full.product_name,
    deposit_trust_new_source_full.product_open_dt,
    deposit_trust_new_source_full.product_close_dt,
    deposit_trust_new_source_full.dep_avg_mnth_bal_rub_amt,
    deposit_trust_new_source_full.designtb
   FROM s_grnplm_vd_rozn_ss_core.deposit_trust_new_source_full;


-- source: greenplum/scripts/reports/view/v_digital_traces.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_digital_traces (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_digital_traces
AS WITH upd_dt AS (
         SELECT 3010 AS id_pokaz,
            'Дата обновления'::text AS pokaz_name,
            NULL::text AS level_1,
            NULL::text AS level_2,
            NULL::text AS level_3,
            NULL::text AS level_4,
            NULL::text AS level_5,
            NULL::text AS level_6,
            NULL::text AS level_7,
            NULL::text AS level_8,
            NULL::text AS level_9,
            NULL::text AS level_10,
            'd'::text AS period_type,
            'now'::text::date AS period_begin,
            last_day('now'::text::date) AS period_end,
            1 AS val
        ), total_workers AS (
         SELECT 3002 AS id_pokaz,
            'Всего сотрудников'::text AS pokaz_name,
            t_digital_traces."Tribe_large" AS level_1,
            t_digital_traces."Cluster_large" AS level_2,
            t_digital_traces."Team_name_full" AS level_3,
            t_digital_traces."Expert_area" AS level_4,
            t_digital_traces."Main_role" AS level_5,
            t_digital_traces."Team_group_type_name" AS level_6,
            t_digital_traces."Town" AS level_7,
            t_digital_traces."Lvl_05_org_name" AS level_8,
            NULL::text AS level_9,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END AS level_10,
            'm'::text AS period_type,
            date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date AS period_begin,
            t_digital_traces."Report_date" AS period_end,
            count(DISTINCT t_digital_traces."Employee_id") AS val
           FROM s_grnplm_vd_rozn_ss_core.t_digital_traces
          WHERE 1 = 1 AND t_digital_traces."Employee_id" <> 0
          GROUP BY 3002::integer, 'Всего сотрудников'::text, t_digital_traces."Tribe_large", t_digital_traces."Cluster_large", t_digital_traces."Team_name_full", t_digital_traces."Expert_area", t_digital_traces."Main_role", t_digital_traces."Team_group_type_name", t_digital_traces."Town", t_digital_traces."Lvl_05_org_name", NULL::text,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END, 'm'::text, date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date, t_digital_traces."Report_date"
        ), code_developers_lang AS (
         SELECT 3005 AS id_pokaz,
            'Кол-во разработчиков кода'::text AS pokaz_name,
            t_digital_traces."Tribe_large" AS level_1,
            t_digital_traces."Cluster_large" AS level_2,
            t_digital_traces."Team_name_full" AS level_3,
            t_digital_traces."Expert_area" AS level_4,
            t_digital_traces."Main_role" AS level_5,
            t_digital_traces."Team_group_type_name" AS level_6,
            t_digital_traces."Town" AS level_7,
            t_digital_traces."Lvl_05_org_name" AS level_8,
            t_digital_traces."Lng" AS level_9,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END AS level_10,
            'm'::text AS period_type,
            date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date AS period_begin,
            t_digital_traces."Report_date" AS period_end,
            count(DISTINCT t_digital_traces."Employee_id") AS val
           FROM s_grnplm_vd_rozn_ss_core.t_digital_traces
          WHERE 1 = 1 AND (t_digital_traces."Lng" IS NOT NULL OR t_digital_traces."Lng"::text <> ''::text)
          GROUP BY 3005::integer, 'Кол-во разработчиков кода'::text, t_digital_traces."Tribe_large", t_digital_traces."Cluster_large", t_digital_traces."Team_name_full", t_digital_traces."Expert_area", t_digital_traces."Main_role", t_digital_traces."Team_group_type_name", t_digital_traces."Town", t_digital_traces."Lvl_05_org_name", t_digital_traces."Lng",
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END, 'm'::text, date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date, t_digital_traces."Report_date"
        ), count_trace_by_source AS (
         SELECT 3006 AS id_pokaz,
            'Кол-во следов по источникам'::text AS pokaz_name,
            t_digital_traces."Tribe_large" AS level_1,
            t_digital_traces."Cluster_large" AS level_2,
            t_digital_traces."Team_name_full" AS level_3,
            t_digital_traces."Expert_area" AS level_4,
            t_digital_traces."Main_role" AS level_5,
            t_digital_traces."Team_group_type_name" AS level_6,
            t_digital_traces."Town" AS level_7,
            t_digital_traces."Lvl_05_org_name" AS level_8,
            t_digital_traces."Source_trace" AS level_9,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END AS level_10,
            'm'::text AS period_type,
            date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date AS period_begin,
            t_digital_traces."Report_date" AS period_end,
            sum(t_digital_traces."Cnt_trace") AS val
           FROM s_grnplm_vd_rozn_ss_core.t_digital_traces
          WHERE 1 = 1 AND t_digital_traces."Source_trace" IS NOT NULL
          GROUP BY 3006::integer, 'Кол-во следов по источникам'::text, t_digital_traces."Tribe_large", t_digital_traces."Cluster_large", t_digital_traces."Team_name_full", t_digital_traces."Expert_area", t_digital_traces."Main_role", t_digital_traces."Team_group_type_name", t_digital_traces."Town", t_digital_traces."Lvl_05_org_name", t_digital_traces."Source_trace",
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END, 'm'::text, date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date, t_digital_traces."Report_date"
        ), count_workers_by_source AS (
         SELECT 3008 AS id_pokaz,
            'Кол-во сотрудников, оставляющих следы по источникам'::text AS pokaz_name,
            t_digital_traces."Tribe_large" AS level_1,
            t_digital_traces."Cluster_large" AS level_2,
            t_digital_traces."Team_name_full" AS level_3,
            t_digital_traces."Expert_area" AS level_4,
            t_digital_traces."Main_role" AS level_5,
            t_digital_traces."Team_group_type_name" AS level_6,
            t_digital_traces."Town" AS level_7,
            t_digital_traces."Lvl_05_org_name" AS level_8,
            t_digital_traces."Source_trace" AS level_9,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END AS level_10,
            'm'::text AS period_type,
            date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date AS period_begin,
            t_digital_traces."Report_date" AS period_end,
            count(DISTINCT t_digital_traces."Employee_id") AS val
           FROM s_grnplm_vd_rozn_ss_core.t_digital_traces
          WHERE 1 = 1 AND t_digital_traces."Source_trace" IS NOT NULL
          GROUP BY 3008::integer, 'Кол-во сотрудников, оставляющих следы по источникам'::text, t_digital_traces."Tribe_large", t_digital_traces."Cluster_large", t_digital_traces."Team_name_full", t_digital_traces."Expert_area", t_digital_traces."Main_role", t_digital_traces."Team_group_type_name", t_digital_traces."Town", t_digital_traces."Lvl_05_org_name", t_digital_traces."Source_trace",
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END, 'm'::text, date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date, t_digital_traces."Report_date"
        ), count_workers_with_traces_total AS (
         SELECT 3009 AS id_pokaz,
            'Кол-во сотрудников, оставляющих следы в тотале'::text AS pokaz_name,
            t_digital_traces."Tribe_large" AS level_1,
            t_digital_traces."Cluster_large" AS level_2,
            t_digital_traces."Team_name_full" AS level_3,
            t_digital_traces."Expert_area" AS level_4,
            t_digital_traces."Main_role" AS level_5,
            t_digital_traces."Team_group_type_name" AS level_6,
            t_digital_traces."Town" AS level_7,
            t_digital_traces."Lvl_05_org_name" AS level_8,
            NULL::text AS level_9,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END AS level_10,
            'm'::text AS period_type,
            date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date AS period_begin,
            t_digital_traces."Report_date" AS period_end,
            count(DISTINCT t_digital_traces."Employee_id") FILTER (WHERE t_digital_traces."Cnt_trace" > 0::numeric) AS val
           FROM s_grnplm_vd_rozn_ss_core.t_digital_traces
          WHERE 1 = 1 AND t_digital_traces."Employee_id" <> 0
          GROUP BY 3009::integer, 'Кол-во сотрудников, оставляющих следы в тотале'::text, t_digital_traces."Tribe_large", t_digital_traces."Cluster_large", t_digital_traces."Team_name_full", t_digital_traces."Expert_area", t_digital_traces."Main_role", t_digital_traces."Team_group_type_name", t_digital_traces."Town", t_digital_traces."Lvl_05_org_name", NULL::text,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END, 'm'::text, date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date, t_digital_traces."Report_date"
        ), "сount_traces_in_fp_efs_uko" AS (
         SELECT 3011 AS id_pokaz,
            'Кол-во следов, оставляемых в ФП ЕФС УКО'::text AS pokaz_name,
            t_digital_traces."Tribe_large" AS level_1,
            t_digital_traces."Cluster_large" AS level_2,
            t_digital_traces."Team_name_full" AS level_3,
            t_digital_traces."Expert_area" AS level_4,
            t_digital_traces."Main_role" AS level_5,
            t_digital_traces."Team_group_type_name" AS level_6,
            t_digital_traces."Town" AS level_7,
            t_digital_traces."Lvl_05_org_name" AS level_8,
            NULL::text AS level_9,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END AS level_10,
            'm'::text AS period_type,
            date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date AS period_begin,
            t_digital_traces."Report_date" AS period_end,
            COALESCE(sum(t_digital_traces."Cnt_trace") FILTER (WHERE t_digital_traces."Flg_uko_fp_efs" = 1), 0::numeric) AS val
           FROM s_grnplm_vd_rozn_ss_core.t_digital_traces
          WHERE 1 = 1
          GROUP BY 3011::integer, 'Кол-во следов, оставляемых в ФП ЕФС УКО'::text, t_digital_traces."Tribe_large", t_digital_traces."Cluster_large", t_digital_traces."Team_name_full", t_digital_traces."Expert_area", t_digital_traces."Main_role", t_digital_traces."Team_group_type_name", t_digital_traces."Town", t_digital_traces."Lvl_05_org_name", NULL::text,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END, 'm'::text, date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date, t_digital_traces."Report_date"
        ), count_workers_in_fp_efs_uko AS (
         SELECT 3012 AS id_pokaz,
            'Кол-во сотрудников, оставляющих следы в ФП ЕФС УКО'::text AS pokaz_name,
            t_digital_traces."Tribe_large" AS level_1,
            t_digital_traces."Cluster_large" AS level_2,
            t_digital_traces."Team_name_full" AS level_3,
            t_digital_traces."Expert_area" AS level_4,
            t_digital_traces."Main_role" AS level_5,
            t_digital_traces."Team_group_type_name" AS level_6,
            t_digital_traces."Town" AS level_7,
            t_digital_traces."Lvl_05_org_name" AS level_8,
            NULL::text AS level_9,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END AS level_10,
            'm'::text AS period_type,
            date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date AS period_begin,
            t_digital_traces."Report_date" AS period_end,
            COALESCE(count(DISTINCT t_digital_traces."Employee_id") FILTER (WHERE t_digital_traces."Flg_uko_fp_efs" = 1), 0::bigint) AS val
           FROM s_grnplm_vd_rozn_ss_core.t_digital_traces
          WHERE 1 = 1 AND t_digital_traces."Employee_id" <> 0
          GROUP BY 3012::integer, 'Кол-во сотрудников, оставляющих следы в ФП ЕФС УКО'::text, t_digital_traces."Tribe_large", t_digital_traces."Cluster_large", t_digital_traces."Team_name_full", t_digital_traces."Expert_area", t_digital_traces."Main_role", t_digital_traces."Team_group_type_name", t_digital_traces."Town", t_digital_traces."Lvl_05_org_name", NULL::text,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END, 'm'::text, date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date, t_digital_traces."Report_date"
        ), count_traces AS (
         SELECT 3013 AS id_pokaz,
            'Кол-во следов'::text AS pokaz_name,
            t_digital_traces."Tribe_large" AS level_1,
            t_digital_traces."Cluster_large" AS level_2,
            t_digital_traces."Team_name_full" AS level_3,
            t_digital_traces."Expert_area" AS level_4,
            t_digital_traces."Main_role" AS level_5,
            t_digital_traces."Team_group_type_name" AS level_6,
            t_digital_traces."Town" AS level_7,
            t_digital_traces."Lvl_05_org_name" AS level_8,
            NULL::text AS level_9,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END AS level_10,
            'm'::text AS period_type,
            date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date AS period_begin,
            t_digital_traces."Report_date" AS period_end,
            sum(COALESCE(t_digital_traces."Cnt_trace", 0::numeric)) AS val
           FROM s_grnplm_vd_rozn_ss_core.t_digital_traces
          WHERE 1 = 1
          GROUP BY 3013::integer, 'Кол-во следов'::text, t_digital_traces."Tribe_large", t_digital_traces."Cluster_large", t_digital_traces."Team_name_full", t_digital_traces."Expert_area", t_digital_traces."Main_role", t_digital_traces."Team_group_type_name", t_digital_traces."Town", t_digital_traces."Lvl_05_org_name", NULL::text,
                CASE
                    WHEN t_digital_traces."Lvl_04_org_name" = ANY (ARRAY['Департамент ИТ блока "Разв.кл.опыта B2C"'::text, 'Департамент ИТ блока "Разв.кл.опыта В2С"'::text]) THEN 'ДИТ CX'::text
                    WHEN t_digital_traces."Lvl_04_org_name" = 'Отдел экспертной поддержки технологий'::text THEN 'Совместители'::text
                    ELSE 'other'::text
                END, 'm'::text, date_trunc('month'::text, t_digital_traces."Report_date"::timestamp with time zone)::date, t_digital_traces."Report_date"
        )
 SELECT upd_dt.id_pokaz,
    upd_dt.pokaz_name,
    upd_dt.level_1,
    upd_dt.level_2,
    upd_dt.level_3,
    upd_dt.level_4,
    upd_dt.level_5,
    upd_dt.level_6,
    upd_dt.level_7,
    upd_dt.level_8,
    upd_dt.level_9,
    upd_dt.level_10,
    upd_dt.period_type,
    upd_dt.period_begin,
    upd_dt.period_end,
    upd_dt.val
   FROM upd_dt
UNION ALL
 SELECT total_workers.id_pokaz,
    total_workers.pokaz_name,
    total_workers.level_1,
    total_workers.level_2,
    total_workers.level_3,
    total_workers.level_4,
    total_workers.level_5,
    total_workers.level_6,
    total_workers.level_7,
    total_workers.level_8,
    total_workers.level_9,
    total_workers.level_10,
    total_workers.period_type,
    total_workers.period_begin,
    total_workers.period_end,
    total_workers.val
   FROM total_workers
UNION ALL
 SELECT code_developers_lang.id_pokaz,
    code_developers_lang.pokaz_name,
    code_developers_lang.level_1,
    code_developers_lang.level_2,
    code_developers_lang.level_3,
    code_developers_lang.level_4,
    code_developers_lang.level_5,
    code_developers_lang.level_6,
    code_developers_lang.level_7,
    code_developers_lang.level_8,
    code_developers_lang.level_9,
    code_developers_lang.level_10,
    code_developers_lang.period_type,
    code_developers_lang.period_begin,
    code_developers_lang.period_end,
    code_developers_lang.val
   FROM code_developers_lang
UNION ALL
 SELECT count_trace_by_source.id_pokaz,
    count_trace_by_source.pokaz_name,
    count_trace_by_source.level_1,
    count_trace_by_source.level_2,
    count_trace_by_source.level_3,
    count_trace_by_source.level_4,
    count_trace_by_source.level_5,
    count_trace_by_source.level_6,
    count_trace_by_source.level_7,
    count_trace_by_source.level_8,
    count_trace_by_source.level_9,
    count_trace_by_source.level_10,
    count_trace_by_source.period_type,
    count_trace_by_source.period_begin,
    count_trace_by_source.period_end,
    count_trace_by_source.val
   FROM count_trace_by_source
UNION ALL
 SELECT count_workers_by_source.id_pokaz,
    count_workers_by_source.pokaz_name,
    count_workers_by_source.level_1,
    count_workers_by_source.level_2,
    count_workers_by_source.level_3,
    count_workers_by_source.level_4,
    count_workers_by_source.level_5,
    count_workers_by_source.level_6,
    count_workers_by_source.level_7,
    count_workers_by_source.level_8,
    count_workers_by_source.level_9,
    count_workers_by_source.level_10,
    count_workers_by_source.period_type,
    count_workers_by_source.period_begin,
    count_workers_by_source.period_end,
    count_workers_by_source.val
   FROM count_workers_by_source
UNION ALL
 SELECT count_workers_with_traces_total.id_pokaz,
    count_workers_with_traces_total.pokaz_name,
    count_workers_with_traces_total.level_1,
    count_workers_with_traces_total.level_2,
    count_workers_with_traces_total.level_3,
    count_workers_with_traces_total.level_4,
    count_workers_with_traces_total.level_5,
    count_workers_with_traces_total.level_6,
    count_workers_with_traces_total.level_7,
    count_workers_with_traces_total.level_8,
    count_workers_with_traces_total.level_9,
    count_workers_with_traces_total.level_10,
    count_workers_with_traces_total.period_type,
    count_workers_with_traces_total.period_begin,
    count_workers_with_traces_total.period_end,
    count_workers_with_traces_total.val
   FROM count_workers_with_traces_total
UNION ALL
 SELECT "сount_traces_in_fp_efs_uko".id_pokaz,
    "сount_traces_in_fp_efs_uko".pokaz_name,
    "сount_traces_in_fp_efs_uko".level_1,
    "сount_traces_in_fp_efs_uko".level_2,
    "сount_traces_in_fp_efs_uko".level_3,
    "сount_traces_in_fp_efs_uko".level_4,
    "сount_traces_in_fp_efs_uko".level_5,
    "сount_traces_in_fp_efs_uko".level_6,
    "сount_traces_in_fp_efs_uko".level_7,
    "сount_traces_in_fp_efs_uko".level_8,
    "сount_traces_in_fp_efs_uko".level_9,
    "сount_traces_in_fp_efs_uko".level_10,
    "сount_traces_in_fp_efs_uko".period_type,
    "сount_traces_in_fp_efs_uko".period_begin,
    "сount_traces_in_fp_efs_uko".period_end,
    "сount_traces_in_fp_efs_uko".val
   FROM "сount_traces_in_fp_efs_uko"
UNION ALL
 SELECT count_workers_in_fp_efs_uko.id_pokaz,
    count_workers_in_fp_efs_uko.pokaz_name,
    count_workers_in_fp_efs_uko.level_1,
    count_workers_in_fp_efs_uko.level_2,
    count_workers_in_fp_efs_uko.level_3,
    count_workers_in_fp_efs_uko.level_4,
    count_workers_in_fp_efs_uko.level_5,
    count_workers_in_fp_efs_uko.level_6,
    count_workers_in_fp_efs_uko.level_7,
    count_workers_in_fp_efs_uko.level_8,
    count_workers_in_fp_efs_uko.level_9,
    count_workers_in_fp_efs_uko.level_10,
    count_workers_in_fp_efs_uko.period_type,
    count_workers_in_fp_efs_uko.period_begin,
    count_workers_in_fp_efs_uko.period_end,
    count_workers_in_fp_efs_uko.val
   FROM count_workers_in_fp_efs_uko
UNION ALL
 SELECT count_workers_in_fp_efs_uko.id_pokaz,
    count_workers_in_fp_efs_uko.pokaz_name,
    count_workers_in_fp_efs_uko.level_1,
    count_workers_in_fp_efs_uko.level_2,
    count_workers_in_fp_efs_uko.level_3,
    count_workers_in_fp_efs_uko.level_4,
    count_workers_in_fp_efs_uko.level_5,
    count_workers_in_fp_efs_uko.level_6,
    count_workers_in_fp_efs_uko.level_7,
    count_workers_in_fp_efs_uko.level_8,
    count_workers_in_fp_efs_uko.level_9,
    count_workers_in_fp_efs_uko.level_10,
    count_workers_in_fp_efs_uko.period_type,
    count_workers_in_fp_efs_uko.period_begin,
    count_workers_in_fp_efs_uko.period_end,
    count_workers_in_fp_efs_uko.val
   FROM count_workers_in_fp_efs_uko
UNION ALL
 SELECT count_traces.id_pokaz,
    count_traces.pokaz_name,
    count_traces.level_1,
    count_traces.level_2,
    count_traces.level_3,
    count_traces.level_4,
    count_traces.level_5,
    count_traces.level_6,
    count_traces.level_7,
    count_traces.level_8,
    count_traces.level_9,
    count_traces.level_10,
    count_traces.period_type,
    count_traces.period_begin,
    count_traces.period_end,
    count_traces.val
   FROM count_traces;


-- source: greenplum/scripts/exchange/view/v_dm_aum_client.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_dm_aum_client (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_dm_aum_client
AS SELECT dm_aum_client.report_dt,
    dm_aum_client.product,
    dm_aum_client.epk_id,
    dm_aum_client.chan,
    dm_aum_client.segment_cx,
    dm_aum_client.segment_dt,
    dm_aum_client.dvalue
   FROM s_grnplm_vd_rozn_ss_core.dm_aum_client;


-- source: greenplum/scripts/reports/view/v_dm_aum_client_nav.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_dm_aum_client_nav (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_dm_aum_client_nav
AS SELECT dm_aum_client.report_dt,
    dm_aum_client.product,
    dm_aum_client.chan,
    dm_aum_client.segment_cx,
    dm_aum_client.segment_dt,
    sum(dm_aum_client.dvalue) AS dvalue,
    count(*) AS clnt_aum
   FROM s_grnplm_vd_rozn_ss_core.dm_aum_client
  GROUP BY dm_aum_client.report_dt, dm_aum_client.product, dm_aum_client.chan, dm_aum_client.segment_cx, dm_aum_client.segment_dt;


-- source: greenplum/scripts/exchange/view/v_dm_client_orgstructure.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_dm_client_orgstructure (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_dm_client_orgstructure
AS SELECT t_dm_client_orgstructure.report_dt,
    t_dm_client_orgstructure.epk_id,
    t_dm_client_orgstructure.cla_full_active_nflag,
    t_dm_client_orgstructure.sd_dead_nflag,
    t_dm_client_orgstructure.gosb_id,
    t_dm_client_orgstructure.tb_id,
    t_dm_client_orgstructure.address_vsp,
    t_dm_client_orgstructure.gosb_name,
    t_dm_client_orgstructure.tb_name
   FROM s_grnplm_vd_rozn_ss_core.t_dm_client_orgstructure;


-- source: greenplum/scripts/reports/view/v_dm_outerloop.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_dm_outerloop (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_dm_outerloop
AS SELECT t_dm_outerloop.id_pokaz,
    t_dm_outerloop.pokaz_name,
    t_dm_outerloop.level_1,
    t_dm_outerloop.level_2,
    t_dm_outerloop.level_3,
    t_dm_outerloop.level_4,
    t_dm_outerloop.level_5,
    t_dm_outerloop.level_6,
    t_dm_outerloop.level_7,
    t_dm_outerloop.level_8,
    t_dm_outerloop.level_9,
    t_dm_outerloop.level_10,
    t_dm_outerloop.period_type,
    t_dm_outerloop.period_begin,
    t_dm_outerloop.period_end,
    t_dm_outerloop.val
   FROM s_grnplm_vd_rozn_ss_core.t_dm_outerloop;


-- source: greenplum/scripts/core/view/v_dq_check_results.sql
-- object: s_grnplm_vd_rozn_ss_core.v_dq_check_results (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core.v_dq_check_results AS
SELECT 
    id                ,
    team              , -- тут будет отражаться команда
    check_index       , -- индекс из контроллера
    function_name     ,
    parameters        ,
    check_result      , -- принимает 'true' или 'false'
    check_status      , -- INFO, WARN, ALERT
    details           ,
    metric_name       ,
    check_date
from s_grnplm_vd_rozn_ss_core.t_dq_check_results   
ORDER BY check_date DESC, id DESC;


-- source: greenplum/scripts/core_dm/view/v_dq_check_results.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.v_dq_check_results (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.v_dq_check_results AS
SELECT 
    id                ,
    team              , -- тут будет отражаться команда
    check_index       , -- индекс из контроллера
    function_name     ,
    parameters        ,
    check_result      , -- принимает 'true' или 'false'
    check_status      , -- INFO, WARN, ALERT
    details           ,
    metric_name       ,
    check_date
from s_grnplm_vd_rozn_ss_core.t_dq_check_results   
ORDER BY check_date DESC, id DESC;


-- source: greenplum/scripts/core_dm/view/v_dq_monitoring_income.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.v_dq_monitoring (view)
create view s_grnplm_vd_rozn_ss_core_dm.v_dq_monitoring as
select
  team,
  created_at,
  scenario,
  ctl_name,
  func_name,
  sub_name,
  start_ctl,
  end_ctl,
  is_success,
  null_check_inf,
  null_check_alert,
  dup_check_inf,
  dup_check_alert,
  rows_increase_check_inf,
  rows_increase_check_alert
from s_grnplm_vd_rozn_ss_core.t_dq_monitoring;


-- source: greenplum/scripts/core_dm/view/v_dq_summary_income.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.v_dq_summary (view)
create or replace view s_grnplm_vd_rozn_ss_core_dm.v_dq_summary
/**
* Представление сводки по качеству данных (Data Quality Summary)
*
* Предоставляет агрегированную информацию о результатах проверок качества данных
* с фокусом на последние проверки по каждому источнику данных.
*
* Основные возможности:
* - Отображает только актуальные (последние) проверки по комбинации func_name + sub_name
* - Классифицирует общее состояние DQ: FATAL, WARN, STABLE, UNKNOWN
* - Подсчитывает количество предупреждений, исключая метрики со статусами 'new' и 'stable'
* - Автоматически форматирует период данных в удобочитаемом виде (дни, недели, месяцы, годы)
* - Предоставляет детализацию проблемных метрик с указанием статуса в скобках
* - Сортирует результаты по времени проверки от новых к старым
*
* Логика статусов:
* - FATAL: процесс завершился с ошибкой (is_success = false)
* - WARN: процесс успешен, но есть предупреждения качества (warnings_count > 0)
* - STABLE: процесс успешен без предупреждений (warnings_count = 0)
* - UNKNOWN: неопределенное состояние (is_success is null)
*
* Исключаемые статусы метрик: 'new', 'stable' не считаются предупреждениями и не учитываются в подсчетах
*
* @return результирующая выборка содержит:
*   - Идентификацию объекта: scenario, func_name, sub_name, ctl_name
*   - Временные рамки: data_period_start, data_period_end, data_period
*   - Статусы: is_success, overall_dq_status
*   - Метрики: warnings_count, metrics_warn
*   - Временную метку: last_check_time
*
* @example
* -- Получение всех проблемных источников
* select * from v_dq_summary where overall_dq_status in ('FATAL', 'WARN');
*
* -- Источники с критическими проблемами
* select scenario, func_name, metrics_warn
* from v_dq_summary
* where overall_dq_status = 'FATAL';
*/
as
with latest_checks as (
    -- Берем только последние проверки по ключу func_name + sub_name
    select *,
        row_number() over (
            partition by func_name, sub_name
            order by created_at desc
        ) as rn
    from s_grnplm_vd_rozn_ss_core.t_dq_monitoring
    where func_name is not null  -- исключаем записи с NULL func_name
),
dq_metrics as (
    select
        *,
        -- Счетчик предупреждений, исключая статусы 'new' и 'stable' (регистр не важен)
        (case when null_check_alert is not null and lower(null_check_alert) not in ('ok', '', 'new', 'stable') then 1 else 0 end +
         case when dup_check_alert is not null and lower(dup_check_alert) not in ('ok', '', 'new', 'stable') then 1 else 0 end +
         case when rows_increase_check_alert is not null and lower(rows_increase_check_alert) not in ('ok', '', 'new', 'stable') then 1 else 0 end
        ) as warnings_count,
        -- Формируем строку с предупреждающими метриками и их статусами, исключая 'new' и 'stable'
        case
            when (case when null_check_alert is not null and lower(null_check_alert) not in ('ok', '', 'new', 'stable') then 1 else 0 end +
                  case when dup_check_alert is not null and lower(dup_check_alert) not in ('ok', '', 'new', 'stable') then 1 else 0 end +
                  case when rows_increase_check_alert is not null and lower(rows_increase_check_alert) not in ('ok', '', 'new', 'stable') then 1 else 0 end
                 ) = 0 then 'No warnings'
            else concat_ws('; ',
                case when null_check_alert is not null and lower(null_check_alert) not in ('ok', '', 'new', 'stable')
                     then 'Nulls (' || null_check_alert || ')' end,
                case when dup_check_alert is not null and lower(dup_check_alert) not in ('ok', '', 'new', 'stable')
                     then 'Duplicates (' || dup_check_alert || ')' end,
                case when rows_increase_check_alert is not null and lower(rows_increase_check_alert) not in ('ok', '', 'new', 'stable')
                     then 'Rows (' || rows_increase_check_alert || ')' end
            )
        end as metrics_warn,
        -- Форматируем период данных в читаемый вид: дни, недели, месяцы, годы
        case
            when extract(epoch from (end_ctl - start_ctl)) < 86400 * 7 then
                greatest((extract(epoch from (end_ctl - start_ctl))/86400)::int, 1) || ' days'
            when extract(epoch from (end_ctl - start_ctl)) < 86400 * 30 then
                (extract(epoch from (end_ctl - start_ctl))/(86400 * 7))::int || ' weeks'
            when extract(epoch from (end_ctl - start_ctl)) < 86400 * 365 then
                (extract(epoch from (end_ctl - start_ctl))/(86400 * 30))::int || ' months'
            else
                (extract(epoch from (end_ctl - start_ctl))/(86400 * 365))::int || ' years'
        end as data_depth
    from latest_checks
    where rn = 1  -- только последние проверки по каждой комбинации func_name + sub_name
)
select
    scenario,
    func_name,
    sub_name,
    ctl_name,
    start_ctl::date as data_period_start,
    end_ctl::date as data_period_end,
    data_depth,
    is_success,
    case
        when is_success is null then 'UNKNOWN'
        when is_success = false then 'FATAL'
        when warnings_count = 0 then 'STABLE'
        when warnings_count > 0 then 'WARN'
        else 'UNKNOWN'
   end as overall_dq_status,
    warnings_count,
    metrics_warn,
    created_at as last_check_time
from dq_metrics
order by last_check_time desc;


-- source: greenplum/scripts/exchange/view/v_employee_task_hours.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_employee_task_hours (view)
create or replace view s_grnplm_vd_rozn_ss_exchange.v_employee_task_hours as
select 
    initiative,
    initiative_name,
    fix_version,
    epic,
    epikname,
    domain_link,
    issuetype,
    issue_key,
    pkey,
    issuenum,
    status,
    user_name,
    display_name,
    dt_start,
    dt_end,
    hours_spent,
    reporter, 
    created, 
    reporter_initiative, 
    created_initiative
from s_grnplm_vd_rozn_ss_core.t_employee_task_hours;


-- source: greenplum/scripts/reports/view/v_employee_task_hours.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_employee_task_hours (view)
create or replace view s_grnplm_vd_rozn_ss_reports.v_employee_task_hours as
select 
    initiative,
    initiative_name,
    fix_version,
    epic,
    epikname,
    domain_link,
    issuetype,
    issue_key,
    status,
    user_name,
    dt_start,
    dt_end,
    hours_spent,
    reporter, 
    created, 
    reporter_initiative, 
    created_initiative
from s_grnplm_vd_rozn_ss_core.t_employee_task_hours;


-- source: greenplum/scripts/exchange/view/v_employees_profile.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_employees_profile (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_employees_profile
AS SELECT t_bi_employees_profile_detail.report_dt,
    t_bi_employees_profile_detail.i_pernr,
    t_bi_employees_profile_detail.worker_id,
    t_bi_employees_profile_detail.epk_id,
    t_bi_employees_profile_detail.rn_worker,
    t_bi_employees_profile_detail.is_parental_leave,
    t_bi_employees_profile_detail.staff_group,
    t_bi_employees_profile_detail.per_grade_num,
    t_bi_employees_profile_detail.pos_id,
    t_bi_employees_profile_detail.cnt,
    t_bi_employees_profile_detail.sber_los_ym,
    t_bi_employees_profile_detail.sber_los_days,
    t_bi_employees_profile_detail.sd_sbrf_employee_nflag,
    t_bi_employees_profile_detail.dep_payroll_client_nflag,
    t_bi_employees_profile_detail.segm_general,
    t_bi_employees_profile_detail.aum_amt,
    t_bi_employees_profile_detail.nflag_act_db_sbercard,
    t_bi_employees_profile_detail.nflag_db_sbercard,
    t_bi_employees_profile_detail.min_pos_start_date,
    t_bi_employees_profile_detail.nflag_first_payroll,
    t_bi_employees_profile_detail.nflag_hire_period,
    t_bi_employees_profile_detail.nflag_zp_client
   FROM s_grnplm_vd_rozn_ss_core.t_bi_employees_profile_detail;


-- source: greenplum/scripts/exchange/view/v_employees_profile_aggr.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_employees_profile_aggr (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_employees_profile_aggr
AS SELECT t_employees_profile_aggr.report_dt,
    t_employees_profile_aggr.dep_payroll_client_nflag,
    t_employees_profile_aggr.is_parental_leave,
    t_employees_profile_aggr.staff_group,
    t_employees_profile_aggr.per_grade_num,
    t_employees_profile_aggr.lvl_01_org_name,
    t_employees_profile_aggr.lvl_02_org_name,
    t_employees_profile_aggr.lvl_03_org_name,
    t_employees_profile_aggr.major_trx,
    t_employees_profile_aggr.nflag_zp_other_bank,
    t_employees_profile_aggr.nflag_uniq,
    t_employees_profile_aggr.out_m2m_bucket,
    t_employees_profile_aggr.segm_general,
    t_employees_profile_aggr.nflag_first_payroll,
    t_employees_profile_aggr.nflag_hire_period,
    t_employees_profile_aggr.cnt_db_sbercard,
    t_employees_profile_aggr.cnt_act_db_sbercard,
    t_employees_profile_aggr.sum_in_payroll_amt,
    t_employees_profile_aggr.sum_med_in_payroll_amt,
    t_employees_profile_aggr.sum_out_total_cash_amt,
    t_employees_profile_aggr.sum_out_m2m,
    t_employees_profile_aggr.cnt_client,
    t_employees_profile_aggr.cnt_dst_client_dt,
    t_employees_profile_aggr.sum_profit_all_products,
    t_employees_profile_aggr.sum_aum_amt
   FROM s_grnplm_vd_rozn_ss_core.t_employees_profile_aggr;


-- source: greenplum/scripts/reports/view/v_employees_profile_aggr.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_employees_profile_aggr (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_employees_profile_aggr
AS SELECT t_employees_profile_aggr.report_dt,
    t_employees_profile_aggr.dep_payroll_client_nflag,
    t_employees_profile_aggr.is_parental_leave,
    t_employees_profile_aggr.staff_group,
    t_employees_profile_aggr.per_grade_num,
    t_employees_profile_aggr.lvl_01_org_name,
    t_employees_profile_aggr.lvl_02_org_name,
    t_employees_profile_aggr.lvl_03_org_name,
    t_employees_profile_aggr.major_trx,
    t_employees_profile_aggr.nflag_zp_other_bank,
    t_employees_profile_aggr.nflag_uniq,
    t_employees_profile_aggr.out_m2m_bucket,
    t_employees_profile_aggr.segm_general,
    t_employees_profile_aggr.nflag_first_payroll,
    t_employees_profile_aggr.nflag_hire_period,
    t_employees_profile_aggr.cnt_db_sbercard,
    t_employees_profile_aggr.cnt_act_db_sbercard,
    t_employees_profile_aggr.sum_in_payroll_amt,
    t_employees_profile_aggr.sum_med_in_payroll_amt,
    t_employees_profile_aggr.sum_out_total_cash_amt,
    t_employees_profile_aggr.sum_out_m2m,
    t_employees_profile_aggr.cnt_client,
    t_employees_profile_aggr.cnt_dst_client_dt,
    t_employees_profile_aggr.sum_profit_all_products,
    t_employees_profile_aggr.sum_aum_amt
   FROM s_grnplm_vd_rozn_ss_core.t_employees_profile_aggr;


-- source: greenplum/scripts/core_dm/view/v_etl_bk9scn.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.v_etl_bk9scn (view)
create or replace view s_grnplm_vd_rozn_ss_core_dm.v_etl_bk9scn as
select
  dmmartcd,
  scenariocd,
  sql_level,
  sql_thread,
  sql_order,
  sql_line,
  description
from s_grnplm_vd_rozn_ss_stg.etl_bk9scn;


-- source: greenplum/scripts/stg/view/v_ft_dep_agrmnt_state_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_ft_dep_agrmnt_state_union (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_ft_dep_agrmnt_state_union
AS SELECT t_ft_dep_agrmnt_state_union.day_part,
    t_ft_dep_agrmnt_state_union.dep_agrmnt_dk,
    t_ft_dep_agrmnt_state_union.dep_curr_bal_rub_amt,
    t_ft_dep_agrmnt_state_union.tb_cd,
    t_ft_dep_agrmnt_state_union.epk_id
   FROM s_grnplm_vd_rozn_ss_stg.t_ft_dep_agrmnt_state_union;


-- source: greenplum/scripts/stg/view/v_ft_dep_agrmnt_state_union_aggr.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_ft_dep_agrmnt_state_union_aggr (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_ft_dep_agrmnt_state_union_aggr
AS WITH month_data AS (
         SELECT date_trunc('month'::text, t_ft_dep_agrmnt_state_union_1.day_part::timestamp with time zone) AS month_start
           FROM s_grnplm_vd_rozn_ss_stg.t_ft_dep_agrmnt_state_union t_ft_dep_agrmnt_state_union_1
          GROUP BY date_trunc('month'::text, t_ft_dep_agrmnt_state_union_1.day_part::timestamp with time zone)
        ), full_months AS (
         SELECT md.month_start
           FROM month_data md
          WHERE (EXISTS ( SELECT 1
                   FROM s_grnplm_vd_rozn_ss_stg.t_ft_dep_agrmnt_state_union stg
                  WHERE date_trunc('month'::text, stg.day_part::timestamp with time zone) = md.month_start AND stg.day_part >= (md.month_start + '00:00:00'::interval)::date AND stg.day_part <= (md.month_start + '1 mon -1 days'::interval)::date
                  GROUP BY date_trunc('month'::text, stg.day_part::timestamp with time zone)
                 HAVING count(DISTINCT date_part('day'::text, stg.day_part))::double precision = date_part('day'::text, md.month_start + '1 mon -1 days'::interval)))
        )
 SELECT t_ft_dep_agrmnt_state_union.day_part AS report_dt,
    t_ft_dep_agrmnt_state_union.dep_agrmnt_dk,
    avg(t_ft_dep_agrmnt_state_union.dep_curr_bal_rub_amt) AS dep_avg_mnth_bal_rub_amt
   FROM s_grnplm_vd_rozn_ss_stg.t_ft_dep_agrmnt_state_union
  WHERE (date_trunc('month'::text, t_ft_dep_agrmnt_state_union.day_part::timestamp with time zone) IN ( SELECT full_months.month_start
           FROM full_months))
  GROUP BY t_ft_dep_agrmnt_state_union.day_part, t_ft_dep_agrmnt_state_union.dep_agrmnt_dk
  ORDER BY t_ft_dep_agrmnt_state_union.day_part;


-- source: greenplum/scripts/core/view/v_ft_parent_features_flags.sql
-- object: s_grnplm_vd_rozn_ss_core.v_ft_parent_features_flags (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core.v_ft_parent_features_flags
AS SELECT ft_parent_features.report_dt,
    ft_parent_features.epk_id,
    ft_parent_features.aliment_receiver_flg,
    ft_parent_features.maternity_type_amt,
    ft_parent_features.birth_predict_dt,
    ft_parent_features.child_num,
    ft_parent_features.months18_model_num,
    ft_parent_features.years3_dict_num,
    ft_parent_features.years3_model_num,
    ft_parent_features.aliment_model_num,
    ft_parent_features.benefits_type_num,
    ft_parent_features.benefits_model_num,
    ft_parent_features.birth_dict_num,
    ft_parent_features.disabled_model_num,
    ft_parent_features.child_many_type_num,
    ft_parent_features.maternity_model_num,
    ft_parent_features.orphans_model_num,
    ft_parent_features.pregnancy_dict_num,
    ft_parent_features.pregnancy_model_num,
    ft_parent_features.pl_school_ap_amt,
    ft_parent_features.school_ap_amt,
    ft_parent_features.child_brand_txn_amt,
    ft_parent_features.pl_school_ap_num,
    ft_parent_features.school_ap_num,
    ft_parent_features.child_brand_txn_num,
    ( SELECT item.payment_amt
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_0_3'::text) AS covid_0_3_amt,
    ( SELECT item.child_num
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_0_3'::text) AS covid_0_3_child_num,
    ( SELECT item.info_dt
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_0_3'::text) AS covid_0_3_last_payment_dt,
    ( SELECT item.payment_amt
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_0_8'::text) AS covid_0_8_amt,
    ( SELECT item.child_num
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_0_8'::text) AS covid_0_8_child_num,
    ( SELECT item.info_dt
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_0_8'::text) AS covid_0_8_last_payment_dt,
    ( SELECT item.payment_amt
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_3_16'::text) AS covid_3_16_amt,
    ( SELECT item.child_num
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_3_16'::text) AS covid_3_16_child_num,
    ( SELECT item.info_dt
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_3_16'::text) AS covid_3_16_last_payment_dt,
    ( SELECT item.payment_amt
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_6_18'::text) AS covid_6_18_amt,
    ( SELECT item.child_num
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_6_18'::text) AS covid_6_18_child_num,
    ( SELECT item.info_dt
           FROM unnest(ft_parent_features.static_info_arr) item(info_type_cd, info_dt, payment_amt, child_num)
          WHERE item.info_type_cd::text = 'COVID_6_18'::text) AS covid_6_18_last_payment_dt,
    ft_parent_features.weight_prc,
    ft_parent_features.source_cd,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_almost_1yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_almost_2yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_almost_3yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_almost_4yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_almost_5yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_almost_6yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_almost_14yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_almost_18yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_0yr_1yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_0yr_1_5yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_0yr_3yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_0yr_7yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_0yr_18yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_1yr_3yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_1_5yr_3yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_3yr_5yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_3yr_6yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_3yr_7yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_5yr_6yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_5yr_7yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_6yr_14yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_7yr_10yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_7yr_13yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_7yr_14yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_10yr_13yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_13yr_15yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_14yr_18yr_flg,
    bitand(ft_parent_features.birth_month_bitmask_val, '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111100000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS has_child_15yr_18yr_flg,
    ft_pregn_epk.epk_id IS NOT NULL OR ft_parent_features.years3_dict_num > 0 OR ft_parent_features.years3_model_num > 0 OR ft_parent_features.birth_predict_dt IS NOT NULL OR bitand(ft_parent_features.birth_month_bitmask_val, '111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'::"bit") <> '00000000'::bit(264) AS bmm_flg,
        CASE
            WHEN ft_pregn_epk.epk_id IS NOT NULL THEN true
            ELSE false
        END AS pregn_flg
   FROM s_grnplm_vd_rozn_ss_core.ft_parent_features
     LEFT JOIN s_grnplm_vd_rozn_ss_core.ft_pregn_epk ft_pregn_epk ON ft_pregn_epk.epk_id = ft_parent_features.epk_id AND ft_pregn_epk.report_dt = ft_parent_features.report_dt;


-- source: greenplum/scripts/core_dm/view/ft_parent_features_flags.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.ft_parent_features_flags (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core_dm.ft_parent_features_flags
AS SELECT v_ft_parent_features_flags.report_dt,
    v_ft_parent_features_flags.epk_id,
    v_ft_parent_features_flags.aliment_receiver_flg,
    v_ft_parent_features_flags.maternity_type_amt,
    v_ft_parent_features_flags.birth_predict_dt,
    v_ft_parent_features_flags.child_num,
    v_ft_parent_features_flags.months18_model_num,
    v_ft_parent_features_flags.years3_dict_num,
    v_ft_parent_features_flags.years3_model_num,
    v_ft_parent_features_flags.aliment_model_num,
    v_ft_parent_features_flags.benefits_type_num,
    v_ft_parent_features_flags.benefits_model_num,
    v_ft_parent_features_flags.birth_dict_num,
    v_ft_parent_features_flags.disabled_model_num,
    v_ft_parent_features_flags.child_many_type_num,
    v_ft_parent_features_flags.maternity_model_num,
    v_ft_parent_features_flags.orphans_model_num,
    v_ft_parent_features_flags.pregnancy_dict_num,
    v_ft_parent_features_flags.pregnancy_model_num,
    v_ft_parent_features_flags.pl_school_ap_amt,
    v_ft_parent_features_flags.school_ap_amt,
    v_ft_parent_features_flags.child_brand_txn_amt,
    v_ft_parent_features_flags.pl_school_ap_num,
    v_ft_parent_features_flags.school_ap_num,
    v_ft_parent_features_flags.child_brand_txn_num,
    v_ft_parent_features_flags.covid_0_3_amt,
    v_ft_parent_features_flags.covid_0_3_child_num,
    v_ft_parent_features_flags.covid_0_3_last_payment_dt,
    v_ft_parent_features_flags.covid_0_8_amt,
    v_ft_parent_features_flags.covid_0_8_child_num,
    v_ft_parent_features_flags.covid_0_8_last_payment_dt,
    v_ft_parent_features_flags.covid_3_16_amt,
    v_ft_parent_features_flags.covid_3_16_child_num,
    v_ft_parent_features_flags.covid_3_16_last_payment_dt,
    v_ft_parent_features_flags.covid_6_18_amt,
    v_ft_parent_features_flags.covid_6_18_child_num,
    v_ft_parent_features_flags.covid_6_18_last_payment_dt,
    v_ft_parent_features_flags.weight_prc,
    v_ft_parent_features_flags.source_cd,
    v_ft_parent_features_flags.has_child_almost_1yr_flg,
    v_ft_parent_features_flags.has_child_almost_2yr_flg,
    v_ft_parent_features_flags.has_child_almost_3yr_flg,
    v_ft_parent_features_flags.has_child_almost_4yr_flg,
    v_ft_parent_features_flags.has_child_almost_5yr_flg,
    v_ft_parent_features_flags.has_child_almost_6yr_flg,
    v_ft_parent_features_flags.has_child_almost_14yr_flg,
    v_ft_parent_features_flags.has_child_almost_18yr_flg,
    v_ft_parent_features_flags.has_child_0yr_1yr_flg,
    v_ft_parent_features_flags.has_child_0yr_1_5yr_flg,
    v_ft_parent_features_flags.has_child_0yr_3yr_flg,
    v_ft_parent_features_flags.has_child_0yr_7yr_flg,
    v_ft_parent_features_flags.has_child_0yr_18yr_flg,
    v_ft_parent_features_flags.has_child_1yr_3yr_flg,
    v_ft_parent_features_flags.has_child_1_5yr_3yr_flg,
    v_ft_parent_features_flags.has_child_3yr_5yr_flg,
    v_ft_parent_features_flags.has_child_3yr_6yr_flg,
    v_ft_parent_features_flags.has_child_3yr_7yr_flg,
    v_ft_parent_features_flags.has_child_5yr_6yr_flg,
    v_ft_parent_features_flags.has_child_5yr_7yr_flg,
    v_ft_parent_features_flags.has_child_6yr_14yr_flg,
    v_ft_parent_features_flags.has_child_7yr_10yr_flg,
    v_ft_parent_features_flags.has_child_7yr_13yr_flg,
    v_ft_parent_features_flags.has_child_7yr_14yr_flg,
    v_ft_parent_features_flags.has_child_10yr_13yr_flg,
    v_ft_parent_features_flags.has_child_13yr_15yr_flg,
    v_ft_parent_features_flags.has_child_14yr_18yr_flg,
    v_ft_parent_features_flags.has_child_15yr_18yr_flg,
    v_ft_parent_features_flags.bmm_flg,
    v_ft_parent_features_flags.pregn_flg
   FROM s_grnplm_vd_rozn_ss_core.v_ft_parent_features_flags;


-- source: greenplum/scripts/exchange/view/ft_parent_features_flags.sql
-- object: s_grnplm_vd_rozn_ss_exchange.ft_parent_features_flags (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.ft_parent_features_flags
AS SELECT v_ft_parent_features_flags.report_dt,
    v_ft_parent_features_flags.epk_id,
    v_ft_parent_features_flags.aliment_receiver_flg,
    v_ft_parent_features_flags.maternity_type_amt,
    v_ft_parent_features_flags.birth_predict_dt,
    v_ft_parent_features_flags.child_num,
    v_ft_parent_features_flags.months18_model_num,
    v_ft_parent_features_flags.years3_dict_num,
    v_ft_parent_features_flags.years3_model_num,
    v_ft_parent_features_flags.aliment_model_num,
    v_ft_parent_features_flags.benefits_type_num,
    v_ft_parent_features_flags.benefits_model_num,
    v_ft_parent_features_flags.birth_dict_num,
    v_ft_parent_features_flags.disabled_model_num,
    v_ft_parent_features_flags.child_many_type_num,
    v_ft_parent_features_flags.maternity_model_num,
    v_ft_parent_features_flags.orphans_model_num,
    v_ft_parent_features_flags.pregnancy_dict_num,
    v_ft_parent_features_flags.pregnancy_model_num,
    v_ft_parent_features_flags.pl_school_ap_amt,
    v_ft_parent_features_flags.school_ap_amt,
    v_ft_parent_features_flags.child_brand_txn_amt,
    v_ft_parent_features_flags.pl_school_ap_num,
    v_ft_parent_features_flags.school_ap_num,
    v_ft_parent_features_flags.child_brand_txn_num,
    v_ft_parent_features_flags.covid_0_3_amt,
    v_ft_parent_features_flags.covid_0_3_child_num,
    v_ft_parent_features_flags.covid_0_3_last_payment_dt,
    v_ft_parent_features_flags.covid_0_8_amt,
    v_ft_parent_features_flags.covid_0_8_child_num,
    v_ft_parent_features_flags.covid_0_8_last_payment_dt,
    v_ft_parent_features_flags.covid_3_16_amt,
    v_ft_parent_features_flags.covid_3_16_child_num,
    v_ft_parent_features_flags.covid_3_16_last_payment_dt,
    v_ft_parent_features_flags.covid_6_18_amt,
    v_ft_parent_features_flags.covid_6_18_child_num,
    v_ft_parent_features_flags.covid_6_18_last_payment_dt,
    v_ft_parent_features_flags.weight_prc,
    v_ft_parent_features_flags.source_cd,
    v_ft_parent_features_flags.has_child_almost_1yr_flg,
    v_ft_parent_features_flags.has_child_almost_2yr_flg,
    v_ft_parent_features_flags.has_child_almost_3yr_flg,
    v_ft_parent_features_flags.has_child_almost_4yr_flg,
    v_ft_parent_features_flags.has_child_almost_5yr_flg,
    v_ft_parent_features_flags.has_child_almost_6yr_flg,
    v_ft_parent_features_flags.has_child_almost_14yr_flg,
    v_ft_parent_features_flags.has_child_almost_18yr_flg,
    v_ft_parent_features_flags.has_child_0yr_1yr_flg,
    v_ft_parent_features_flags.has_child_0yr_1_5yr_flg,
    v_ft_parent_features_flags.has_child_0yr_3yr_flg,
    v_ft_parent_features_flags.has_child_0yr_7yr_flg,
    v_ft_parent_features_flags.has_child_0yr_18yr_flg,
    v_ft_parent_features_flags.has_child_1yr_3yr_flg,
    v_ft_parent_features_flags.has_child_1_5yr_3yr_flg,
    v_ft_parent_features_flags.has_child_3yr_5yr_flg,
    v_ft_parent_features_flags.has_child_3yr_6yr_flg,
    v_ft_parent_features_flags.has_child_3yr_7yr_flg,
    v_ft_parent_features_flags.has_child_5yr_6yr_flg,
    v_ft_parent_features_flags.has_child_5yr_7yr_flg,
    v_ft_parent_features_flags.has_child_6yr_14yr_flg,
    v_ft_parent_features_flags.has_child_7yr_10yr_flg,
    v_ft_parent_features_flags.has_child_7yr_13yr_flg,
    v_ft_parent_features_flags.has_child_7yr_14yr_flg,
    v_ft_parent_features_flags.has_child_10yr_13yr_flg,
    v_ft_parent_features_flags.has_child_13yr_15yr_flg,
    v_ft_parent_features_flags.has_child_14yr_18yr_flg,
    v_ft_parent_features_flags.has_child_15yr_18yr_flg,
    v_ft_parent_features_flags.bmm_flg,
    v_ft_parent_features_flags.pregn_flg
   FROM s_grnplm_vd_rozn_ss_core.v_ft_parent_features_flags;


-- source: greenplum/scripts/exchange/view/v_initiative_major_cx.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_initiative_major_cx (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_initiative_major_cx
AS SELECT
    insert_dt,
    initiative,
    type_issue,
    issuestatus,
    summary,
    description,
    created,
    resolutiondate,
    division_initiator,
    division_executor,
    metric_prod1,
    metric_prod1_pln,
    cat_metric,
    metric_prod1_fct,
    delta_metric_prod1_pln,
    start_implement,
    initiative_coordinator,
    respons_implement,
    expenses_opex,
    reach,
    income_value,
    dt_inst_prom,
    label,
    now_status
   FROM s_grnplm_vd_rozn_ss_core.t_dm_initiative_major_cx;


-- source: greenplum/scripts/reports/view/v_initiative_major_cx.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_initiative_major_cx (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_initiative_major_cx
AS SELECT
    insert_dt,
    initiative,
    type_issue,
    issuestatus,
    summary,
    description,
    created,
    resolutiondate,
    division_initiator,
    division_executor,
    metric_prod1,
    metric_prod1_pln,
    cat_metric,
    metric_prod1_fct,
    delta_metric_prod1_pln,
    start_implement,
    initiative_coordinator,
    respons_implement,
    expenses_opex,
    reach,
    income_value,
    dt_inst_prom,
    label,
    now_status
   FROM s_grnplm_vd_rozn_ss_core.t_dm_initiative_major_cx;


-- source: greenplum/scripts/exchange/view/v_jira_sigma_alpha_releases.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_jira_sigma_alpha_releases (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_jira_sigma_alpha_releases
AS SELECT jira_sigma_alpha_releases.block,
    jira_sigma_alpha_releases.dit,
    jira_sigma_alpha_releases.tribe,
    jira_sigma_alpha_releases.team,
    jira_sigma_alpha_releases.product,
    jira_sigma_alpha_releases.project_name,
    jira_sigma_alpha_releases.release_num,
    jira_sigma_alpha_releases.release_url,
    jira_sigma_alpha_releases.release_topic,
    jira_sigma_alpha_releases.release_created,
    jira_sigma_alpha_releases.release_status,
    jira_sigma_alpha_releases.it_object_num,
    jira_sigma_alpha_releases.it_object_name,
    jira_sigma_alpha_releases.platform_sber,
    jira_sigma_alpha_releases.ci_num,
    jira_sigma_alpha_releases.ci_name,
    jira_sigma_alpha_releases.release_type,
    jira_sigma_alpha_releases.date_prom_install,
    jira_sigma_alpha_releases.description,
    jira_sigma_alpha_releases.reporter,
    jira_sigma_alpha_releases.assignee,
    jira_sigma_alpha_releases.rov_num,
    jira_sigma_alpha_releases.rov_url,
    jira_sigma_alpha_releases.rov_topic,
    jira_sigma_alpha_releases.rov_status,
    jira_sigma_alpha_releases.start_dt_integration,
    jira_sigma_alpha_releases.end_dt_integration,
    jira_sigma_alpha_releases.rov_dt_update,
    jira_sigma_alpha_releases.providing_unit_block,
    jira_sigma_alpha_releases.providing_unit_detail,
    jira_sigma_alpha_releases.unavailability_servers,
    jira_sigma_alpha_releases.fio_it_manager,
    jira_sigma_alpha_releases.internal_email_manager,
    jira_sigma_alpha_releases.external_email_manager,
    jira_sigma_alpha_releases.time_unavailability,
    jira_sigma_alpha_releases.start_dt_unavailability,
    jira_sigma_alpha_releases.end_dt_unavailability,
    jira_sigma_alpha_releases.flg_dt_unavailability_correction
   FROM s_grnplm_vd_rozn_ss_core.jira_sigma_alpha_releases;


-- source: greenplum/scripts/exchange/view/v_new_mill_pens.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_new_mill_pens (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_new_mill_pens
AS SELECT t_new_mill_pens.epk_id,
    t_new_mill_pens.first_pay AS first_payment_date
   FROM s_grnplm_vd_rozn_ss_core.t_new_mill_pens;


-- source: greenplum/scripts/exchange/view/v_observability_dash_cx.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_observability_dash_cx (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_observability_dash_cx
AS SELECT
    insert_dt,
    lvl_0,
    lvl_1,
    lvl_2,
    lvl_3,
    lvl_4,
    lvl_5,
    lvl_6,
    lvl_7,
    lvl_8,
    lvl_9,
    lvl_10,
    lvl_11,
    lvl_12,
    lvl_13,
    lvl_14,
    lvl_15,
    lvl_16,
    lvl_17,
    issuetype,
    dt_inst_prom,
    summary,
    status,
    assignee,
    issue,
    fix_version,
    label,
    division_executor,
    epic_name,
    division_initiator,
    description,
    reporter,
    begin_dt,
    duedate,
    pln_start,
    pln_end,
    rsp_implm
   FROM s_grnplm_vd_rozn_ss_core.t_dm_observability_dash_cx;


-- source: greenplum/scripts/reports/view/v_observability_dash_cx.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_observability_dash_cx (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_observability_dash_cx AS
SELECT
    insert_dt,
    lvl_0,
    lvl_1,
    lvl_2,
    lvl_3,
    lvl_4,
    lvl_5,
    lvl_6,
    lvl_7,
    lvl_8,
    lvl_9,
    lvl_10,
    lvl_11,
    lvl_12,
    lvl_13,
    lvl_14,
    lvl_15,
    lvl_16,
    lvl_17,
    issuetype,
    dt_inst_prom,
    summary,
    status,
    assignee,
    issue,
    fix_version,
    label,
    division_executor,
    epic_name,
    division_initiator,
    description,
    reporter,
    begin_dt,
    duedate,
    pln_start,
    pln_end,
    rsp_implm
FROM s_grnplm_vd_rozn_ss_core.t_dm_observability_dash_cx
WHERE insert_dt = (
    SELECT MAX(insert_dt)
    FROM s_grnplm_vd_rozn_ss_core.t_dm_observability_dash_cx
);


-- source: greenplum/scripts/exchange/view/v_paket_uslug_cx.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_paket_uslug_cx (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_paket_uslug_cx
AS SELECT t_cx_package_det.id,
    t_cx_package_det.epk_id,
    t_cx_package_det.tp_connection_dt,
    t_cx_package_det.row_actual_to_dt,
    t_cx_package_det.tp_offer_name,
    t_cx_package_det.tp_offer_dt,
    t_cx_package_det.code_pu,
    t_cx_package_det.tp_kind_name,
    t_cx_package_det.report_dt,
    t_cx_package_det.report_dt_week,
    t_cx_package_det.status_date,
    t_cx_package_det.level_pu,
    t_cx_package_det.prev_level,
    t_cx_package_det.change_channel_code,
    t_cx_package_det.campaign_num
   FROM s_grnplm_vd_rozn_ss_core.t_cx_package_det;


-- source: greenplum/scripts/exchange/view/v_pens_payment.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_pens_payment (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_pens_payment
AS SELECT t_pens_payment.targetday,
    t_pens_payment.epk_id,
    t_pens_payment.pens_type,
    t_pens_payment.tb,
    t_pens_payment.gosb,
    t_pens_payment.amount,
    t_pens_payment.dead_flag,
    t_pens_payment.churn,
    t_pens_payment.inflow,
    t_pens_payment.seg_age,
    t_pens_payment.gender_cd
   FROM s_grnplm_vd_rozn_ss_core.t_pens_payment;


-- source: greenplum/scripts/core_dm/view/v_ref_ctl_source_params.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.v_ref_ctl_source_params (view)
create or replace view s_grnplm_vd_rozn_ss_core_dm.v_ref_ctl_source_params as
select
  scenariocd,
  ctl_name,
  pxf_server,
  pxf_subscription,
  start_dt,
  end_dt,
  node,
  batch_size,
  is_increment
from s_grnplm_vd_rozn_ss_stg.ref_ctl_source_params;


-- source: greenplum/scripts/exchange/view/v_rep_ekp_rkicp_tb.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_rep_ekp_rkicp_tb (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_rep_ekp_rkicp_tb (
    p_level,
    order_name,
    tb_id,
    tb_name,
    gosb_id,
    gosb_name,
    p_period,
    dtupdate,
    channel,
    exec_type,
    period_type,
    name_full,
    name_short,
    plan,
    fact,
    fact_minus_t,
    p_rank,
    score,
    vp,
    tr,
    p_cluster,
    metric_weight,
    part_metric_weight,
    metric_dimension
) AS
SELECT
    "Level",
    order_name,
    tb_id,
    tb_name,
    gosb_id,
    gosb_name,
    "period",
    dtupdate,
    channel,
    exec_type,
    period_type,
    name_full,
    name_short,
    plan,
    fact,
    fact_minus_t,
    "rank",
    score,
    vp,
    tr,
    "cluster",
    metric_weight,
    part_metric_weight,
    metric_dimension
FROM s_grnplm_vd_rozn_ss_core.t_rep_ekp_rkicp_tb;


-- source: greenplum/scripts/reports/view/v_rep_ekp_rkicp_tb.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_rep_ekp_rkicp_tb (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_rep_ekp_rkicp_tb (
    p_level,
    order_name,
    tb_id,
    tb_name,
    gosb_id,
    gosb_name,
    p_period,
    dtupdate,
    channel,
    exec_type,
    period_type,
    name_full,
    name_short,
    plan,
    fact,
    fact_minus_t,
    p_rank,
    score,
    vp,
    tr,
    p_cluster,
    metric_weight,
    part_metric_weight,
    metric_dimension
) AS
SELECT
    "Level",
    order_name,
    tb_id,
    tb_name,
    gosb_id,
    gosb_name,
    "period",
    dtupdate,
    channel,
    exec_type,
    period_type,
    name_full,
    name_short,
    plan,
    fact,
    fact_minus_t,
    "rank",
    score,
    vp,
    tr,
    "cluster",
    metric_weight,
    part_metric_weight,
    metric_dimension
FROM s_grnplm_vd_rozn_ss_core.t_rep_ekp_rkicp_tb;


-- source: greenplum/scripts/reports/view/v_reports_foreign_card_mart.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_reports_foreign_card_mart (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_reports_foreign_card_mart
AS SELECT t_core_foreign_card_mart.report_dt,
    t_core_foreign_card_mart.segment_new,
    t_core_foreign_card_mart."Гражданство",
    t_core_foreign_card_mart.cla_all_active_1m_nflag,
    t_core_foreign_card_mart.cla_full_active_nflag,
    t_core_foreign_card_mart.sd_dead_nflag,
    t_core_foreign_card_mart.dep_payroll_client_nflag,
    t_core_foreign_card_mart.new_client_flag,
    t_core_foreign_card_mart.new_card_client,
    t_core_foreign_card_mart."Реактивация",
    t_core_foreign_card_mart.nzd,
    t_core_foreign_card_mart.momentum,
    t_core_foreign_card_mart.cntclt,
    t_core_foreign_card_mart."Открытых карт всего на эту дату",
    t_core_foreign_card_mart."Открыто в этом месяце",
    t_core_foreign_card_mart."Выпущенных карт всего на эту дату",
    t_core_foreign_card_mart."Выпущено в этом месяце"
   FROM s_grnplm_vd_rozn_ss_core.t_core_foreign_card_mart;


-- source: greenplum/scripts/stg/view/v_scd_tariff_plan_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_scd_tariff_plan_union (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_scd_tariff_plan_union
AS SELECT t_scd_tariff_plan_union.row_actual_to_dt,
    t_scd_tariff_plan_union.source_system,
    t_scd_tariff_plan_union.epk_id,
    t_scd_tariff_plan_union.pprb_id,
    t_scd_tariff_plan_union.tp_kind_cd,
    t_scd_tariff_plan_union.tp_kind_name,
    t_scd_tariff_plan_union.status,
    t_scd_tariff_plan_union.close_reason_cd,
    t_scd_tariff_plan_union.status_reason,
    t_scd_tariff_plan_union.tp_connection_dt,
    t_scd_tariff_plan_union.row_actual_to_dt_precalculated,
    t_scd_tariff_plan_union.fact_end_date,
    t_scd_tariff_plan_union.tp_vsp_cd,
    t_scd_tariff_plan_union.tp_tb_cd,
    t_scd_tariff_plan_union.tp_osb_cd,
    t_scd_tariff_plan_union.tp_division_dk,
    t_scd_tariff_plan_union.vsp_start_id,
    t_scd_tariff_plan_union.operator_name,
    t_scd_tariff_plan_union.clerk_start_id,
    t_scd_tariff_plan_union.start_channel,
    t_scd_tariff_plan_union.debtcash,
    t_scd_tariff_plan_union.last_debtday,
    t_scd_tariff_plan_union.tp_offer_end_dt,
    t_scd_tariff_plan_union.tp_offer_duration_mnths,
    t_scd_tariff_plan_union.tp_offer_id,
    t_scd_tariff_plan_union.tp_offer_name,
    t_scd_tariff_plan_union.row_actual_from_dt,
    t_scd_tariff_plan_union.isactual,
    t_scd_tariff_plan_union.row_hash,
    t_scd_tariff_plan_union.main_linked_product_id,
    t_scd_tariff_plan_union.product_num,
    t_scd_tariff_plan_union.campaign_type_code,
    t_scd_tariff_plan_union.campaign_period_end_dttm,
    t_scd_tariff_plan_union.rolling_subscription_status,
    t_scd_tariff_plan_union.next_pay_date,
    t_scd_tariff_plan_union.block_dt,
    t_scd_tariff_plan_union.grace_period_end_dt,
    t_scd_tariff_plan_union.last_prolong_dt,
    t_scd_tariff_plan_union.pay_day_cnt,
    t_scd_tariff_plan_union.payer_sid,
    t_scd_tariff_plan_union.time_zone_txt,
    t_scd_tariff_plan_union.description_txt,
    t_scd_tariff_plan_union.current_payment_dt,
    t_scd_tariff_plan_union.for_pay_commission_flag,
    t_scd_tariff_plan_union.mismatch_period_cnt,
    t_scd_tariff_plan_union.version_package_ord,
    t_scd_tariff_plan_union.sys_lastchange_package_dttm,
    t_scd_tariff_plan_union.device_type_code,
    t_scd_tariff_plan_union.dependant_history_sid,
    t_scd_tariff_plan_union.dependant_load_task_sid,
    t_scd_tariff_plan_union.package_campaign_history_sid,
    t_scd_tariff_plan_union.rquid_sid,
    t_scd_tariff_plan_union.campaign_num,
    t_scd_tariff_plan_union.init_system_sid,
    t_scd_tariff_plan_union.init_subsystem_sid,
    t_scd_tariff_plan_union.calculated_privilege_level_code,
    t_scd_tariff_plan_union.service_code,
    t_scd_tariff_plan_union.contract_num,
    t_scd_tariff_plan_union.device_code,
    t_scd_tariff_plan_union.status_code,
    t_scd_tariff_plan_union.comment_txt,
    t_scd_tariff_plan_union.repeat_cnt,
    t_scd_tariff_plan_union.commission_invoice_sid,
    t_scd_tariff_plan_union.service_beneficiary_epk_id,
    t_scd_tariff_plan_union.private_service_package_history_sid,
    t_scd_tariff_plan_union.service_start_dttm,
    t_scd_tariff_plan_union.status_dttm,
    t_scd_tariff_plan_union.version_history_ord,
    t_scd_tariff_plan_union.sys_lastchange_package_history_dttm,
    t_scd_tariff_plan_union.change_channel_code,
    t_scd_tariff_plan_union.application_dttm,
    t_scd_tariff_plan_union.privilege_refresh_dt,
    t_scd_tariff_plan_union.fixed_privilege_level_code,
    t_scd_tariff_plan_union.privilege_status_reason_txt,
    t_scd_tariff_plan_union.previous_owner_sid,
    t_scd_tariff_plan_union.settlement_dt,
    t_scd_tariff_plan_union.tariff_plan_sid,
    t_scd_tariff_plan_union.actual_privilege_category_code,
    t_scd_tariff_plan_union.fixed_privilege_category_code,
    t_scd_tariff_plan_union.price_rub_amt,
    t_scd_tariff_plan_union.actual_privilege_level_code,
    t_scd_tariff_plan_union.application_id,
    t_scd_tariff_plan_union.pty_cod_id,
    t_scd_tariff_plan_union.untb_id,
    t_scd_tariff_plan_union.instance,
    t_scd_tariff_plan_union.ctl_loading,
    t_scd_tariff_plan_union.ctl_validfrom,
    t_scd_tariff_plan_union.ctl_action
   FROM s_grnplm_vd_rozn_ss_stg.t_scd_tariff_plan_union;


-- source: greenplum/scripts/stg/view/v_scd_tariff_plan_union_mrk.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_scd_tariff_plan_union_mrk (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_scd_tariff_plan_union_mrk
AS SELECT t_scd_tariff_plan_union.epk_id,
    t_scd_tariff_plan_union.status,
    t_scd_tariff_plan_union.tp_kind_cd,
    t_scd_tariff_plan_union.actual_privilege_level_code,
    t_scd_tariff_plan_union.tp_connection_dt
   FROM s_grnplm_vd_rozn_ss_stg.t_scd_tariff_plan_union
  WHERE t_scd_tariff_plan_union.row_actual_to_dt = '9999-12-31'::text AND t_scd_tariff_plan_union.source_system = 'PPRB'::text;


-- source: greenplum/scripts/exchange/view/v_special_needs_epk.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_special_needs_epk (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.v_special_needs_epk
AS SELECT
    epk_id,
    fm_objectid,
    fm_name,
    startdate,
    enddate,
    updatedatetime,
    skipdatetime,
    cdci_objectid,
    cdci_name,
    active_flag,
    insdate,
    deathdate
   FROM s_grnplm_vd_rozn_ss_core.ft_special_needs_epk;


-- source: greenplum/scripts/core_dm/view/v_srv_procedure_log.sql
-- object: s_grnplm_vd_rozn_ss_core_dm.v_srv_procedure_log (view)
create or replace view s_grnplm_vd_rozn_ss_core_dm.v_srv_procedure_log as
select
  run_id,
  event_ts,
  procedure_nm,
  event_type_cd,
  event_txt
from s_grnplm_vd_rozn_ss_core.srv_procedure_log;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_custom_field_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_alpha as
select
       archived,
       category,
       description,
       id,
       index,
       name,
       project_id,
       required,
       type
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_custom_field_option_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_option_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_option_alpha as
select
       archived,
       custom_field_id,
       id,
       index,
       name
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_option_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_custom_field_option_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_option_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_option_sigma as
select
       archived,
       custom_field_id,
       id,
       index,
       name
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_option_sigma;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_custom_field_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_sigma as
select
       archived,
       category,
       description,
       id,
       index,
       name,
       project_id,
       required,
       type
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_sigma;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_custom_field_value_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_value_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_value_alpha as
select
       boolean_value,
       custom_field_id,
       date_value,
       decimal_value,
       id,
       int_value,
       step_id,
       string_value,
       test_case_id,
       test_run_id,
       test_script_result_id,
       test_set_id,
       test_result_id
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_value_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_custom_field_value_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_value_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_custom_field_value_sigma as
select
       boolean_value,
       custom_field_id,
       date_value,
       decimal_value,
       id,
       int_value,
       step_id,
       string_value,
       test_case_id,
       test_run_id,
       test_script_result_id,
       test_set_id,
       test_result_id
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_custom_field_value_sigma;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_result_status_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_result_status_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_result_status_alpha as
select
       "color",
       "default",
       "description",
       "group",
       "i18n_key",
       "icon_class",
       "id",
       "index",
       "is_archived",
       "name",
       "project_id"
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_result_status_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_result_status_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_result_status_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_result_status_sigma as
select
       "color",
       "default",
       "description",
       "group",
       "i18n_key",
       "icon_class",
       "id",
       "index",
       "is_archived",
       "name",
       "project_id"
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_result_status_sigma;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_test_case_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_test_case_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_test_case_alpha as
select
       archived,
       average_time,
       component_id,
       created_by,
       created_on,
       estimated_time,
       folder_id,
       id,
       key,
       last_test_result_status_id,
       latest_version,
       major_version,
       name,
       objective,
       owner,
       precondition,
       priority_id,
       project_id,
       status_id,
       test_script_id,
       test_script_type,
       updated_by,
       updated_on,
       param_type
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_case_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_test_case_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_test_case_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_test_case_sigma as
select
       archived,
       average_time,
       component_id,
       created_by,
       created_on,
       estimated_time,
       folder_id,
       id,
       key,
       last_test_result_status_id,
       latest_version,
       major_version,
       name,
       objective,
       owner,
       precondition,
       priority_id,
       project_id,
       status_id,
       test_script_id,
       test_script_type,
       updated_by,
       updated_on,
       param_type
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_case_sigma;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_test_result_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_test_result_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_test_result_alpha as
select
       automated,
       comment,
       created_by,
       created_on,
       environment_id,
       estimated_time,
       execution_date,
       execution_time,
       id,
       index,
       last_test_result,
       test_case_id,
       test_result_status_id,
       test_run_id,
       test_run_item_id,
       updated_by,
       updated_on,
       user_key,
       planned_start_date,
       jira_version_id,
       key,
       planned_end_date,
       actual_start_date,
       assigned_to,
       sprint_id
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_result_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_ao_4d28dd_test_result_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_test_result_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_4d28dd_test_result_sigma as
select
       automated,
       comment,
       created_by,
       created_on,
       environment_id,
       estimated_time,
       execution_date,
       execution_time,
       id,
       index,
       last_test_result,
       test_case_id,
       test_result_status_id,
       test_run_id,
       test_run_item_id,
       updated_by,
       updated_on,
       user_key,
       planned_start_date,
       jira_version_id,
       key,
       planned_end_date,
       actual_start_date,
       assigned_to,
       sprint_id
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_4d28dd_test_result_sigma;


-- source: greenplum/scripts/stg/view/v_stg_ao_60db71_sprint_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_60db71_sprint_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_60db71_sprint_alpha as
select
       closed,
       complete_date,
       end_date,
       id,
       name,
       rapid_view_id,
       started,
       start_date,
       sequence,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_60db71_sprint_alpha;


-- source: greenplum/scripts/stg/view/v_stg_ao_60db71_sprint_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ao_60db71_sprint_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_ao_60db71_sprint_sigma as
select
       closed,
       complete_date,
       end_date,
       id,
       name,
       rapid_view_id,
       started,
       start_date,
       sequence,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_ao_60db71_sprint_sigma;


-- source: greenplum/scripts/stg/view/v_stg_app_user.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_app_user (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_app_user
AS SELECT t_stg_app_user.id,
    t_stg_app_user.user_key,
    t_stg_app_user.lower_user_name,
    t_stg_app_user.ctl_validfrom,
    t_stg_app_user.ctl_action,
    t_stg_app_user.ctl_loading,
    t_stg_app_user.ctl_filename
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_app_user;


-- source: greenplum/scripts/stg/view/v_stg_app_user_jira_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_app_user_jira_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_app_user_jira_alpha as
select
       id,
       user_key,
       lower_user_name,
       ctl_validfrom,
       ctl_action,
       ctl_loading,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_app_user_jira_alpha;


-- source: greenplum/scripts/stg/view/v_stg_bo_je_details_h.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_bo_je_details_h (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_bo_je_details_h
AS SELECT t_stg_bo_je_details_h.report_dt,
    t_stg_bo_je_details_h.epk_id,
    t_stg_bo_je_details_h.agrmnt_id,
    t_stg_bo_je_details_h.trans_type,
    t_stg_bo_je_details_h.currency,
    t_stg_bo_je_details_h.amount_lcl
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_bo_je_details_h;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_changegroup_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_changegroup_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_changegroup_alpha as
select
       id,
       issueid,
       author,
       created,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_changegroup_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_changegroup_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_changegroup_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_changegroup_sigma as
select
       id,
       issueid,
       author,
       created,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_changegroup_sigma;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_changeitem_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_changeitem_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_changeitem_alpha as
select
       id,
       groupid,
       fieldtype,
       field,
       oldvalue,
       oldstring,
       newvalue,
       newstring
from s_grnplm_vd_rozn_ss_stg.t_stg_changeitem_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_changeitem_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_changeitem_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_changeitem_sigma as
select
    id,
    groupid,
    fieldtype,
    field,
    oldvalue,
    oldstring,
    newvalue,
    newstring
from s_grnplm_vd_rozn_ss_stg.t_stg_changeitem_sigma;


-- source: greenplum/scripts/stg/view/v_stg_checkrestrictionsevent.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_checkrestrictionsevent (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_checkrestrictionsevent
AS SELECT t_stg_checkrestrictionsevent.createdate,
    t_stg_checkrestrictionsevent.id,
    t_stg_checkrestrictionsevent.messageid,
    t_stg_checkrestrictionsevent.process,
    t_stg_checkrestrictionsevent.process_short_foreign_key,
    t_stg_checkrestrictionsevent.sourceid,
    t_stg_checkrestrictionsevent.transactionid,
    t_stg_checkrestrictionsevent.ucpid,
    t_stg_checkrestrictionsevent.version,
    t_stg_checkrestrictionsevent.key,
    t_stg_checkrestrictionsevent.ctl_validfrom,
    t_stg_checkrestrictionsevent.ctl_action,
    t_stg_checkrestrictionsevent.ctl_loading,
    t_stg_checkrestrictionsevent.ctl_csn
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_checkrestrictionsevent;


-- source: greenplum/scripts/stg/view/v_stg_checkrestrictionsprocess.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_checkrestrictionsprocess (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_checkrestrictionsprocess
AS SELECT t_stg_checkrestrictionsprocess.createdate,
    t_stg_checkrestrictionsprocess.enddate,
    t_stg_checkrestrictionsprocess.errorcode,
    t_stg_checkrestrictionsprocess.errormessage,
    t_stg_checkrestrictionsprocess.id,
    t_stg_checkrestrictionsprocess.outcome,
    t_stg_checkrestrictionsprocess.processinstanceid,
    t_stg_checkrestrictionsprocess.status,
    t_stg_checkrestrictionsprocess.taxidfound,
    t_stg_checkrestrictionsprocess.taxservicerejectionreasoncode,
    t_stg_checkrestrictionsprocess.transactionid,
    t_stg_checkrestrictionsprocess.ucpid,
    t_stg_checkrestrictionsprocess.updatedate,
    t_stg_checkrestrictionsprocess.version,
    t_stg_checkrestrictionsprocess.key,
    t_stg_checkrestrictionsprocess.ctl_validfrom,
    t_stg_checkrestrictionsprocess.ctl_action,
    t_stg_checkrestrictionsprocess.ctl_loading,
    t_stg_checkrestrictionsprocess.ctl_csn
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_checkrestrictionsprocess;


-- source: greenplum/scripts/stg/view/v_stg_cirelationsm1.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_cirelationsm1 (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_cirelationsm1
AS SELECT t_stg_cirelationsm1.logical_name,
    t_stg_cirelationsm1.tps_related_cis
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_cirelationsm1;


-- source: greenplum/scripts/stg/view/v_stg_client_operations.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_client_operations (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_client_operations as
select
       day_part,
       sender_epk_id,
       scenario,
       receiver_ps_bank_id,
       summarub,
       sender_ps_bank_id,
       receiver_epk_id,
       product,
       system,
       direction,
       p2p_m2m,
       receiver_bank,
       sender_bank
from s_grnplm_vd_rozn_ss_stg.t_stg_client_operations;


-- source: greenplum/scripts/stg/view/v_stg_customfield_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_customfield_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_customfield_alpha as
select
       id,
       customfieldtypekey,
       customfieldsearcherkey,
       cfname,
       description,
       defaultvalue,
       fieldtype,
       project,
       issuetype,
       cfkey,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_customfield_alpha;


-- source: greenplum/scripts/stg/view/v_stg_customfield_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_customfield_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_customfield_sigma as
select
       id,
       customfieldtypekey,
       customfieldsearcherkey,
       cfname,
       description,
       defaultvalue,
       fieldtype,
       project,
       issuetype,
       cfkey,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_customfield_sigma;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_customfieldvalue_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_customfieldvalue_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_customfieldvalue_alpha as
select
       id,
       issue,
       customfield,
       parentkey,
       stringvalue,
       numbervalue,
       textvalue,
       datevalue,
       valuetype,
       updated,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_customfieldvalue_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_customfieldvalue_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_customfieldvalue_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_customfieldvalue_sigma as
select
    id,
    issue,
    customfield,
    parentkey,
    stringvalue,
    numbervalue,
    textvalue,
    datevalue,
    valuetype,
    updated,
    ctl_action,
    ctl_loading,
    ctl_validfrom,
    ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_customfieldvalue_sigma;


-- source: greenplum/scripts/stg/view/v_stg_cwd_user.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_cwd_user (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_cwd_user
AS SELECT t_stg_cwd_user.id,
    t_stg_cwd_user.directory_id,
    t_stg_cwd_user.user_name,
    t_stg_cwd_user.lower_user_name,
    t_stg_cwd_user.active,
    t_stg_cwd_user.created_date,
    t_stg_cwd_user.updated_date,
    t_stg_cwd_user.first_name,
    t_stg_cwd_user.lower_first_name,
    t_stg_cwd_user.last_name,
    t_stg_cwd_user.lower_last_name,
    t_stg_cwd_user.display_name,
    t_stg_cwd_user.lower_display_name,
    t_stg_cwd_user.email_address,
    t_stg_cwd_user.lower_email_address,
    t_stg_cwd_user.credential,
    t_stg_cwd_user.deleted_externally,
    t_stg_cwd_user.external_id,
    t_stg_cwd_user.ctl_action,
    t_stg_cwd_user.ctl_loading,
    t_stg_cwd_user.ctl_validfrom,
    t_stg_cwd_user.ctl_filename
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_cwd_user;


-- source: greenplum/scripts/stg/view/v_stg_cwd_user_jira_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_cwd_user_jira_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_cwd_user_jira_alpha as
select
       id,
       directory_id,
       user_name,
       lower_user_name,
       active,
       created_date,
       updated_date,
       first_name,
       lower_first_name,
       last_name,
       lower_last_name,
       display_name,
       lower_display_name,
       email_address,
       lower_email_address,
       credential,
       deleted_externally,
       external_id,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_cwd_user_jira_alpha;


-- source: greenplum/scripts/stg/view/v_stg_dep_agrmnt_aggr.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_dep_agrmnt_aggr (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_dep_agrmnt_aggr
AS SELECT t_stg_dep_agrmnt_aggr.report_dt,
    t_stg_dep_agrmnt_aggr.epk_id,
    t_stg_dep_agrmnt_aggr.dep_agrmnt_dk,
    t_stg_dep_agrmnt_aggr.dep_curr_bal_rub_amt,
    t_stg_dep_agrmnt_aggr.dep_avg_mnth_bal_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_inf_total_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_inf_payroll_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_inf_social_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_inf_topup_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_inf_new_acct_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_inf_othr_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_otf_wthdr_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_otf_acct_clsr_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_otf_othr_rub_amt,
    t_stg_dep_agrmnt_aggr.txn_otf_total_rub_amt
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_dep_agrmnt_aggr;


-- source: greenplum/scripts/stg/view/v_stg_deposit.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_deposit (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_deposit
AS SELECT t_stg_deposit.objectid,
    t_stg_deposit.epkid,
    t_stg_deposit.office,
    t_stg_deposit.openday,
    t_stg_deposit.state,
    t_stg_deposit.opday,
    t_stg_deposit.opkind,
    t_stg_deposit.expirationday,
    t_stg_deposit.megaid,
    t_stg_deposit.cash5
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_deposit;


-- source: greenplum/scripts/stg/view/v_stg_device2m1.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_device2m1 (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_device2m1
AS SELECT t_stg_device2m1.sb_it_leader_name,
    t_stg_device2m1.id,
    t_stg_device2m1.user_id,
    t_stg_device2m1.tps_up_ci_code,
    t_stg_device2m1.logical_name,
    t_stg_device2m1.tps_blocked,
    t_stg_device2m1.hpc_device_type_rus,
    t_stg_device2m1.tps_block,
    t_stg_device2m1.ci_name,
    t_stg_device2m1.display_name,
    t_stg_device2m1.sb_it_leader_id,
    t_stg_device2m1.tps_purchase_date,
    t_stg_device2m1.tps_service_pack,
    t_stg_device2m1.tps_placement
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_device2m1;


-- source: greenplum/scripts/stg/view/v_stg_dim_ecosys_dzo_client_agg_day.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_dim_ecosys_dzo_client_agg_day (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_dim_ecosys_dzo_client_agg_day
AS SELECT
    bns_lty_amt ,
    bns_lty_cnt ,
    d1 ,
    d2 ,
    epk_id ,
    evt_amt ,
    evt_cnt ,
    evt_id ,
    evt_name ,
    evt_qty,
    host_user_id ,
    partner_id ,
    partner_name ,
    period_id ,
    purchase_flg ,
    row_loading_id ,
    row_update_dtime ,
    src_flg ,
    target_flg
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_day;


-- source: greenplum/scripts/stg/view/v_stg_dim_ecosys_dzo_client_agg_month.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_dim_ecosys_dzo_client_agg_month (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_dim_ecosys_dzo_client_agg_month
AS SELECT
    bns_lty_amt ,
    bns_lty_cnt ,
    d1 ,
    d2 ,
    epk_id ,
    evt_amt ,
    evt_cnt ,
    evt_id ,
    evt_name ,
    evt_qty,
    host_user_id ,
    partner_id ,
    partner_name ,
    period_id ,
    purchase_flg ,
    row_loading_id ,
    row_update_dtime ,
    src_flg ,
    target_flg
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_dim_ecosys_dzo_client_agg_month;


-- source: greenplum/scripts/stg/view/v_stg_epk_compaign_daily.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_epk_campaign_daily (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_epk_campaign_daily as
  select
    epk_id,
    cmpn_ctzshp_cntry_name,
    cmpn_doc_type_id,
    row_actual_from,
    row_actual_to,
    cmpn_nflag_empl_dzo_nflag,
    sbrf_employee_nflag
  from s_grnplm_vd_rozn_ss_stg.t_stg_epk_campaign_daily
;


-- source: greenplum/scripts/stg/view/v_stg_epk_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_epk_client (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_epk_client
AS SELECT t_stg_epk_client.epk_id,
        CASE
            WHEN t_stg_epk_client.gender_cd = 'Женский'::text THEN 'F'::text
            WHEN t_stg_epk_client.gender_cd = 'Мужской'::text THEN 'M'::text
            ELSE NULL::text
        END AS gender_cd,
    t_stg_epk_client.birth_dt,
    s_grnplm_vd_rozn_ss_core.fn_months_between(t_stg_epk_client.birth_dt, 'now'::text::date) / 12 AS age,
    t_stg_epk_client.row_actual_from,
    t_stg_epk_client.row_actual_to,
    t_stg_epk_client.epk_client_status,
    t_stg_epk_client.death_dt
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_epk_client
  WHERE t_stg_epk_client.row_actual_to = '9999-12-31'::date;


-- source: greenplum/scripts/stg/view/v_stg_epk_client_full.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_epk_client_full (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_epk_client_full
AS SELECT t_stg_epk_client.birth_dt,
    t_stg_epk_client.middle_name,
    t_stg_epk_client.epk_client_status,
    t_stg_epk_client.row_actual_from,
    t_stg_epk_client.birth_place,
    t_stg_epk_client.row_actual_to,
    t_stg_epk_client.first_name,
    t_stg_epk_client.last_name,
    t_stg_epk_client.epk_id,
    t_stg_epk_client.gender_cd,
    t_stg_epk_client.death_dt
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_epk_client;


-- source: greenplum/scripts/stg/view/v_stg_epkid_2_finalepkid.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_epkid_2_finalepkid (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_epkid_2_finalepkid
AS SELECT t_stg_epkid_2_finalepkid.row_actual_to,
    t_stg_epkid_2_finalepkid.row_actual_from,
    t_stg_epkid_2_finalepkid.row_upd_dt,
    t_stg_epkid_2_finalepkid.part_1_day,
    t_stg_epkid_2_finalepkid.last_merge_dt,
    t_stg_epkid_2_finalepkid.merge_epk_id,
    t_stg_epkid_2_finalepkid.actual_epk_id
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_epkid_2_finalepkid;


-- source: greenplum/scripts/stg/view/v_stg_evk_dic.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_evk_dic (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_evk_dic
AS SELECT
      evk_type,
      sk_id,
      product_name,
      product_group_name,
      start_dt,
      end_dt,
      product_id
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_evk_dic;


-- source: greenplum/scripts/stg/view/v_stg_evk_hist.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_evk_hist (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_evk_hist
AS SELECT
      evk_type,
      sk_id,
      epk_id,
      start_dt,
      end_dt,
      contact_ts
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_evk_hist;


-- source: greenplum/scripts/stg/view/v_stg_ft_acct_state_daily_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ft_acct_state_daily_union (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ft_acct_state_daily_union
AS SELECT t_stg_ft_acct_state_daily_union.part_1_day AS day_part,
    t_stg_ft_acct_state_daily_union.epk_id,
    t_stg_ft_acct_state_daily_union.agrmnt_id AS agrmnt_w4_id,
    t_stg_ft_acct_state_daily_union.int_paid_amt,
    t_stg_ft_acct_state_daily_union.penalty_repaym,
    t_stg_ft_acct_state_daily_union.ovd_amt,
    t_stg_ft_acct_state_daily_union.ovd_int_amt AS ovd_int_amt_bal
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ft_acct_state_daily_union;


-- source: greenplum/scripts/stg/view/v_stg_ft_client_aggr_mnth.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ft_client_aggr_mnth (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ft_client_aggr_mnth
AS SELECT t_stg_ft_client_aggr_mnth.cla_full_active_nflag,
    t_stg_ft_client_aggr_mnth.crd_cc_m2m_other_bank_amt,
    t_stg_ft_client_aggr_mnth.crd_cc_p2p_otf_sbp_amt,
    t_stg_ft_client_aggr_mnth.crd_cc_p2p_other_bank_amt,
    t_stg_ft_client_aggr_mnth.crd_cc_pos_clear_amt,
    t_stg_ft_client_aggr_mnth.crd_cc_tot_lim_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_cc_tot_os_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_dc_m2m_other_bank_amt,
    t_stg_ft_client_aggr_mnth.crd_dc_p2p_inf_sbp_amt,
    t_stg_ft_client_aggr_mnth.crd_dc_p2p_otf_sbp_amt,
    t_stg_ft_client_aggr_mnth.crd_dc_p2p_other_bank_amt,
    t_stg_ft_client_aggr_mnth.crd_dc_pos_clear_amt,
    t_stg_ft_client_aggr_mnth.crd_inf_cash_adv_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_inf_cc_total_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_otf_cash_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_otf_cc_total_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_otf_fee_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_otf_loan_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_otf_othr_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_otf_total_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_otf_trnf_org_rub_amt,
    t_stg_ft_client_aggr_mnth.crd_otf_trnf_pers_rub_amt,
    t_stg_ft_client_aggr_mnth.dep_inf_legal_entity_amt,
    t_stg_ft_client_aggr_mnth.dep_inf_payroll_rub_amt,
    t_stg_ft_client_aggr_mnth.dep_inf_social_rub_amt,
    t_stg_ft_client_aggr_mnth.dep_otf_acct_clsr_rub_amt,
    t_stg_ft_client_aggr_mnth.dep_payroll_client_nflag,
    t_stg_ft_client_aggr_mnth.epk_id,
    t_stg_ft_client_aggr_mnth.inv_bo_agrmnt_bal_tot_rub_amt,
    t_stg_ft_client_aggr_mnth.inv_mf_agrmnt_bal_rub_amt,
    t_stg_ft_client_aggr_mnth.inv_tm_agrmnt_bal_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_act_mg_os_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_act_pl_os_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_curr_pmt_ann_mg_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_curr_pmt_ann_pl_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_curr_pmt_diff_mg_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_curr_pmt_diff_pl_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_mg_debt_due_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_mg_debt_os_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_mg_debt_ovrd_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_mg_issued_ever_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_mg_issued_open_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_pl_debt_due_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_pl_debt_os_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_pl_debt_ovrd_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_pl_issued_clsd_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_pl_issued_ever_rub_amt,
    t_stg_ft_client_aggr_mnth.lne_pl_issued_open_rub_amt,
    t_stg_ft_client_aggr_mnth.report_dt,
    t_stg_ft_client_aggr_mnth.sd_age_yrs_comp_nv,
    t_stg_ft_client_aggr_mnth.sd_dead_nflag,
    t_stg_ft_client_aggr_mnth.sd_gender_cd,
    t_stg_ft_client_aggr_mnth.seg_client_fl_segment_cd,
    t_stg_ft_client_aggr_mnth.seg_client_mp_segment_cd,
    t_stg_ft_client_aggr_mnth.srv_cc_m2m_otf_on_amt,
    t_stg_ft_client_aggr_mnth.srv_cc_p2p_inf_on_amt,
    t_stg_ft_client_aggr_mnth.srv_cc_p2p_otf_on_amt,
    t_stg_ft_client_aggr_mnth.srv_dc_m2m_otf_on_amt,
    t_stg_ft_client_aggr_mnth.srv_dc_p2p_inf_on_amt,
    t_stg_ft_client_aggr_mnth.srv_dc_p2p_otf_on_amt,
    t_stg_ft_client_aggr_mnth.sd_sbrf_employee_nflag,
    t_stg_ft_client_aggr_mnth.prl_employee_dzo_nflag,
    t_stg_ft_client_aggr_mnth.dep_tot_bal_rub_amt,
    t_stg_ft_client_aggr_mnth.inv_tot_bal_rub_amt,
    t_stg_ft_client_aggr_mnth.bal_invest_insur_life_amt,
    t_stg_ft_client_aggr_mnth.bal_nakop_insur_life_amt,
    t_stg_ft_client_aggr_mnth.prd_lst_prod_tb_cd,
    t_stg_ft_client_aggr_mnth.prd_lst_prod_osb_cd,
    t_stg_ft_client_aggr_mnth.prd_lst_prod_division_dk,
    t_stg_ft_client_aggr_mnth.crd_lst_agrmnt_tb_cd,
    t_stg_ft_client_aggr_mnth.crd_lst_agrmnt_osb_cd,
    t_stg_ft_client_aggr_mnth.crd_lst_agrmnt_vsp_cd,
    t_stg_ft_client_aggr_mnth.cla_all_active_1m_nflag,
    t_stg_ft_client_aggr_mnth.cla_all_active_last_dt,
    t_stg_ft_client_aggr_mnth.tp_active_kind_cd,
    t_stg_ft_client_aggr_mnth.seg_client_cx_segment_cd,
    t_stg_ft_client_aggr_mnth.seg_service_channel_cd,
    t_stg_ft_client_aggr_mnth.seg_client_ft_segment_cd
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ft_client_aggr_mnth;


-- source: greenplum/scripts/stg/view/v_stg_ft_client_benefit_monthly.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ft_client_benefit_monthly (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ft_client_benefit_monthly
AS SELECT t_stg_ft_client_benefit_monthly.report_dt,
    t_stg_ft_client_benefit_monthly.death_flag,
    t_stg_ft_client_benefit_monthly.product_id,
    t_stg_ft_client_benefit_monthly.row_upd_dttm,
    t_stg_ft_client_benefit_monthly.category,
    t_stg_ft_client_benefit_monthly.month_benefit_amt,
    t_stg_ft_client_benefit_monthly.client_verified_flag,
    t_stg_ft_client_benefit_monthly.epk_id,
    t_stg_ft_client_benefit_monthly.currency,
    t_stg_ft_client_benefit_monthly.product_name,
    t_stg_ft_client_benefit_monthly.gender_cd,
    t_stg_ft_client_benefit_monthly.birth_dt,
    t_stg_ft_client_benefit_monthly.calc_dttm,
    t_stg_ft_client_benefit_monthly.ctl_loading,
    t_stg_ft_client_benefit_monthly.sbrf_employee_nflag,
    t_stg_ft_client_benefit_monthly.product_type,
    t_stg_ft_client_benefit_monthly.seg_prime_cd,
    t_stg_ft_client_benefit_monthly.dzo_employee_nflag
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ft_client_benefit_monthly;


-- source: greenplum/scripts/stg/view/v_stg_ft_dep_agrmnt_txn_det_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ft_dep_agrmnt_txn_det_union (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ft_dep_agrmnt_txn_det_union
AS SELECT t_stg_ft_dep_agrmnt_txn_det_union.acct_cod_id,
    t_stg_ft_dep_agrmnt_txn_det_union.acct_corr_gl_nbr,
    t_stg_ft_dep_agrmnt_txn_det_union.acct_main_gl_nbr,
    t_stg_ft_dep_agrmnt_txn_det_union.ctl_action,
    t_stg_ft_dep_agrmnt_txn_det_union.ctl_loading,
    t_stg_ft_dep_agrmnt_txn_det_union.ctl_validfrom,
    t_stg_ft_dep_agrmnt_txn_det_union.day_part,
    t_stg_ft_dep_agrmnt_txn_det_union.dep_agrmnt_dk,
    t_stg_ft_dep_agrmnt_txn_det_union.division_dk,
    t_stg_ft_dep_agrmnt_txn_det_union.epk_id,
    t_stg_ft_dep_agrmnt_txn_det_union.opcode,
    t_stg_ft_dep_agrmnt_txn_det_union.orderno,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_doc_id,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_doc_purpose_txt,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_doc_total_amt,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_payer_bank_cd,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_payer_coa_num,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_payer_inn,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_payer_name,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_receiver_bank_cd,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_receiver_coa_num,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_receiver_name,
    t_stg_ft_dep_agrmnt_txn_det_union.pmnt_receiver_tax_cd,
    t_stg_ft_dep_agrmnt_txn_det_union.tb_cd,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_ccy,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_ccy_amt,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_chnl_type_name,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_chnl_type_rk,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_cod_id,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_cod_type_name,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_cod_type_rk,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_dic_type_id,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_dt,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_oper_acct_type_cd,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_pension_type_id,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_pmt_reg_type_name,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_pmt_reg_type_rk,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_rub_amt,
    t_stg_ft_dep_agrmnt_txn_det_union.txn_state_cd,
    t_stg_ft_dep_agrmnt_txn_det_union.id_service
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ft_dep_agrmnt_txn_det_union;


-- source: greenplum/scripts/stg/view/v_stg_ft_sberprime.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ft_sberprime (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ft_sberprime
AS SELECT t_stg_ft_sberprime.epk_id,
    t_stg_ft_sberprime.id,
    t_stg_ft_sberprime.name,
    t_stg_ft_sberprime.packetid,
    t_stg_ft_sberprime.packetname,
    t_stg_ft_sberprime.packetcategory,
    t_stg_ft_sberprime.customerid,
    t_stg_ft_sberprime.state,
    t_stg_ft_sberprime.integralstate,
    t_stg_ft_sberprime.packetofferprice,
    t_stg_ft_sberprime.expireddate,
    t_stg_ft_sberprime.recurrent,
    t_stg_ft_sberprime.trialenddate,
    t_stg_ft_sberprime.startdate,
    t_stg_ft_sberprime.startsystemid,
    t_stg_ft_sberprime.startsubsystemid,
    t_stg_ft_sberprime.activatedate,
    t_stg_ft_sberprime.closedate,
    t_stg_ft_sberprime.closesystemid,
    t_stg_ft_sberprime.closesubsystemid,
    t_stg_ft_sberprime.locationlongitude,
    t_stg_ft_sberprime.locationlatitude,
    t_stg_ft_sberprime.grace_expired,
    t_stg_ft_sberprime.frozen_begin,
    t_stg_ft_sberprime.frozen_expired,
    t_stg_ft_sberprime.subscriptionstatechanged,
    t_stg_ft_sberprime.paymentattempt,
    t_stg_ft_sberprime.unitary,
    t_stg_ft_sberprime.lastpaymentid,
    t_stg_ft_sberprime.lastsuccesspaymentid,
    t_stg_ft_sberprime.promocodereserveid,
    t_stg_ft_sberprime.bundleparentsubscriptionid,
    t_stg_ft_sberprime.src_ctl_loading,
    t_stg_ft_sberprime.row_upd_dttm,
    t_stg_ft_sberprime.ctl_loading
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ft_sberprime;


-- source: greenplum/scripts/stg/view/v_stg_ft_txn_det_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ft_txn_det_union (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ft_txn_det_union
AS SELECT t_stg_ft_txn_det_union.epk_id,
    t_stg_ft_txn_det_union.local_amt,
    t_stg_ft_txn_det_union.mcc_code,
    t_stg_ft_txn_det_union.merchant_id,
    t_stg_ft_txn_det_union.merchant_inn_num,
    t_stg_ft_txn_det_union.trx_direction,
    t_stg_ft_txn_det_union.evt_posted_dttm,
    t_stg_ft_txn_det_union.day_part,
    t_stg_ft_txn_det_union.source_system,
    t_stg_ft_txn_det_union.external_id,
    t_stg_ft_txn_det_union.evt_id,
    t_stg_ft_txn_det_union.merchant_name
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ft_txn_det_union;


-- source: greenplum/scripts/stg/view/v_stg_individual_deathdate.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_individual_deathdate (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_individual_deathdate
AS SELECT t_stg_individual_deathdate.deathflag,
    t_stg_individual_deathdate.enddate,
    t_stg_individual_deathdate.id,
    t_stg_individual_deathdate.serviceattributes,
    t_stg_individual_deathdate.startdate,
    t_stg_individual_deathdate.updatedatetime,
    t_stg_individual_deathdate.value,
    t_stg_individual_deathdate.version,
    t_stg_individual_deathdate.versionstartdate,
    t_stg_individual_deathdate.key,
    t_stg_individual_deathdate.ctl_action,
    t_stg_individual_deathdate.ctl_validfrom,
    t_stg_individual_deathdate.ctl_loading
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_individual_deathdate;


-- source: greenplum/scripts/stg/view/v_stg_individual_frontmarker.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_individual_frontmarker (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_individual_frontmarker
AS SELECT t_stg_individual_frontmarker.enddate,
    t_stg_individual_frontmarker.frontmarker,
    t_stg_individual_frontmarker.frontmarker_short_foreign_key,
    t_stg_individual_frontmarker.id,
    t_stg_individual_frontmarker.reliable,
    t_stg_individual_frontmarker.sourcesystem,
    t_stg_individual_frontmarker.sourcesystem_short_foreign_key,
    t_stg_individual_frontmarker.startdate,
    t_stg_individual_frontmarker.updatedatetime,
    t_stg_individual_frontmarker.version,
    t_stg_individual_frontmarker.versionstartdate,
    t_stg_individual_frontmarker.key,
    t_stg_individual_frontmarker.ctl_action,
    t_stg_individual_frontmarker.ctl_validfrom,
    t_stg_individual_frontmarker.ctl_loading
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_individual_frontmarker;


-- source: greenplum/scripts/stg/view/v_stg_individual_individual.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_individual_individual (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_individual_individual
AS SELECT t_stg_individual_individual.deathdate,
    t_stg_individual_individual.enddate,
    t_stg_individual_individual.id,
    t_stg_individual_individual.preferences,
    t_stg_individual_individual.startdate,
    t_stg_individual_individual.updatedatetime,
    t_stg_individual_individual.version,
    t_stg_individual_individual.key,
    t_stg_individual_individual.ctl_action,
    t_stg_individual_individual.ctl_validfrom,
    t_stg_individual_individual.ctl_loading
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_individual_individual;


-- source: greenplum/scripts/stg/view/v_stg_individual_preferences.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_individual_preferences (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_individual_preferences
AS SELECT t_stg_individual_preferences.customeravailabilitytime,
    t_stg_individual_preferences.customeravailabilitytime_short_foreign_key,
    t_stg_individual_preferences.customertimezone,
    t_stg_individual_preferences.customertimezone_short_foreign_key,
    t_stg_individual_preferences.enddate,
    t_stg_individual_preferences.frontmarkers,
    t_stg_individual_preferences.id,
    t_stg_individual_preferences.startdate,
    t_stg_individual_preferences.updatedatetime,
    t_stg_individual_preferences.version,
    t_stg_individual_preferences.versionstartdate,
    t_stg_individual_preferences.key,
    t_stg_individual_preferences.ctl_action,
    t_stg_individual_preferences.ctl_validfrom,
    t_stg_individual_preferences.ctl_loading
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_individual_preferences;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_issuelink_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_issuelink_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_issuelink_alpha as
select
       id,
       linktype,
       source,
       destination,
       sequence,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_issuelink_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_issuelink_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_issuelink_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_issuelink_sigma as
select
       id,
       linktype,
       source,
       destination,
       sequence,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_issuelink_sigma;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_issuestatus_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_issuestatus_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_issuestatus_alpha as
select
       id,
       sequence,
       pname,
       description,
       iconurl,
       statuscategory,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_issuestatus_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_issuestatus_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_issuestatus_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_issuestatus_sigma as
select
    id,
    sequence,
    pname,
    description,
    iconurl,
    statuscategory,
    ctl_action,
    ctl_loading,
    ctl_validfrom,
    ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_issuestatus_sigma;


-- source: greenplum/scripts/stg/view/v_stg_jiraissue.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_jiraissue (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_jiraissue
AS SELECT t_stg_jiraissue.id,
    t_stg_jiraissue.pkey,
    t_stg_jiraissue.issuenum,
    t_stg_jiraissue.project,
    t_stg_jiraissue.reporter,
    t_stg_jiraissue.assignee,
    t_stg_jiraissue.creator,
    t_stg_jiraissue.issuetype,
    t_stg_jiraissue.summary,
    t_stg_jiraissue.description,
    t_stg_jiraissue.environment,
    t_stg_jiraissue.priority,
    t_stg_jiraissue.resolution,
    t_stg_jiraissue.issuestatus,
    t_stg_jiraissue.created,
    t_stg_jiraissue.updated,
    t_stg_jiraissue.duedate,
    t_stg_jiraissue.resolutiondate,
    t_stg_jiraissue.votes,
    t_stg_jiraissue.watches,
    t_stg_jiraissue.timeoriginalestimate,
    t_stg_jiraissue.timeestimate,
    t_stg_jiraissue.timespent,
    t_stg_jiraissue.workflow_id,
    t_stg_jiraissue.security,
    t_stg_jiraissue.fixfor,
    t_stg_jiraissue.component,
    t_stg_jiraissue.ctl_action,
    t_stg_jiraissue.ctl_loading,
    t_stg_jiraissue.ctl_validfrom,
    t_stg_jiraissue.ctl_filename
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_jiraissue;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_jiraissue_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_jiraissue_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_jiraissue_alpha as
select
       id,
       pkey,
       issuenum,
       project,
       reporter,
       assignee,
       creator,
       issuetype,
       summary,
       description,
       environment,
       priority,
       resolution,
       issuestatus,
       created,
       updated,
       duedate,
       resolutiondate,
       votes,
       watches,
       timeoriginalestimate,
       timeestimate,
       timespent,
       workflow_id,
       security,
       fixfor,
       component,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_jiraissue_alpha;


-- source: greenplum/scripts/stg/view/v_stg_kfi.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_kfi (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_kfi
AS WITH params AS (
         SELECT
                CASE
                    WHEN ref_ctl_source_params.start_dt::text ~~ 'current_date%'::text THEN
                    CASE
                        WHEN "substring"(ref_ctl_source_params.start_dt::text, 'current_date *(- *[0-9]+ .*?)$'::text) IS NOT NULL THEN 'now'::text::date - btrim(regexp_replace("substring"(ref_ctl_source_params.start_dt::text, 'current_date *(- *[0-9]+ .*?)$'::text), '^- *'::text, ''::text), ' '::text)::interval
                        WHEN "substring"(ref_ctl_source_params.start_dt::text, 'current_date *(+ *[0-9]+ .*?)$'::text) IS NOT NULL THEN 'now'::text::date + btrim(regexp_replace("substring"(ref_ctl_source_params.start_dt::text, 'current_date *(+ *[0-9]+ .*?)$'::text), '^[+ ]*'::text, ''::text), ' '::text)::interval
                        ELSE 'now'::text::date::timestamp without time zone
                    END
                    ELSE ref_ctl_source_params.start_dt::date::timestamp without time zone
                END AS start_repdt,
                CASE
                    WHEN ref_ctl_source_params.end_dt::text ~~ 'current_date%'::text THEN
                    CASE
                        WHEN "substring"(ref_ctl_source_params.end_dt::text, 'current_date *(- *[0-9]+ .*?)$'::text) IS NOT NULL THEN 'now'::text::date - btrim(regexp_replace("substring"(ref_ctl_source_params.end_dt::text, 'current_date *(- *[0-9]+ .*?)$'::text), '^- *'::text, ''::text), ' '::text)::interval
                        WHEN "substring"(ref_ctl_source_params.end_dt::text, 'current_date *(+ *[0-9]+ .*?)$'::text) IS NOT NULL THEN 'now'::text::date + btrim(regexp_replace("substring"(ref_ctl_source_params.end_dt::text, 'current_date *(+ *[0-9]+ .*?)$'::text), '^[+ ]*'::text, ''::text), ' '::text)::interval
                        ELSE 'now'::text::date::timestamp without time zone
                    END
                    ELSE ref_ctl_source_params.end_dt::date::timestamp without time zone
                END AS end_repdt
           FROM s_grnplm_vd_rozn_ss_stg.ref_ctl_source_params
          WHERE ref_ctl_source_params.scenariocd::text = 'B2CKFI'::text
        ), all_days AS (
         SELECT generate_series(params.start_repdt, params.end_repdt, '1 day'::interval)::date AS report_dt
           FROM params
        ), kfi_data AS (
         SELECT t_stg_kfi.rub_exchng_rate_amt,
            t_stg_kfi.ccy_iso_code,
            t_stg_kfi.ccy_digital_code,
            t_stg_kfi.qty_ccy_cnt,
            t_stg_kfi.start_dt,
            t_stg_kfi.end_dt
           FROM s_grnplm_vd_rozn_ss_stg.t_stg_kfi
          WHERE t_stg_kfi.start_dt >= ((( SELECT params.start_repdt
                   FROM params)) - '1 mon'::interval)
        ), rates AS (
         SELECT d.report_dt,
            k.ccy_digital_code AS crncy_cd,
            k.ccy_iso_code AS iso_alpha_crncy_cd,
            k.rub_exchng_rate_amt / NULLIF(k.qty_ccy_cnt, 0)::numeric AS rate,
            row_number() OVER (PARTITION BY d.report_dt, k.ccy_iso_code ORDER BY k.start_dt DESC) AS rn
           FROM all_days d
             JOIN kfi_data k ON d.report_dt >= k.start_dt AND d.report_dt <= k.end_dt
        ), final_rates AS (
         SELECT rates.report_dt,
            rates.crncy_cd,
            rates.iso_alpha_crncy_cd,
            rates.rate
           FROM rates
          WHERE rates.rn = 1
        UNION ALL
         SELECT d.report_dt,
            '810'::text AS crncy_cd,
            'RUB'::text AS iso_alpha_crncy_cd,
            1.0 AS rate
           FROM all_days d
        )
 SELECT final_rates.report_dt,
    final_rates.crncy_cd,
    final_rates.iso_alpha_crncy_cd,
    final_rates.rate
   FROM final_rates
  ORDER BY final_rates.report_dt DESC;


-- source: greenplum/scripts/stg/view/v_stg_label.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_label (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_label
AS SELECT t_stg_label.id,
    t_stg_label.fieldid,
    t_stg_label.issue,
    t_stg_label.label,
    t_stg_label.ctl_action,
    t_stg_label.ctl_loading,
    t_stg_label.ctl_validfrom,
    t_stg_label.ctl_filename
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_label;


-- source: greenplum/scripts/stg/view/v_stg_major_mnth_det.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_major_mnth_det (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_major_mnth_det
AS SELECT t_stg_major_mnth_det.report_dt,
    t_stg_major_mnth_det.epk_id,
    t_stg_major_mnth_det.major_trx_sbp
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_major_mnth_det;


-- source: greenplum/scripts/stg/view/v_stg_merchants_way_pprb.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_merchants_way_pprb (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_merchants_way_pprb
AS SELECT DISTINCT merchant_sid as merchant_id,
                   merchant_name AS des_line1_txt,
                   merchant_name as company_name
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_merchant;


-- source: greenplum/scripts/stg/view/v_stg_NODEASSOCIATION.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_nodeassociation (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_nodeassociation as
select
       SINK_NODE_ID,
       SOURCE_NODE_ID,
       SOURCE_NODE_ENTITY,
       ASSOCIATION_TYPE,
       SEQUENCE,
       SINK_NODE_ENTITY,
       CTL_VALIDFROM
from s_grnplm_vd_rozn_ss_stg.t_stg_nodeassociation;


-- source: greenplum/scripts/stg/view/v_stg_operation_sbol_x_sbol_form.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_operation_sbol_x_sbol_form (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_operation_sbol_x_sbol_form
AS SELECT so.payer_epk_id,
    so.operation_create_dttm,
    so.operation_status_code,
    so.operation_type_code,
    so.correspondent_type_code,
    so.part_1_day,
    so.operation_rub_amt,
    so.part_instance_code,
    so.operation_update_dttm,
    so.external_sid,
    so.external_system_code,
    so.part_1_year,
    st.form_name,
    st.form_description
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_operation_sbol so
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_sbol_form st ON so.operation_type_code = st.form_name;


-- source: greenplum/scripts/stg/view/v_stg_parent_features_autopay_payments.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_parent_features_autopay_payments (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_parent_features_autopay_payments as
select
       fixedid as ap_template_id,
       payment_dt,
       epk_id,
       payment_amt
from s_grnplm_vd_rozn_ss_stg.t_stg_parent_features_autopay_payments pfap
        left join s_grnplm_vd_rozn_ss_core_dm.ft_custepk_epkid_2_finalepkid f_ce2f
                on pfap.epk_id=f_ce2f.merge_epk_id;


-- source: greenplum/scripts/stg/view/v_stg_parent_features_autopay_templates.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_parent_features_autopay_templates (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_parent_features_autopay_templates as
select
       fixedid as ap_template_id,
       template_end_dt,
       service
from s_grnplm_vd_rozn_ss_stg.t_stg_parent_features_autopay_templates;


-- source: greenplum/scripts/stg/view/v_stg_private_option.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_private_option (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_private_option
AS SELECT t_stg_private_option.ter_bank,
    t_stg_private_option.id,
    t_stg_private_option.option_code,
    t_stg_private_option.status,
    t_stg_private_option.status_reason,
    t_stg_private_option.activation_date,
    t_stg_private_option.block_date,
    t_stg_private_option.cancellation_date,
    t_stg_private_option.client_registration_flag,
    t_stg_private_option.create_date,
    t_stg_private_option.last_update_date,
    t_stg_private_option.next_prolongation_date,
    t_stg_private_option.owner_id,
    t_stg_private_option.payer_id,
    t_stg_private_option.plan_end_date,
    t_stg_private_option.previous_owner_id,
    t_stg_private_option.prolongation_day,
    t_stg_private_option.reopen_count,
    t_stg_private_option.service_package_count,
    t_stg_private_option.version,
    t_stg_private_option.source_name
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_private_option;


-- source: greenplum/scripts/stg/view/v_stg_private_service_package.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_private_service_package (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_private_service_package
AS SELECT t_stg_private_service_package.actual_privilege_category_code,
    t_stg_private_service_package.code,
    t_stg_private_service_package.fixed_privilege_category_code,
    t_stg_private_service_package.status,
    t_stg_private_service_package.status_reason,
    t_stg_private_service_package.application_datetime,
    t_stg_private_service_package.block_gdate,
    t_stg_private_service_package.campaign_period_end_date,
    t_stg_private_service_package.end_date,
    t_stg_private_service_package.fact_end_date,
    t_stg_private_service_package.grace_period_end_date,
    t_stg_private_service_package.last_prolong_date,
    t_stg_private_service_package.time_zone,
    t_stg_private_service_package.change_channel,
    t_stg_private_service_package.osb,
    t_stg_private_service_package.ter_bank,
    t_stg_private_service_package.main_linked_product_id,
    t_stg_private_service_package.tariff_plan_id,
    t_stg_private_service_package.actual_privilege_level_code,
    t_stg_private_service_package.campaign_type,
    t_stg_private_service_package.fixed_privilege_level_code,
    t_stg_private_service_package.application_id,
    t_stg_private_service_package.description,
    t_stg_private_service_package.name,
    t_stg_private_service_package.privilege_status_reason,
    t_stg_private_service_package.current_payment_date,
    t_stg_private_service_package.is_for_pay,
    t_stg_private_service_package.mismatch_period_count,
    t_stg_private_service_package.previous_owner_id,
    t_stg_private_service_package.price,
    t_stg_private_service_package.sys_lastchangedate,
    t_stg_private_service_package.ctl_validfrom,
    t_stg_private_service_package.ctl_csn,
    t_stg_private_service_package.ctl_loading,
    t_stg_private_service_package.vsp,
    t_stg_private_service_package.rolling_subscription_status,
    t_stg_private_service_package.id,
    t_stg_private_service_package.next_pay_date,
    t_stg_private_service_package.owner_id,
    t_stg_private_service_package.pay_day,
    t_stg_private_service_package.payer_id,
    t_stg_private_service_package.privilege_refresh_date,
    t_stg_private_service_package.settlement_date,
    t_stg_private_service_package.start_date,
    t_stg_private_service_package.update_date,
    t_stg_private_service_package.version,
    t_stg_private_service_package.source_name
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_private_service_package;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_project_alpha.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_project_alpha (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_project_alpha as
select
       description,
       id,
       pname,
       url,
       lead,
       pkey,
       pcounter,
       assigneetype,
       avatar,
       originalkey,
       projecttype,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_project_alpha;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_project_sigma.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_project_sigma (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_project_sigma as
select
       description,
       id,
       pname,
       url,
       lead,
       pkey,
       pcounter,
       assigneetype,
       avatar,
       originalkey,
       projecttype,
       ctl_action,
       ctl_loading,
       ctl_validfrom,
       ctl_filename
from s_grnplm_vd_rozn_ss_stg.t_stg_project_sigma;


-- source: greenplum/scripts/stg/view/v_stg_PROJECTVERSION.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_projectversion (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_projectversion as
select
       RELEASED,
       ID,
       PROJECT,
       VNAME,
       SEQUENCE,
       ARCHIVED,
       CTL_VALIDFROM,
       STARTDATE,
       RELEASEDATE,
       URL,
       DESCRIPTION
from s_grnplm_vd_rozn_ss_stg.t_stg_projectversion;


-- source: greenplum/scripts/stg/view/v_stg_ref_ecosys_ordinance_extbase.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ref_ecosys_ordinance_extbase (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ref_ecosys_ordinance_extbase
AS SELECT
    eps_flag ,
    insert_ts ,
    partner_id ,
    partner_name ,
    partner_type ,
    partner_type_id ,
    report_flag ,
    report_txn_dt ,
    sber_eco_d1_doc ,
    sber_eco_d2_doc ,
    sber_eco_flag ,
    sql_text_1 ,
    sql_text_1_eps ,
    sql_text_2 ,
    sql_text_2_eps ,
    subscribe_flag ,
    user_name
from s_grnplm_vd_rozn_ss_stg.t_stg_ref_ecosys_ordinance_extbase;


-- source: greenplum/scripts/stg/view/v_stg_ref_subscr_sberprime_dic.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ref_subscr_sberprime_dic (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ref_subscr_sberprime_dic
AS SELECT
    flag_is_promo ,
    flg_migration ,
    packetgroup ,
    packetgroup_navigator ,
    packetgroup_qlik ,
    packetid ,
    packetname ,
    packetname_fabric ,
    packetname_russian ,
    packetterm ,
    packettrialterm ,
    packettype ,
    update_date
from s_grnplm_vd_rozn_ss_stg.t_stg_ref_subscr_sberprime_dic;


-- source: greenplum/scripts/stg/view/v_stg_registrationbindevent.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_registrationbindevent (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_registrationbindevent
AS SELECT t_stg_registrationbindevent.createdate,
    t_stg_registrationbindevent.id,
    t_stg_registrationbindevent.messageid,
    t_stg_registrationbindevent.process,
    t_stg_registrationbindevent.process_short_foreign_key,
    t_stg_registrationbindevent.sourceid,
    t_stg_registrationbindevent.transactionid,
    t_stg_registrationbindevent.ucpid,
    t_stg_registrationbindevent.version,
    t_stg_registrationbindevent.key,
    t_stg_registrationbindevent.ctl_validfrom,
    t_stg_registrationbindevent.ctl_action,
    t_stg_registrationbindevent.ctl_loading,
    t_stg_registrationbindevent.ctl_csn
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_registrationbindevent;


-- source: greenplum/scripts/stg/view/v_stg_registrationprocess.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_registrationprocess (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_registrationprocess
AS SELECT t_stg_registrationprocess.createdate,
    t_stg_registrationprocess.enddate,
    t_stg_registrationprocess.errorcode,
    t_stg_registrationprocess.errormessage,
    t_stg_registrationprocess.grantedpermissions,
    t_stg_registrationprocess.id,
    t_stg_registrationprocess.processinstanceid,
    t_stg_registrationprocess.registerdate,
    t_stg_registrationprocess.registrationtype,
    t_stg_registrationprocess.status,
    t_stg_registrationprocess.taxservicerejectionreasoncode,
    t_stg_registrationprocess.transactionid,
    t_stg_registrationprocess.ucpid,
    t_stg_registrationprocess.updatedate,
    t_stg_registrationprocess.version,
    t_stg_registrationprocess.key,
    t_stg_registrationprocess.ctl_validfrom,
    t_stg_registrationprocess.ctl_action,
    t_stg_registrationprocess.ctl_loading,
    t_stg_registrationprocess.ctl_csn
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_registrationprocess;


-- source: greenplum/scripts/stg/view/v_stg_registrationregisterevent.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_registrationregisterevent (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_registrationregisterevent
AS SELECT t_stg_registrationregisterevent.activitycodes,
    t_stg_registrationregisterevent.createdate,
    t_stg_registrationregisterevent.id,
    t_stg_registrationregisterevent.messageid,
    t_stg_registrationregisterevent.phone,
    t_stg_registrationregisterevent.process,
    t_stg_registrationregisterevent.process_short_foreign_key,
    t_stg_registrationregisterevent.regioncode,
    t_stg_registrationregisterevent.sourceid,
    t_stg_registrationregisterevent.transactionid,
    t_stg_registrationregisterevent.ucpid,
    t_stg_registrationregisterevent.version,
    t_stg_registrationregisterevent.key,
    t_stg_registrationregisterevent.ctl_validfrom,
    t_stg_registrationregisterevent.ctl_action,
    t_stg_registrationregisterevent.ctl_loading,
    t_stg_registrationregisterevent.ctl_csn
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_registrationregisterevent;


-- source: greenplum/scripts/stg/view/v_stg_registrationregisterv0event.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_registrationregisterv0event (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_registrationregisterv0event
AS SELECT t_stg_registrationregisterv0event.activitycodes,
    t_stg_registrationregisterv0event.cardnumbers,
    t_stg_registrationregisterv0event.createdate,
    t_stg_registrationregisterv0event.id,
    t_stg_registrationregisterv0event.messageid,
    t_stg_registrationregisterv0event.phone,
    t_stg_registrationregisterv0event.process,
    t_stg_registrationregisterv0event.process_short_foreign_key,
    t_stg_registrationregisterv0event.regioncode,
    t_stg_registrationregisterv0event.sourceid,
    t_stg_registrationregisterv0event.taxid,
    t_stg_registrationregisterv0event.transactionid,
    t_stg_registrationregisterv0event.ucpid,
    t_stg_registrationregisterv0event.version,
    t_stg_registrationregisterv0event.key,
    t_stg_registrationregisterv0event.ctl_validfrom,
    t_stg_registrationregisterv0event.ctl_action,
    t_stg_registrationregisterv0event.ctl_loading,
    t_stg_registrationregisterv0event.ctl_csn
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_registrationregisterv0event;


-- source: greenplum/scripts/stg/view/v_stg_scd_card_agrmnt_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_scd_card_agrmnt_union (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_scd_card_agrmnt_union
AS SELECT t_stg_scd_card_agrmnt_union.epk_id,
    t_stg_scd_card_agrmnt_union.agrmnt_acc_nmb,
    t_stg_scd_card_agrmnt_union.row_actual_to_dt,
    t_stg_scd_card_agrmnt_union.agrmnt_odhp_id,
    t_stg_scd_card_agrmnt_union.agrmnt_status_reason_name,
    t_stg_scd_card_agrmnt_union.agrmnt_tb_nmb
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_scd_card_agrmnt_union;


-- source: greenplum/scripts/stg/view/v_stg_scd_card_union.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_scd_card_union (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_scd_card_union
AS SELECT t_stg_scd_card_union.agrmnt_odhp_id,
    t_stg_scd_card_union.card_status_reason_name,
    t_stg_scd_card_union.card_group_name,
    t_stg_scd_card_union.card_tb_w4_nmb,
    t_stg_scd_card_union.card_id,
    t_stg_scd_card_union.epk_id,
    t_stg_scd_card_union.issue_card_tb,
    t_stg_scd_card_union.row_actual_from_dt,
    t_stg_scd_card_union.row_actual_to_dt,
    t_stg_scd_card_union.card_cat_cd,
    t_stg_scd_card_union.card_division_dk,
    t_stg_scd_card_union.card_issue_dt,
    t_stg_scd_card_union.card_main,
    t_stg_scd_card_union.card_number,
    t_stg_scd_card_union.card_status_dt,
    t_stg_scd_card_union.card_osb_w4_nmb,
    t_stg_scd_card_union.agrmnt_open_dt,
    t_stg_scd_card_union.card_actual_flag,
    t_stg_scd_card_union.plastic_type_name,
    t_stg_scd_card_union.agrmnt_client_w4_id,
    t_stg_scd_card_union.agrmnt_epk_id,
    t_stg_scd_card_union.agrmnt_iso_crncy_cd,
    t_stg_scd_card_union.card_active_flg,
    t_stg_scd_card_union.card_expiration_dt,
    t_stg_scd_card_union.card_idsgn_flg,
    t_stg_scd_card_union.card_info_id,
    t_stg_scd_card_union.card_info_last_flg,
    t_stg_scd_card_union.card_iso_crncy_cd,
    t_stg_scd_card_union.card_status_reason_id,
    t_stg_scd_card_union.nzd,
    t_stg_scd_card_union.card_vsp_w4_nmb,
    t_stg_scd_card_union.tariff_condition_code,
    t_stg_scd_card_union.card_status_pprb_name,
    t_stg_scd_card_union.status_reason_code,
    t_stg_scd_card_union.pprb_status,
    t_stg_scd_card_union.orderer_epk_id
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_scd_card_union;


-- source: greenplum/scripts/stg/view/v_stg_scd_dep_agrmnt_union_actual.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_scd_dep_agrmnt_union_actual (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_scd_dep_agrmnt_union_actual
AS SELECT t_stg_scd_dep_agrmnt_union.acct_ccy,
    t_stg_scd_dep_agrmnt_union.acct_division_dk,
    t_stg_scd_dep_agrmnt_union.acct_nbr,
    t_stg_scd_dep_agrmnt_union.acct_nbr_printable,
    t_stg_scd_dep_agrmnt_union.acct_type_cd,
    t_stg_scd_dep_agrmnt_union.agrmnt_cap_type_norm_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_cap_type_norm_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_ccy_type_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_close_actual_dt,
    t_stg_scd_dep_agrmnt_union.agrmnt_close_plan_dt,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_acct_term_cat_cd,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_max_term_mnth_qty,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_min_term_mnth_qty,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_part_wthdr_flag,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_prod_true_full_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_prod_true_group_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_prod_true_short_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_term_group_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_topup_flag,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_type_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_type_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dwh_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_intrst_type_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_intrst_type_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_open_dt,
    t_stg_scd_dep_agrmnt_union.agrmnt_prlng_last_dt,
    t_stg_scd_dep_agrmnt_union.agrmnt_prlng_qty,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_desc,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_dk,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_kind_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_subkind_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_val_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_term_actual_days_qty,
    t_stg_scd_dep_agrmnt_union.agrmnt_term_nominal_days_qty,
    t_stg_scd_dep_agrmnt_union.bonus,
    t_stg_scd_dep_agrmnt_union.bonus_rate,
    t_stg_scd_dep_agrmnt_union.card_number,
    t_stg_scd_dep_agrmnt_union.ctl_action,
    t_stg_scd_dep_agrmnt_union.ctl_loading,
    t_stg_scd_dep_agrmnt_union.ctl_validfrom,
    t_stg_scd_dep_agrmnt_union.dep_agrmnt_dk,
    t_stg_scd_dep_agrmnt_union.dep_chnl_type_rk,
    t_stg_scd_dep_agrmnt_union.dep_init_bal_ccy_amt,
    t_stg_scd_dep_agrmnt_union.dep_init_bal_rub_amt,
    t_stg_scd_dep_agrmnt_union.dep_product_cat_cd,
    t_stg_scd_dep_agrmnt_union.epk_id,
    t_stg_scd_dep_agrmnt_union.interest_rate,
    t_stg_scd_dep_agrmnt_union.min_acct_balance_rur,
    t_stg_scd_dep_agrmnt_union.osb_cd,
    t_stg_scd_dep_agrmnt_union.row_actual_from_dt,
    t_stg_scd_dep_agrmnt_union.row_actual_to_dt,
    t_stg_scd_dep_agrmnt_union.row_hash,
    t_stg_scd_dep_agrmnt_union.status_dep_agrmnt,
    t_stg_scd_dep_agrmnt_union.tb_cd,
    t_stg_scd_dep_agrmnt_union.vsp_cd
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_scd_dep_agrmnt_union
  WHERE t_stg_scd_dep_agrmnt_union.row_actual_to_dt = '9999-12-31'::date;


-- source: greenplum/scripts/stg/view/v_stg_scd_dep_agrmnt_union_full.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_scd_dep_agrmnt_union_full (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_scd_dep_agrmnt_union_full
AS SELECT t_stg_scd_dep_agrmnt_union.acct_ccy,
    t_stg_scd_dep_agrmnt_union.acct_division_dk,
    t_stg_scd_dep_agrmnt_union.acct_nbr,
    t_stg_scd_dep_agrmnt_union.acct_nbr_printable,
    t_stg_scd_dep_agrmnt_union.acct_type_cd,
    t_stg_scd_dep_agrmnt_union.agrmnt_cap_type_norm_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_cap_type_norm_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_ccy_type_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_close_actual_dt,
    t_stg_scd_dep_agrmnt_union.agrmnt_close_plan_dt,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_acct_term_cat_cd,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_max_term_mnth_qty,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_min_term_mnth_qty,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_part_wthdr_flag,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_prod_true_full_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_prod_true_group_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_prod_true_short_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_term_group_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_topup_flag,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_type_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_dep_type_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_dwh_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_intrst_type_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_intrst_type_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_open_dt,
    t_stg_scd_dep_agrmnt_union.agrmnt_prlng_last_dt,
    t_stg_scd_dep_agrmnt_union.agrmnt_prlng_qty,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_desc,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_dk,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_kind_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_name,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_subkind_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_product_val_id,
    t_stg_scd_dep_agrmnt_union.agrmnt_term_actual_days_qty,
    t_stg_scd_dep_agrmnt_union.agrmnt_term_nominal_days_qty,
    t_stg_scd_dep_agrmnt_union.bonus,
    t_stg_scd_dep_agrmnt_union.bonus_rate,
    t_stg_scd_dep_agrmnt_union.card_number,
    t_stg_scd_dep_agrmnt_union.ctl_action,
    t_stg_scd_dep_agrmnt_union.ctl_loading,
    t_stg_scd_dep_agrmnt_union.ctl_validfrom,
    t_stg_scd_dep_agrmnt_union.dep_agrmnt_dk,
    t_stg_scd_dep_agrmnt_union.dep_chnl_type_rk,
    t_stg_scd_dep_agrmnt_union.dep_init_bal_ccy_amt,
    t_stg_scd_dep_agrmnt_union.dep_init_bal_rub_amt,
    t_stg_scd_dep_agrmnt_union.dep_product_cat_cd,
    t_stg_scd_dep_agrmnt_union.epk_id,
    t_stg_scd_dep_agrmnt_union.interest_rate,
    t_stg_scd_dep_agrmnt_union.min_acct_balance_rur,
    t_stg_scd_dep_agrmnt_union.osb_cd,
    t_stg_scd_dep_agrmnt_union.row_actual_from_dt,
    t_stg_scd_dep_agrmnt_union.row_actual_to_dt,
    t_stg_scd_dep_agrmnt_union.row_hash,
    t_stg_scd_dep_agrmnt_union.status_dep_agrmnt,
    t_stg_scd_dep_agrmnt_union.tb_cd,
    t_stg_scd_dep_agrmnt_union.vsp_cd
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_scd_dep_agrmnt_union;


-- source: greenplum/scripts/stg/view/v_stg_servicedisableprocess.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_servicedisableprocess (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_servicedisableprocess
AS SELECT t_stg_servicedisableprocess.createdate,
    t_stg_servicedisableprocess.disabledate,
    t_stg_servicedisableprocess.disableend,
    t_stg_servicedisableprocess.disableerrorcode,
    t_stg_servicedisableprocess.disableerrormessage,
    t_stg_servicedisableprocess.disablestart,
    t_stg_servicedisableprocess.disablestatus,
    t_stg_servicedisableprocess.disablesuccessmessage,
    t_stg_servicedisableprocess.enddate,
    t_stg_servicedisableprocess.errorcode,
    t_stg_servicedisableprocess.errormessage,
    t_stg_servicedisableprocess.id,
    t_stg_servicedisableprocess.isresident,
    t_stg_servicedisableprocess.processinstanceid,
    t_stg_servicedisableprocess.status,
    t_stg_servicedisableprocess.transactionid,
    t_stg_servicedisableprocess.ucpid,
    t_stg_servicedisableprocess.unbindend,
    t_stg_servicedisableprocess.unbinderrorcode,
    t_stg_servicedisableprocess.unbinderrormessage,
    t_stg_servicedisableprocess.unbindstart,
    t_stg_servicedisableprocess.unbindstatus,
    t_stg_servicedisableprocess.unbindsuccessmessage,
    t_stg_servicedisableprocess.unregisterdate,
    t_stg_servicedisableprocess.unregisterend,
    t_stg_servicedisableprocess.unregistererrorcode,
    t_stg_servicedisableprocess.unregistererrormessage,
    t_stg_servicedisableprocess.unregisterrejectionreason,
    t_stg_servicedisableprocess.unregisterstart,
    t_stg_servicedisableprocess.unregisterstatus,
    t_stg_servicedisableprocess.unregistersuccessmessage,
    t_stg_servicedisableprocess.unregistrationrequired,
    t_stg_servicedisableprocess.updatedate,
    t_stg_servicedisableprocess.version,
    t_stg_servicedisableprocess.key,
    t_stg_servicedisableprocess.ctl_validfrom,
    t_stg_servicedisableprocess.ctl_action,
    t_stg_servicedisableprocess.ctl_loading,
    t_stg_servicedisableprocess.ctl_csn
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_servicedisableprocess;


-- source: greenplum/scripts/stg/view/v_stg_servicedisablerequest.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_servicedisablerequest (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_servicedisablerequest
AS SELECT t_stg_servicedisablerequest.createdate,
    t_stg_servicedisablerequest.detachcards,
    t_stg_servicedisablerequest.id,
    t_stg_servicedisablerequest.messageid,
    t_stg_servicedisablerequest.process,
    t_stg_servicedisablerequest.process_short_foreign_key,
    t_stg_servicedisablerequest.requesttype,
    t_stg_servicedisablerequest.servicedisablecomment,
    t_stg_servicedisablerequest.servicedisablereasoncodes,
    t_stg_servicedisablerequest.sourceid,
    t_stg_servicedisablerequest.transactionid,
    t_stg_servicedisablerequest.ucpid,
    t_stg_servicedisablerequest.unregistrationreasoncode,
    t_stg_servicedisablerequest.unregistrationrequired,
    t_stg_servicedisablerequest.version,
    t_stg_servicedisablerequest.key,
    t_stg_servicedisablerequest.ctl_validfrom,
    t_stg_servicedisablerequest.ctl_action,
    t_stg_servicedisablerequest.ctl_loading,
    t_stg_servicedisablerequest.ctl_csn
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_servicedisablerequest;


-- source: greenplum/scripts/stg/view/v_stg_t_4_25.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_4_25 (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_4_25
AS SELECT t_stg_t_4_25.account_num_dpc,
    t_stg_t_4_25.amount,
    t_stg_t_4_25.contract_date,
    t_stg_t_4_25.contract_num,
    t_stg_t_4_25.epk_id,
    t_stg_t_4_25.id_mega,
    t_stg_t_4_25.inn_organization,
    t_stg_t_4_25.insert_ts,
    t_stg_t_4_25.name_organization,
    t_stg_t_4_25.osb_num,
    t_stg_t_4_25.payment_system_type,
    t_stg_t_4_25.payment_type_case,
    t_stg_t_4_25.payment_type_code,
    t_stg_t_4_25.payment_type_name,
    t_stg_t_4_25.purpose,
    t_stg_t_4_25.source,
    t_stg_t_4_25.source_name,
    t_stg_t_4_25.targetday,
    t_stg_t_4_25.task_id,
    t_stg_t_4_25.type_reg,
    t_stg_t_4_25.vsp_num_dpc,
    t_stg_t_4_25.joinnumber
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_4_25;


-- source: greenplum/scripts/stg/view/v_stg_t_agr_bal_prod.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_agr_bal_prod (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_agr_bal_prod
AS WITH oper AS (
         SELECT t_stg_t_fct_operation.account_sid::bigint AS account_sid,
            t_stg_t_fct_operation.report_dt,
            t_stg_t_fct_operation.product_type_name,
            0::numeric AS balance_rub_amt,
            sum(t_stg_t_fct_operation.rub_amt) AS rub_amt,
            t_stg_t_fct_operation.product_qty,
            'RUB'::text AS iso_code
           FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_operation
          GROUP BY t_stg_t_fct_operation.account_sid::bigint, t_stg_t_fct_operation.report_dt, t_stg_t_fct_operation.product_type_name, t_stg_t_fct_operation.product_qty, 'RUB'::text
        ), bal AS (
         SELECT t_fct_balance.account_sid::bigint AS account_sid,
            t_fct_balance.report_dt,
            t_fct_balance.product_type_name,
            t_fct_balance.rub_amt AS balance_rub_amt,
            0::numeric AS cash_flow_rub_amt,
            NULL::text AS product_qty,
            t_fct_balance.iso_code
           FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_balance t_fct_balance
        )
 SELECT operbal.product_type_name AS prod_type,
        CASE
            WHEN operbal.product_type_name::text = 'ПИФ'::text THEN operbal.account_sid
            WHEN operbal.product_type_name::text = 'ДУ/ИИС'::text THEN t_dim_account.agreement_sid::bigint
            ELSE NULL::bigint
        END AS host_agr_trade_id,
        CASE
            WHEN operbal.product_type_name::text = 'ПИФ'::text THEN NULL::bigint
            WHEN operbal.product_type_name::text = 'ДУ/ИИС'::text THEN operbal.account_sid
            ELSE NULL::bigint
        END AS host_coa_id,
    s_grnplm_vd_rozn_ss_core.srv_last_day(operbal.report_dt) AS lst_month_report_dt,
    operbal.report_dt,
    operbal.iso_code AS crncy_iso_cd,
    sum(operbal.balance_rub_amt) AS balance_rub_amt,
        CASE
            WHEN operbal.product_type_name::text = 'ДУ/ИИС'::text THEN sum(operbal.cash_flow_rub_amt)
            WHEN operbal.product_type_name::text = 'ПИФ'::text THEN sum(
            CASE
                WHEN operbal.product_qty::numeric(38,16) < 0::numeric THEN - operbal.cash_flow_rub_amt
                ELSE operbal.cash_flow_rub_amt
            END)
            ELSE NULL::numeric
        END AS cash_flow_rub_amt,
    t_dim_pif_rate.rub_amt AS market_flow_rub_amt
   FROM ( SELECT bal.account_sid,
            bal.report_dt,
            bal.product_type_name,
            bal.balance_rub_amt,
            bal.cash_flow_rub_amt,
            NULL::text AS product_qty,
            bal.iso_code
           FROM bal
        UNION ALL
         SELECT oper.account_sid,
            oper.report_dt,
            oper.product_type_name,
            oper.balance_rub_amt,
            oper.rub_amt,
            oper.product_qty,
            oper.iso_code
           FROM oper) operbal
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_account t_dim_account ON t_dim_account.sid::text = operbal.account_sid::text AND t_dim_account.product_type_name = operbal.product_type_name::text
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_link_account_x_product t_link_account_x_product ON operbal.account_sid::text = t_link_account_x_product.account_sid::text AND operbal.product_type_name::text = t_link_account_x_product.product_type_name AND operbal.report_dt >= t_link_account_x_product.start_dt AND operbal.report_dt <= t_link_account_x_product.end_dt
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_pif_rate t_dim_pif_rate ON t_dim_pif_rate.product_sid::text = t_link_account_x_product.product_sid::text AND t_dim_pif_rate.report_dt::date = operbal.report_dt AND operbal.product_type_name::text = 'ПИФ'::text AND t_dim_pif_rate.end_dt::date = '9999-12-31'::date
  GROUP BY
        CASE
            WHEN operbal.product_type_name::text = 'ПИФ'::text THEN operbal.account_sid
            WHEN operbal.product_type_name::text = 'ДУ/ИИС'::text THEN t_dim_account.agreement_sid::bigint
            ELSE NULL::bigint
        END,
        CASE
            WHEN operbal.product_type_name::text = 'ПИФ'::text THEN NULL::bigint
            WHEN operbal.product_type_name::text = 'ДУ/ИИС'::text THEN operbal.account_sid
            ELSE NULL::bigint
        END, operbal.report_dt, operbal.product_type_name, operbal.iso_code, t_dim_pif_rate.rub_amt;


-- source: greenplum/scripts/stg/view/v_stg_t_agr_trade_coa_du_hist.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_agr_trade_coa_du_hist (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_agr_trade_coa_du_hist
AS SELECT t_dim_account.sid::integer AS host_coa_id,
    t_dim_client.epk_id,
    t_link_account_x_product.start_dt AS coa_prod_start_dt,
    t_link_account_x_product.end_dt AS coa_prod_end_dt,
    t_dim_account.agreement_sid,
    t_dim_account.agreement_num,
    t_dim_account.num,
    t_dim_client.sid AS cl_sid,
    t_link_account_x_product.product_sid,
    t_dim_product.full_alt_name
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_account t_dim_account
     JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_client t_dim_client ON t_dim_account.client_sid = t_dim_client.sid
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_link_account_x_product t_link_account_x_product ON t_dim_account.sid = t_link_account_x_product.account_sid AND t_dim_account.product_type_name = t_link_account_x_product.product_type_name
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_product t_dim_product ON t_dim_product.sid = t_link_account_x_product.product_sid
  WHERE t_dim_account.product_type_name = 'ДУ/ИИС'::text AND t_link_account_x_product.product_type_name = 'ДУ/ИИС'::text;


-- source: greenplum/scripts/stg/view/v_stg_t_agr_trade_coa_pif.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_agr_trade_coa_pif (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_agr_trade_coa_pif
AS SELECT t_dim_account.sid AS host_agr_trade_id,
    t_dim_client.epk_id,
    t_dim_client.sid AS cl_sid,
    t_dim_client.client_type_code,
    t_link_account_x_product.product_sid,
    t_dim_product.full_name,
    t_dim_product.full_alt_name,
    t_dim_product.category_name,
    t_dim_product.iso_code,
    t_dim_account.num,
    t_dim_account.open_dt,
    t_dim_account.fact_close_dt,
    t_link_account_x_product.create_dt,
    t_dim_client.qual_investor_flag,
    t_dim_client.qual_investor_receive_dt,
    t_dim_client.segment_name
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_account t_dim_account
     JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_client t_dim_client ON t_dim_account.client_sid = t_dim_client.sid
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_link_account_x_product t_link_account_x_product ON t_dim_account.sid = t_link_account_x_product.account_sid AND t_dim_account.product_type_name = t_link_account_x_product.product_type_name
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_product t_dim_product ON t_dim_product.sid = t_link_account_x_product.product_sid
  WHERE t_dim_account.product_type_name = 'ПИФ'::text AND t_link_account_x_product.product_type_name = 'ПИФ'::text;


-- source: greenplum/scripts/stg/view/v_stg_t_agr_trade_optn.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_agr_trade_optn (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_agr_trade_optn
AS SELECT
        CASE
            WHEN t_fct_operation.product_type_name = 'ПИФ'::text THEN '-1'::integer
            ELSE t_fct_operation.account_sid::integer
        END AS host_coa_id,
    t_fct_operation.report_dt AS optn_dt,
    t_dim_operation_type.name AS optn_type_name,
    t_fct_operation.rub_amt AS optn_rub_amt
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_operation t_fct_operation
     JOIN s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_operation_type t_dim_operation_type ON t_fct_operation.type_sid = t_dim_operation_type.sid
  WHERE t_dim_operation_type.product_type_name = ANY (ARRAY['ДУ/ИИС'::text, 'ПИФ'::text]);


-- source: greenplum/scripts/stg/view/v_stg_t_dim_interaction_profile.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_dim_interaction_profile (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_dim_interaction_profile
AS SELECT t_stg_t_dim_interaction_profile.epk_id,
    t_stg_t_dim_interaction_profile.source_name,
    t_stg_t_dim_interaction_profile.source_code,
    t_stg_t_dim_interaction_profile.name,
    t_stg_t_dim_interaction_profile.type_code,
    t_stg_t_dim_interaction_profile.active_flag,
    t_stg_t_dim_interaction_profile.start_dt,
    t_stg_t_dim_interaction_profile.end_dt,
    t_stg_t_dim_interaction_profile.ctl_action,
    t_stg_t_dim_interaction_profile.ctl_loading,
    t_stg_t_dim_interaction_profile.ctl_validfrom
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_interaction_profile;


-- source: greenplum/scripts/stg/view/v_stg_t_dim_option.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_dim_option (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_dim_option
AS SELECT t_stg_t_dim_option.id,
    t_stg_t_dim_option.epk_id,
    t_stg_t_dim_option.create_dttm,
    t_stg_t_dim_option.cancellation_dttm,
    t_stg_t_dim_option.option_code,
    t_stg_t_dim_option.update_dttm,
    t_stg_t_dim_option.service_code,
    t_stg_t_dim_option.history_comment_txt,
    t_stg_t_dim_option.row_hash,
    t_stg_t_dim_option.row_actual_from_dt,
    t_stg_t_dim_option.isactual_flag,
    t_stg_t_dim_option.ctl_loading,
    t_stg_t_dim_option.ctl_validfrom,
    t_stg_t_dim_option.ctl_action,
    t_stg_t_dim_option.row_actual_to_dt
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_option;


-- source: greenplum/scripts/stg/view/v_stg_t_dim_option_mrk.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_dim_option_mrk (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_dim_option_mrk
AS SELECT t_stg_t_dim_option.epk_id,
    t_stg_t_dim_option.create_dttm,
    t_stg_t_dim_option.cancellation_dttm,
    t_stg_t_dim_option.option_code
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_dim_option
  WHERE t_stg_t_dim_option.row_actual_to_dt = '9999-12-31'::text;


-- source: greenplum/scripts/stg/view/v_stg_t_fct_dep_optn.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_fct_dep_optn (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_fct_dep_optn
AS SELECT t_stg_t_fct_dep_optn.agrmnt_sid,
    t_stg_t_fct_dep_optn.pension_fund_accrual_type_code,
    t_stg_t_fct_dep_optn.op_dt,
    t_stg_t_fct_dep_optn.opkind_code,
    t_stg_t_fct_dep_optn.expiration_dt,
    t_stg_t_fct_dep_optn.tb_code
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_dep_optn;


-- source: greenplum/scripts/stg/view/v_stg_t_fct_product_attorney.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_fct_product_attorney (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_fct_product_attorney
AS SELECT t_stg_t_fct_product_attorney.part_1_month,
    t_stg_t_fct_product_attorney.guid,
    t_stg_t_fct_product_attorney.sid,
    t_stg_t_fct_product_attorney.product_sid,
    t_stg_t_fct_product_attorney.product_epk_id,
    t_stg_t_fct_product_attorney.attorney_epk_id,
    t_stg_t_fct_product_attorney.attorney_ord,
    t_stg_t_fct_product_attorney.product_tb_code,
    t_stg_t_fct_product_attorney.doc_oad_id,
    t_stg_t_fct_product_attorney.doc_num,
    t_stg_t_fct_product_attorney.doc_open_dt,
    t_stg_t_fct_product_attorney.doc_close_dt,
    t_stg_t_fct_product_attorney.doc_cancel_dt,
    t_stg_t_fct_product_attorney.issue_doc_tb_code,
    t_stg_t_fct_product_attorney.issue_doc_osb_code,
    t_stg_t_fct_product_attorney.issue_doc_vsp_code,
    t_stg_t_fct_product_attorney.cancel_doc_tb_code,
    t_stg_t_fct_product_attorney.cancel_doc_osb_code,
    t_stg_t_fct_product_attorney.cancel_doc_vsp_code,
    t_stg_t_fct_product_attorney.issue_doc_employee_name,
    t_stg_t_fct_product_attorney.issue_doc_organization_name,
    t_stg_t_fct_product_attorney.kind_code,
    t_stg_t_fct_product_attorney.kind_name,
    t_stg_t_fct_product_attorney.doc_status_code,
    t_stg_t_fct_product_attorney.optn_group_code,
    t_stg_t_fct_product_attorney.limit_ccy_amt,
    t_stg_t_fct_product_attorney.valid_channel_num,
    t_stg_t_fct_product_attorney.noncash_pay_permission_flag,
    t_stg_t_fct_product_attorney.notary_doc_fio_name,
    t_stg_t_fct_product_attorney.notary_doc_verify_result_flag,
    t_stg_t_fct_product_attorney.notary_doc_registry_num,
    t_stg_t_fct_product_attorney.notary_doc_registration_dt,
    t_stg_t_fct_product_attorney.bank_doc_registration_dt,
    t_stg_t_fct_product_attorney.source_system_code,
    t_stg_t_fct_product_attorney.report_dt,
    t_stg_t_fct_product_attorney.row_hash
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_product_attorney;


-- source: greenplum/scripts/stg/view/v_fct_salary_project_enrollment.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_fct_salary_project_enrollment (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_fct_salary_project_enrollment
AS SELECT 
    part_1_day ,
    sid	,
    document_sid ,
    registry_enrollment_sid	,
    payer_epk_id ,
    receiver_epk_id	,
    client_type_code ,
    registered_self_employed_flag ,
    phys_resident_flag ,
    legal_entity_resident_flag ,
    payer_inn_num ,
    registry_num ,
    agreement_num ,
    registry_receive_dttm ,
    plan_enrollment_dt ,
    fact_enrollment_dttm ,
    operation_day_dt ,
    registry_incoming_file_ccy_amt ,
    ccy_amt	,
    control_sum_ccy_amt	,
    status_code	,
    registry_receiver_cnt ,
    type_code ,
    registry_tb_code ,
    account_gosb_code ,
    account_tb_department_code ,
    account_tb_department_name ,
    osb_code ,
    vsp_code ,
    vsp_operator_code ,
    operation_sid ,
    receiver_inn_num ,
    cor_acc_valuing_dttm ,
    cor_acc_currency_code ,
    cor_acc_ccy_amt	,
    receiver_acc_currency_code ,
    payer_name ,
    payer_account_num ,
    payer_bank_name	,
    payer_bank_account_num ,
    payer_bank_bic_code	,
    intermediary_bank_name ,
    intermediary_bank_account_num ,
    intermediary_bank_bic_code ,
    receiver_bank_name ,
    receiver_bank_account_num ,
    receiver_bank_bic_code ,
    receiver_full_name ,
    receiver_account_num ,
    purpose_txt	,
    receiver_acc_owner_full_name ,
    debit_account_num ,
    credit_account_num ,
    service_sid	,
    document_create_dttm ,
    document_processing_code ,
    registry_type_code ,
    document_num ,
    digital_doc_origin_num ,
    digital_doc_origin_dt ,
    digital_doc_originator_code	,
    digital_doc_client_dt ,
    pension_type_code ,
    receiver_card_account_flag ,
    ctl_action ,
    ctl_loading	,
    ctl_validfrom ,
    source_system_code ,
    tech_distr_name	,
    row_hash 
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_fct_salary_project_enrollment;


-- source: greenplum/scripts/stg/view/v_stg_t_netto_incom_outcom.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_netto_incom_outcom (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_netto_incom_outcom
AS SELECT t_stg_t_netto_incom_outcom.dtoptndate,
    t_stg_t_netto_incom_outcom.sdzoid,
    t_stg_t_netto_incom_outcom.nclienttid,
    t_stg_t_netto_incom_outcom.dvaluerur,
    t_stg_t_netto_incom_outcom.sdicproductname
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_netto_incom_outcom;


-- source: greenplum/scripts/stg/view/v_stg_t_netto_incom_outcom_m.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_netto_incom_outcom_m (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_netto_incom_outcom_m
AS SELECT t_stg_t_netto_incom_outcom_m.dtoptndate,
    t_stg_t_netto_incom_outcom_m.sdzoid,
    t_stg_t_netto_incom_outcom_m.nclienttid,
    t_stg_t_netto_incom_outcom_m.dvaluerur,
    t_stg_t_netto_incom_outcom_m.sdicproductname
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_netto_incom_outcom_m;


-- source: greenplum/scripts/stg/view/v_stg_t_rec_res_dir_sprelatives.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_rec_res_dir_sprelatives (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_rec_res_dir_sprelatives
AS SELECT t_stg_t_rec_res_dir_sprelatives.report_dt,
    t_stg_t_rec_res_dir_sprelatives.model_id,
    t_stg_t_rec_res_dir_sprelatives.epk_id,
    t_stg_t_rec_res_dir_sprelatives.epk_id_rltv,
    t_stg_t_rec_res_dir_sprelatives.rltv_role,
    t_stg_t_rec_res_dir_sprelatives.rltv_type
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_rec_res_dir_sprelatives;


-- source: greenplum/scripts/stg/view/v_stg_t_rec_res_dir_sprelatives_actual_epk.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_t_rec_res_dir_sprelatives_actual_epk (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_t_rec_res_dir_sprelatives_actual_epk
AS WITH ft_rltv_filtered AS (
         SELECT t_stg_t_rec_res_dir_sprelatives.epk_id,
            t_stg_t_rec_res_dir_sprelatives.epk_id_rltv,
            t_stg_t_rec_res_dir_sprelatives.rltv_role,
            t_stg_t_rec_res_dir_sprelatives.rltv_type,
            t_stg_t_rec_res_dir_sprelatives.report_dt
           FROM s_grnplm_vd_rozn_ss_stg.t_stg_t_rec_res_dir_sprelatives
          WHERE t_stg_t_rec_res_dir_sprelatives.report_dt <= (date_trunc('month'::text, 'now'::text::date::timestamp with time zone) - '1 day'::interval)::date
        ), merge_actual_epk AS (
         SELECT v_stg_epkid_2_finalepkid.actual_epk_id,
            v_stg_epkid_2_finalepkid.merge_epk_id
           FROM s_grnplm_vd_rozn_ss_stg.v_stg_epkid_2_finalepkid
          WHERE v_stg_epkid_2_finalepkid.row_actual_to <= (date_trunc('month'::text, 'now'::text::date::timestamp with time zone) - '1 day'::interval)::date
        ), ft_rltv_mapped AS (
         SELECT COALESCE(ma1.actual_epk_id, f.epk_id) AS epk_id,
            COALESCE(ma2.actual_epk_id, f.epk_id_rltv) AS epk_id_rltv,
            f.rltv_role,
            f.rltv_type,
            f.report_dt
           FROM ft_rltv_filtered f
             LEFT JOIN merge_actual_epk ma1 ON f.epk_id = ma1.merge_epk_id
             LEFT JOIN merge_actual_epk ma2 ON f.epk_id_rltv = ma2.merge_epk_id
          GROUP BY COALESCE(ma1.actual_epk_id, f.epk_id), COALESCE(ma2.actual_epk_id, f.epk_id_rltv), f.rltv_role, f.rltv_type, f.report_dt
        ), ranked_rltv AS (
         SELECT ft_rltv_mapped.epk_id,
            ft_rltv_mapped.epk_id_rltv,
            ft_rltv_mapped.rltv_role,
            ft_rltv_mapped.rltv_type,
            ft_rltv_mapped.report_dt,
            row_number() OVER (PARTITION BY ft_rltv_mapped.epk_id, ft_rltv_mapped.epk_id_rltv ORDER BY ft_rltv_mapped.report_dt DESC, ft_rltv_mapped.rltv_type) AS rnk
           FROM ft_rltv_mapped
        )
 SELECT ranked_rltv.epk_id,
    ranked_rltv.epk_id_rltv,
    ranked_rltv.rltv_role,
    ranked_rltv.rltv_type,
    ranked_rltv.report_dt
   FROM ranked_rltv
  WHERE ranked_rltv.rnk = 1;


-- source: greenplum/scripts/stg/view/v_stg_ucpclientdatachangeinitiator.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ucpclientdatachangeinitiator (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ucpclientdatachangeinitiator
AS SELECT t_stg_ucpclientdatachangeinitiator.code,
    t_stg_ucpclientdatachangeinitiator.description,
    t_stg_ucpclientdatachangeinitiator.id,
    t_stg_ucpclientdatachangeinitiator.name,
    t_stg_ucpclientdatachangeinitiator.objectid,
    t_stg_ucpclientdatachangeinitiator.partytype,
    t_stg_ucpclientdatachangeinitiator.recordid,
    t_stg_ucpclientdatachangeinitiator.secretname,
    t_stg_ucpclientdatachangeinitiator.startdate,
    t_stg_ucpclientdatachangeinitiator.version,
    t_stg_ucpclientdatachangeinitiator.key,
    t_stg_ucpclientdatachangeinitiator.ctl_action,
    t_stg_ucpclientdatachangeinitiator.ctl_validfrom,
    t_stg_ucpclientdatachangeinitiator.ctl_loading
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ucpclientdatachangeinitiator;


-- source: greenplum/scripts/stg/view/v_stg_ucpfrontendclientmarker.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ucpfrontendclientmarker (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ucpfrontendclientmarker
AS SELECT t_stg_ucpfrontendclientmarker.code,
    t_stg_ucpfrontendclientmarker.description,
    t_stg_ucpfrontendclientmarker.id,
    t_stg_ucpfrontendclientmarker.markergroup,
    t_stg_ucpfrontendclientmarker.markergroup_short_foreign_key,
    t_stg_ucpfrontendclientmarker.name,
    t_stg_ucpfrontendclientmarker.objectid,
    t_stg_ucpfrontendclientmarker.recordid,
    t_stg_ucpfrontendclientmarker.startdate,
    t_stg_ucpfrontendclientmarker.version,
    t_stg_ucpfrontendclientmarker.key,
    t_stg_ucpfrontendclientmarker.ctl_action,
    t_stg_ucpfrontendclientmarker.ctl_validfrom,
    t_stg_ucpfrontendclientmarker.ctl_loading
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ucpfrontendclientmarker;


-- source: greenplum/scripts/stg/view/v_stg_uddk_matrix_clientucp.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_uddk_matrix_clientucp (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_uddk_matrix_clientucp
AS SELECT t_stg_uddk_matrix_clientucp.clientid,
    t_stg_uddk_matrix_clientucp.createddate,
    t_stg_uddk_matrix_clientucp.id,
    t_stg_uddk_matrix_clientucp.oldclientid,
    t_stg_uddk_matrix_clientucp.updatedate
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_uddk_matrix_clientucp;


-- source: greenplum/scripts/stg/view/v_stg_uddk_matrix_relatedperson.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_uddk_matrix_relatedperson (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_uddk_matrix_relatedperson
AS SELECT t_stg_uddk_matrix_relatedperson.isverified,
    t_stg_uddk_matrix_relatedperson.linkedpersonid,
    t_stg_uddk_matrix_relatedperson.linkedpersonrole,
    t_stg_uddk_matrix_relatedperson.linkedpersonrole_short_foreign_key,
    t_stg_uddk_matrix_relatedperson.personid,
    t_stg_uddk_matrix_relatedperson.personrole,
    t_stg_uddk_matrix_relatedperson.personrole_short_foreign_key,
    t_stg_uddk_matrix_relatedperson.startdate,
    t_stg_uddk_matrix_relatedperson.uddkdocumentid
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_uddk_matrix_relatedperson;


-- source: greenplum/scripts/stg/view/v_stg_ul_balance.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_ul_balance (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_ul_balance
AS SELECT t_stg_ul_balance.ucprbid,
    t_stg_ul_balance.ucpkbid,
    t_stg_ul_balance.ctl_action,
    t_stg_ul_balance.inn,
    t_stg_ul_balance.ctl_loading,
    t_stg_ul_balance.balance,
    t_stg_ul_balance.ctl_validfrom,
    t_stg_ul_balance.reportdate
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_ul_balance;


-- source: greenplum/scripts/stg/view/v_stg_v_ref_geostr_xmap_freeze_daily.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_v_ref_geostr_xmap_freeze_daily (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_v_ref_geostr_xmap_freeze_daily
AS SELECT max(t_stg_v_ref_geostr_xmap_freeze_daily.dtfrom) AS dtfrom,
    t_stg_v_ref_geostr_xmap_freeze_daily.dtto,
    t_stg_v_ref_geostr_xmap_freeze_daily.ntb,
    t_stg_v_ref_geostr_xmap_freeze_daily.nosb,
    t_stg_v_ref_geostr_xmap_freeze_daily.nvsp,
    t_stg_v_ref_geostr_xmap_freeze_daily.stbname,
    t_stg_v_ref_geostr_xmap_freeze_daily.sosbname,
    t_stg_v_ref_geostr_xmap_freeze_daily.svspname,
    t_stg_v_ref_geostr_xmap_freeze_daily.ngosb,
    t_stg_v_ref_geostr_xmap_freeze_daily.sgosbname,
    NULL::integer AS nvsptype,
    NULL::integer AS nvspbad,
    NULL::integer AS nregioncode,
    NULL::character varying AS sregionname,
    NULL::character varying AS scitytype,
    NULL::character varying AS scity,
    t_stg_v_ref_geostr_xmap_freeze_daily.svspaddress,
    NULL::character varying AS schief,
    NULL::character varying AS sphone,
    NULL::integer AS nofficebtype,
    NULL::character varying AS sofficetype,
    NULL::character varying AS svip,
    NULL::date AS dtreformat,
    NULL::integer AS ncluster,
    NULL::date AS dtopen,
    NULL::real AS rvspsquare,
    NULL::real AS rvspoperationsquare,
    NULL::real AS remployee,
    NULL::real AS rbusinesswindows,
    NULL::real AS rlatitude,
    NULL::real AS rlongitude,
    NULL::character varying AS svspaddressshort,
    NULL::character varying AS svspaddresslev1,
    NULL::character varying AS svspaddresslev2,
    NULL::character varying AS svspaddresslev3,
    NULL::character varying AS stbkey,
    NULL::character varying AS sosbkey,
    NULL::character varying AS svspkey,
    NULL::character varying AS svspfullkey,
        CASE
            WHEN t_stg_v_ref_geostr_xmap_freeze_daily.svspname::text ~ '(\d{2,4})\/(\d{2,5})'::text THEN (regexp_matches(t_stg_v_ref_geostr_xmap_freeze_daily.svspname::text, '(\d{2,4})\/(\d{2,5})'::text))[1]::character varying
            ELSE NULL::character varying
        END AS sosbkey2,
        CASE
            WHEN t_stg_v_ref_geostr_xmap_freeze_daily.svspname::text ~ '(\d{2,4})\/(\d{2,5})'::text THEN (t_stg_v_ref_geostr_xmap_freeze_daily.ntb::text || lpad((regexp_matches(t_stg_v_ref_geostr_xmap_freeze_daily.svspname::text, '(\d{2,4})\/(\d{2,5})'::text, 'g'::text))[1], 4, '0'::text)) || lpad(t_stg_v_ref_geostr_xmap_freeze_daily.nvsp::text, 5, '0'::text)
            ELSE (t_stg_v_ref_geostr_xmap_freeze_daily.ntb::text || lpad(t_stg_v_ref_geostr_xmap_freeze_daily.nosb::text, 4, '0'::text)) || lpad(t_stg_v_ref_geostr_xmap_freeze_daily.nvsp::text, 5, '0'::text)
        END AS svspfullkey2
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_v_ref_geostr_xmap_freeze_daily
  WHERE t_stg_v_ref_geostr_xmap_freeze_daily.nvsp > 0
  GROUP BY t_stg_v_ref_geostr_xmap_freeze_daily.dtto, t_stg_v_ref_geostr_xmap_freeze_daily.ntb, t_stg_v_ref_geostr_xmap_freeze_daily.nosb, t_stg_v_ref_geostr_xmap_freeze_daily.nvsp, t_stg_v_ref_geostr_xmap_freeze_daily.stbname, t_stg_v_ref_geostr_xmap_freeze_daily.sosbname, t_stg_v_ref_geostr_xmap_freeze_daily.svspname, t_stg_v_ref_geostr_xmap_freeze_daily.ngosb, t_stg_v_ref_geostr_xmap_freeze_daily.sgosbname, t_stg_v_ref_geostr_xmap_freeze_daily.svspaddress,
        CASE
            WHEN t_stg_v_ref_geostr_xmap_freeze_daily.svspname::text ~ '(\d{2,4})\/(\d{2,5})'::text THEN (regexp_matches(t_stg_v_ref_geostr_xmap_freeze_daily.svspname::text, '(\d{2,4})\/(\d{2,5})'::text))[1]::character varying
            ELSE NULL::character varying
        END,
        CASE
            WHEN t_stg_v_ref_geostr_xmap_freeze_daily.svspname::text ~ '(\d{2,4})\/(\d{2,5})'::text THEN (t_stg_v_ref_geostr_xmap_freeze_daily.ntb::text || lpad((regexp_matches(t_stg_v_ref_geostr_xmap_freeze_daily.svspname::text, '(\d{2,4})\/(\d{2,5})'::text, 'g'::text))[1], 4, '0'::text)) || lpad(t_stg_v_ref_geostr_xmap_freeze_daily.nvsp::text, 5, '0'::text)
            ELSE (t_stg_v_ref_geostr_xmap_freeze_daily.ntb::text || lpad(t_stg_v_ref_geostr_xmap_freeze_daily.nosb::text, 4, '0'::text)) || lpad(t_stg_v_ref_geostr_xmap_freeze_daily.nvsp::text, 5, '0'::text)
        END;


-- source: greenplum/scripts/stg/view/v_stg_v_uvsk_clnt_sb1t.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_v_uvsk_clnt_sb1t (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_v_uvsk_clnt_sb1t
AS SELECT t_stg_v_uvsk_clnt_sb1.kmcode,
    t_stg_v_uvsk_clnt_sb1.position_id,
    t_stg_v_uvsk_clnt_sb1.load_dt,
    t_stg_v_uvsk_clnt_sb1.team_id,
    t_stg_v_uvsk_clnt_sb1.unit_urf_cd,
    t_stg_v_uvsk_clnt_sb1.report_dt,
    t_stg_v_uvsk_clnt_sb1.tab_num,
    t_stg_v_uvsk_clnt_sb1.segment_cd,
    t_stg_v_uvsk_clnt_sb1.divisioncode,
    t_stg_v_uvsk_clnt_sb1.epk_id
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_clnt_sb1;


-- source: greenplum/scripts/stg/view/v_stg_v_uvsk_pb_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_v_uvsk_pb_client (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_v_uvsk_pb_client
AS SELECT t_stg_v_uvsk_pb_client.tb_name,
    t_stg_v_uvsk_pb_client.load_dt,
    t_stg_v_uvsk_pb_client.report_dt,
    t_stg_v_uvsk_pb_client.epk_id,
    t_stg_v_uvsk_pb_client.gosb,
    t_stg_v_uvsk_pb_client.tb,
    t_stg_v_uvsk_pb_client.vsp
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_pb_client;


-- source: greenplum/scripts/stg/view/v_stg_v_uvsk_prmp_client.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_v_uvsk_prmp_client (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_v_uvsk_prmp_client
AS SELECT t_stg_v_uvsk_prmp_client.channelowner,
    t_stg_v_uvsk_prmp_client.divisioncodeowner,
    t_stg_v_uvsk_prmp_client.epk_id,
    t_stg_v_uvsk_prmp_client.kmcode,
    t_stg_v_uvsk_prmp_client.load_dt,
    t_stg_v_uvsk_prmp_client.report_dt,
    t_stg_v_uvsk_prmp_client.segment_cd,
    t_stg_v_uvsk_prmp_client.tab_num
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_v_uvsk_prmp_client;


-- source: greenplum/scripts/stg/view/v_stg_vw_8_1.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_8_1 (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_vw_8_1
AS SELECT t_stg_vw_8_1.actual_date,
    t_stg_vw_8_1.busy_cnt,
    t_stg_vw_8_1.fact_cnt,
    t_stg_vw_8_1.i_pernr,
    t_stg_vw_8_1.job_code,
    t_stg_vw_8_1.load_date,
    t_stg_vw_8_1.mass_pos,
    t_stg_vw_8_1.pos_cnt,
    t_stg_vw_8_1.pos_id,
    t_stg_vw_8_1.pos_pct,
    t_stg_vw_8_1.pshe,
    t_stg_vw_8_1.report_date,
    t_stg_vw_8_1.vac_clear,
    t_stg_vw_8_1.vac_cnt,
    t_stg_vw_8_1.vac_date,
    t_stg_vw_8_1.vac_decr,
    t_stg_vw_8_1.vac_time
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_vw_8_1;


-- source: greenplum/scripts/stg/view/v_stg_vw_fos.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_fos (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_vw_fos
AS SELECT t_stg_vw_fos.actual_date,
    t_stg_vw_fos.agile_coach,
    t_stg_vw_fos.busy_cnt,
    t_stg_vw_fos.client_fblock_id,
    t_stg_vw_fos.cluster_id,
    t_stg_vw_fos.cluster_large,
    t_stg_vw_fos.cluster_small,
    t_stg_vw_fos.cur_tribe_i_pernr,
    t_stg_vw_fos.cur_tribe_per_fio,
    t_stg_vw_fos.cur_tribe_pos_id,
    t_stg_vw_fos.cur_tribe_pos_name,
    t_stg_vw_fos.date_archaic_pos_end,
    t_stg_vw_fos.date_archaic_pos_start,
    t_stg_vw_fos.expertise_area,
    t_stg_vw_fos.fact_cnt,
    t_stg_vw_fos.fblock,
    t_stg_vw_fos.fblock_name,
    t_stg_vw_fos.fblock_oss,
    t_stg_vw_fos.fblock_oss_name,
    t_stg_vw_fos.fblock_oss_tribe,
    t_stg_vw_fos.fblock_oss_tribe_name,
    t_stg_vw_fos.is_archaic_pos,
    t_stg_vw_fos.is_scrum_master,
    t_stg_vw_fos.is_service_architector,
    t_stg_vw_fos.is_urm,
    t_stg_vw_fos.it_lid_1_i_pernr,
    t_stg_vw_fos.it_lid_1_per_fio,
    t_stg_vw_fos.it_lid_2_lvl_i_pernr,
    t_stg_vw_fos.it_lid_2_lvl_per_fio,
    t_stg_vw_fos.it_lid_3_lvl_i_pernr,
    t_stg_vw_fos.it_lid_3_lvl_per_fio,
    t_stg_vw_fos.it_lid_cluster_i_pernr,
    t_stg_vw_fos.it_lid_cluster_per_fio,
    t_stg_vw_fos.it_lid_cluster_pos_id,
    t_stg_vw_fos.it_lid_cluster_pos_name,
    t_stg_vw_fos.it_lid_pos_name,
    t_stg_vw_fos.it_lid_tribe_lvl2_pos_id,
    t_stg_vw_fos.it_lid_tribe_lvl2_pos_name,
    t_stg_vw_fos.it_lid_tribe_lvl3_pos_id,
    t_stg_vw_fos.it_lid_tribe_lvl3_pos_name,
    t_stg_vw_fos.it_lid_tribe_pos_id,
    t_stg_vw_fos.i_pernr,
    t_stg_vw_fos.lid_cluster_i_pernr,
    t_stg_vw_fos.lid_cluster_per_fio,
    t_stg_vw_fos.lid_cluster_pos_id,
    t_stg_vw_fos.lid_cluster_pos_name,
    t_stg_vw_fos.lid_tribe_i_pernr,
    t_stg_vw_fos.lid_tribe_per_fio,
    t_stg_vw_fos.lid_tribe_pos_id,
    t_stg_vw_fos.lid_tribe_pos_name,
    t_stg_vw_fos.load_date,
    t_stg_vw_fos.lvl_01_code,
    t_stg_vw_fos.lvl_01_org_name,
    t_stg_vw_fos.lvl_02_code,
    t_stg_vw_fos.lvl_02_org_name,
    t_stg_vw_fos.lvl_03_code,
    t_stg_vw_fos.lvl_03_org_name,
    t_stg_vw_fos.lvl_04_code,
    t_stg_vw_fos.lvl_04_org_name,
    t_stg_vw_fos.lvl_05_code,
    t_stg_vw_fos.lvl_05_org_name,
    t_stg_vw_fos.lvl_06_code,
    t_stg_vw_fos.lvl_06_org_name,
    t_stg_vw_fos.mod_date,
    t_stg_vw_fos.org_class_id,
    t_stg_vw_fos.org_class_name,
    t_stg_vw_fos.org_id,
    t_stg_vw_fos.per_fio,
    t_stg_vw_fos.position_in_team_full,
    t_stg_vw_fos.position_in_team_id,
    t_stg_vw_fos.position_in_team_name,
    t_stg_vw_fos.pos_cnt,
    t_stg_vw_fos.pos_full,
    t_stg_vw_fos.pos_id,
    t_stg_vw_fos.pos_id_po,
    t_stg_vw_fos.pos_pct,
    t_stg_vw_fos.po_i_pernr,
    t_stg_vw_fos.po_per_fio,
    t_stg_vw_fos.po_pos_name,
    t_stg_vw_fos.pshe,
    t_stg_vw_fos.report_date,
    t_stg_vw_fos.role_team_id,
    t_stg_vw_fos.role_team_name,
    t_stg_vw_fos.sbergile_top_lvl_obj_type_id,
    t_stg_vw_fos.state_description,
    t_stg_vw_fos.team_group_type_id,
    t_stg_vw_fos.team_group_type_name,
    t_stg_vw_fos.team_id,
    t_stg_vw_fos.team_name,
    t_stg_vw_fos.team_name_full,
    t_stg_vw_fos.team_name_short,
    t_stg_vw_fos.team_type_id,
    t_stg_vw_fos.team_type_name,
    t_stg_vw_fos.town_description,
    t_stg_vw_fos.tribe_id,
    t_stg_vw_fos.tribe_large,
    t_stg_vw_fos.tribe_mid,
    t_stg_vw_fos.tribe_small,
    t_stg_vw_fos.vac_clear,
    t_stg_vw_fos.vac_cnt,
    t_stg_vw_fos.vac_time
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_vw_fos;


-- source: greenplum/scripts/stg/view/v_stg_vw_infotype_0009.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_infotype_0009 (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_vw_infotype_0009
AS SELECT t_stg_vw_infotype_0009.swift,
    t_stg_vw_infotype_0009.actual_date,
    t_stg_vw_infotype_0009.date_start,
    t_stg_vw_infotype_0009.load_date,
    t_stg_vw_infotype_0009.bkont,
    t_stg_vw_infotype_0009.connection_type,
    t_stg_vw_infotype_0009.bankn,
    t_stg_vw_infotype_0009.date_finish,
    t_stg_vw_infotype_0009.i_pernr,
    t_stg_vw_infotype_0009.id_object,
    t_stg_vw_infotype_0009.bankp,
    t_stg_vw_infotype_0009.bankl
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_vw_infotype_0009;


-- source: greenplum/scripts/stg/view/v_stg_vw_oss.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_oss (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_vw_oss
AS SELECT t_stg_vw_oss.actual_date,
    t_stg_vw_oss.addr_id,
    t_stg_vw_oss.balance_code,
    t_stg_vw_oss.balance_text,
    t_stg_vw_oss.boss_org_id,
    t_stg_vw_oss.boss_org_name,
    t_stg_vw_oss.boss_pos_id,
    t_stg_vw_oss.boss_pos_name,
    t_stg_vw_oss.character_work,
    t_stg_vw_oss.client_data_level_access,
    t_stg_vw_oss.cur_pos_name,
    t_stg_vw_oss.date_archaic_oe_end,
    t_stg_vw_oss.date_archaic_oe_start,
    t_stg_vw_oss.date_archaic_pos_end,
    t_stg_vw_oss.date_archaic_pos_start,
    t_stg_vw_oss.district_description,
    t_stg_vw_oss.et_pos_id,
    t_stg_vw_oss.et_pos_name,
    t_stg_vw_oss.et_pos_name_full,
    t_stg_vw_oss.et_pos_name_sh,
    t_stg_vw_oss.fblock,
    t_stg_vw_oss.fblock_name,
    t_stg_vw_oss.fblock_oss,
    t_stg_vw_oss.gosb_name,
    t_stg_vw_oss.gosb_new,
    t_stg_vw_oss.gosb_new_name,
    t_stg_vw_oss.gosb_num,
    t_stg_vw_oss.hai_ind,
    t_stg_vw_oss.hai_type,
    t_stg_vw_oss.hext_prof_id,
    t_stg_vw_oss.is_archaic,
    t_stg_vw_oss.is_archaic_pos,
    t_stg_vw_oss.is_boss,
    t_stg_vw_oss.is_boss_num,
    t_stg_vw_oss.is_urm,
    t_stg_vw_oss.job_group,
    t_stg_vw_oss.load_date,
    t_stg_vw_oss.lvl_01_code,
    t_stg_vw_oss.lvl_01_org_name,
    t_stg_vw_oss.lvl_01_org_name_full,
    t_stg_vw_oss.lvl_02_code,
    t_stg_vw_oss.lvl_02_org_name,
    t_stg_vw_oss.lvl_02_org_name_full,
    t_stg_vw_oss.lvl_03_code,
    t_stg_vw_oss.lvl_03_org_name,
    t_stg_vw_oss.lvl_03_org_name_full,
    t_stg_vw_oss.lvl_04_code,
    t_stg_vw_oss.lvl_04_org_name,
    t_stg_vw_oss.lvl_04_org_name_full,
    t_stg_vw_oss.lvl_05_code,
    t_stg_vw_oss.lvl_05_org_name,
    t_stg_vw_oss.lvl_05_org_name_full,
    t_stg_vw_oss.lvl_06_code,
    t_stg_vw_oss.lvl_06_org_name,
    t_stg_vw_oss.lvl_06_org_name_full,
    t_stg_vw_oss.lvl_07_code,
    t_stg_vw_oss.lvl_07_org_name,
    t_stg_vw_oss.lvl_07_org_name_full,
    t_stg_vw_oss.lvl_08_code,
    t_stg_vw_oss.lvl_08_org_name,
    t_stg_vw_oss.lvl_08_org_name_full,
    t_stg_vw_oss.lvl_09_code,
    t_stg_vw_oss.lvl_09_org_name,
    t_stg_vw_oss.lvl_09_org_name_full,
    t_stg_vw_oss.lvl_10_code,
    t_stg_vw_oss.lvl_10_org_name,
    t_stg_vw_oss.lvl_10_org_name_full,
    t_stg_vw_oss.lvl_11_code,
    t_stg_vw_oss.lvl_11_org_name,
    t_stg_vw_oss.lvl_11_org_name_full,
    t_stg_vw_oss.lvl_12_code,
    t_stg_vw_oss.lvl_12_org_name,
    t_stg_vw_oss.lvl_12_org_name_full,
    t_stg_vw_oss.lvl_13_code,
    t_stg_vw_oss.lvl_13_org_name,
    t_stg_vw_oss.lvl_13_org_name_full,
    t_stg_vw_oss.lvl_14_code,
    t_stg_vw_oss.lvl_14_org_name,
    t_stg_vw_oss.lvl_14_org_name_full,
    t_stg_vw_oss.lvl_15_code,
    t_stg_vw_oss.lvl_15_org_name,
    t_stg_vw_oss.lvl_15_org_name_full,
    t_stg_vw_oss.mod_date,
    t_stg_vw_oss.org_curator,
    t_stg_vw_oss.org_cur_pos_name,
    t_stg_vw_oss.org_id,
    t_stg_vw_oss.org_in_date,
    t_stg_vw_oss.org_level,
    t_stg_vw_oss.org_name,
    t_stg_vw_oss.org_name_full,
    t_stg_vw_oss.org_out_date,
    t_stg_vw_oss.org_type_1,
    t_stg_vw_oss.org_type_2,
    t_stg_vw_oss.org_type_3,
    t_stg_vw_oss.org_type_4,
    t_stg_vw_oss.org_type_id,
    t_stg_vw_oss.org_type_level,
    t_stg_vw_oss.org_type_name,
    t_stg_vw_oss.osb_name,
    t_stg_vw_oss.osb_num,
    t_stg_vw_oss.parent_org_id,
    t_stg_vw_oss.parent_org_name,
    t_stg_vw_oss.podft,
    t_stg_vw_oss.podft_desc,
    t_stg_vw_oss.podr_type_code,
    t_stg_vw_oss.podr_type_name,
    t_stg_vw_oss.pos_curator,
    t_stg_vw_oss.pos_grade_id_max,
    t_stg_vw_oss.pos_grade_id_min,
    t_stg_vw_oss.pos_grade_num,
    t_stg_vw_oss.pos_grade_text,
    t_stg_vw_oss.pos_id,
    t_stg_vw_oss.pos_id_lvl,
    t_stg_vw_oss.pos_in_date,
    t_stg_vw_oss.pos_name,
    t_stg_vw_oss.pos_name_full,
    t_stg_vw_oss.pos_out_date,
    t_stg_vw_oss.profession_id,
    t_stg_vw_oss.profession_name,
    t_stg_vw_oss.remote_vsp,
    t_stg_vw_oss.report_date,
    t_stg_vw_oss.segment,
    t_stg_vw_oss.start_date_fork,
    t_stg_vw_oss.state_description,
    t_stg_vw_oss.stop_date_fork,
    t_stg_vw_oss.tariff_type,
    t_stg_vw_oss.tariff_zone,
    t_stg_vw_oss.tariff_zone_name,
    t_stg_vw_oss.tb_num,
    t_stg_vw_oss.town_description,
    t_stg_vw_oss.tp_01_code,
    t_stg_vw_oss.tp_01_name,
    t_stg_vw_oss.tp_02_code,
    t_stg_vw_oss.tp_02_name,
    t_stg_vw_oss.tp_03_code,
    t_stg_vw_oss.tp_03_name,
    t_stg_vw_oss.tp_04_code,
    t_stg_vw_oss.tp_04_name,
    t_stg_vw_oss.tp_05_code,
    t_stg_vw_oss.tp_05_name,
    t_stg_vw_oss.tp_06_code,
    t_stg_vw_oss.tp_06_name,
    t_stg_vw_oss.tp_07_code,
    t_stg_vw_oss.tp_07_name,
    t_stg_vw_oss.type_pos_id,
    t_stg_vw_oss.type_pos_name,
    t_stg_vw_oss.type_pos_name_sh,
    t_stg_vw_oss.type_prof_code,
    t_stg_vw_oss.type_prof_id,
    t_stg_vw_oss.type_prof_name,
    t_stg_vw_oss.vertical_ca,
    t_stg_vw_oss.village_description,
    t_stg_vw_oss.vsp_name,
    t_stg_vw_oss.vsp_num,
    t_stg_vw_oss.vsp_num_new,
    t_stg_vw_oss.vsp_type,
    t_stg_vw_oss.vsp_type_name,
    t_stg_vw_oss.vsp_type_name_full
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_vw_oss;


-- source: greenplum/scripts/stg/view/v_stg_vw_oss_dzo.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_oss_dzo (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_vw_oss_dzo
AS SELECT t_stg_vw_oss_dzo.pos_grade_id_min,
    t_stg_vw_oss_dzo.tariff_type,
    t_stg_vw_oss_dzo.tariff_zone,
    t_stg_vw_oss_dzo.pos_grade_text,
    t_stg_vw_oss_dzo.tariff_zone_name,
    t_stg_vw_oss_dzo.is_boss,
    t_stg_vw_oss_dzo.org_level,
    t_stg_vw_oss_dzo.lvl_07_org_name,
    t_stg_vw_oss_dzo.lvl_12_org_name,
    t_stg_vw_oss_dzo.cur_pos_name,
    t_stg_vw_oss_dzo.lvl_02_org_name,
    t_stg_vw_oss_dzo.report_date,
    t_stg_vw_oss_dzo.is_archaic_pos,
    t_stg_vw_oss_dzo.org_type_level,
    t_stg_vw_oss_dzo.pos_out_date,
    t_stg_vw_oss_dzo.lvl_03_org_name,
    t_stg_vw_oss_dzo.org_cur_pos_name,
    t_stg_vw_oss_dzo.lvl_05_org_name,
    t_stg_vw_oss_dzo.lvl_10_org_name,
    t_stg_vw_oss_dzo.actual_date,
    t_stg_vw_oss_dzo.lvl_07_code,
    t_stg_vw_oss_dzo.lvl_12_code,
    t_stg_vw_oss_dzo.boss_pos_id,
    t_stg_vw_oss_dzo.tp_03_name,
    t_stg_vw_oss_dzo.lvl_15_org_name,
    t_stg_vw_oss_dzo.balance_text,
    t_stg_vw_oss_dzo.district_description,
    t_stg_vw_oss_dzo.tp_02_code,
    t_stg_vw_oss_dzo.boss_pos_name,
    t_stg_vw_oss_dzo.et_pos_name,
    t_stg_vw_oss_dzo.org_out_date,
    t_stg_vw_oss_dzo.is_archaic,
    t_stg_vw_oss_dzo.village_description,
    t_stg_vw_oss_dzo.is_urm,
    t_stg_vw_oss_dzo.balance_code,
    t_stg_vw_oss_dzo.tp_04_name,
    t_stg_vw_oss_dzo.tp_03_code,
    t_stg_vw_oss_dzo.lvl_03_code,
    t_stg_vw_oss_dzo.org_in_date,
    t_stg_vw_oss_dzo.lvl_06_code,
    t_stg_vw_oss_dzo.town_description,
    t_stg_vw_oss_dzo.et_pos_id,
    t_stg_vw_oss_dzo.org_name,
    t_stg_vw_oss_dzo.lvl_13_code,
    t_stg_vw_oss_dzo.date_archaic_pos_end,
    t_stg_vw_oss_dzo.pos_id,
    t_stg_vw_oss_dzo.tp_02_name,
    t_stg_vw_oss_dzo.parent_org_id,
    t_stg_vw_oss_dzo.lvl_10_code,
    t_stg_vw_oss_dzo.lvl_01_code,
    t_stg_vw_oss_dzo.lvl_08_org_name,
    t_stg_vw_oss_dzo.lvl_09_org_name,
    t_stg_vw_oss_dzo.boss_org_id,
    t_stg_vw_oss_dzo.addr_id,
    t_stg_vw_oss_dzo.pos_curator,
    t_stg_vw_oss_dzo.boss_org_name,
    t_stg_vw_oss_dzo.lvl_15_code,
    t_stg_vw_oss_dzo.fblock_oss,
    t_stg_vw_oss_dzo.lvl_04_code,
    t_stg_vw_oss_dzo.lvl_02_code,
    t_stg_vw_oss_dzo.lvl_11_org_name,
    t_stg_vw_oss_dzo.stop_date_fork,
    t_stg_vw_oss_dzo.podr_type_name,
    t_stg_vw_oss_dzo.org_curator,
    t_stg_vw_oss_dzo.lvl_13_org_name,
    t_stg_vw_oss_dzo.lvl_06_org_name,
    t_stg_vw_oss_dzo.lvl_09_code,
    t_stg_vw_oss_dzo.lvl_01_org_name,
    t_stg_vw_oss_dzo.date_archaic_pos_start,
    t_stg_vw_oss_dzo.start_date_fork,
    t_stg_vw_oss_dzo.parent_org_name,
    t_stg_vw_oss_dzo.state_description,
    t_stg_vw_oss_dzo.lvl_04_org_name,
    t_stg_vw_oss_dzo.lvl_11_code,
    t_stg_vw_oss_dzo.lvl_08_code,
    t_stg_vw_oss_dzo.date_archaic_oe_end,
    t_stg_vw_oss_dzo.org_id,
    t_stg_vw_oss_dzo.load_date,
    t_stg_vw_oss_dzo.date_archaic_oe_start,
    t_stg_vw_oss_dzo.fblock,
    t_stg_vw_oss_dzo.type_pos_name,
    t_stg_vw_oss_dzo.type_pos_id,
    t_stg_vw_oss_dzo.lvl_14_code,
    t_stg_vw_oss_dzo.tp_04_code,
    t_stg_vw_oss_dzo.pos_name,
    t_stg_vw_oss_dzo.pos_in_date,
    t_stg_vw_oss_dzo.lvl_14_org_name,
    t_stg_vw_oss_dzo.lvl_05_code,
    t_stg_vw_oss_dzo.tp_01_code,
    t_stg_vw_oss_dzo.tp_01_name,
    t_stg_vw_oss_dzo.org_type_1,
    t_stg_vw_oss_dzo.org_type_4,
    t_stg_vw_oss_dzo.org_type_id,
    t_stg_vw_oss_dzo.podr_type_id,
    t_stg_vw_oss_dzo.org_type_3,
    t_stg_vw_oss_dzo.org_type_2,
    t_stg_vw_oss_dzo.org_type_name,
    t_stg_vw_oss_dzo.podft,
    t_stg_vw_oss_dzo.remote_vsp,
    t_stg_vw_oss_dzo.hai_type,
    t_stg_vw_oss_dzo.mod_date,
    t_stg_vw_oss_dzo.type_prof_name,
    t_stg_vw_oss_dzo.segment,
    t_stg_vw_oss_dzo.fblock_name,
    t_stg_vw_oss_dzo.pos_grade_id_max
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_vw_oss_dzo;


-- source: greenplum/scripts/stg/view/v_stg_vw_pao_matrix_program.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_pao_matrix_program (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_vw_pao_matrix_program
AS SELECT t_stg_vw_pao_matrix_program.actual_date,
    t_stg_vw_pao_matrix_program.testedpersonid,
    t_stg_vw_pao_matrix_program.i_pernr,
    t_stg_vw_pao_matrix_program.projectname,
    t_stg_vw_pao_matrix_program.testid,
    t_stg_vw_pao_matrix_program.testname,
    t_stg_vw_pao_matrix_program.assignmentid,
    t_stg_vw_pao_matrix_program.assignmentgroupid,
    t_stg_vw_pao_matrix_program.assignmentgroupname,
    t_stg_vw_pao_matrix_program.assignmentstartdate,
    t_stg_vw_pao_matrix_program.assignmentenddate,
    t_stg_vw_pao_matrix_program.assignmentstatus,
    t_stg_vw_pao_matrix_program.retrynumber,
    t_stg_vw_pao_matrix_program.retrystartdate,
    t_stg_vw_pao_matrix_program.retryenddate,
    t_stg_vw_pao_matrix_program.retrystatus,
    t_stg_vw_pao_matrix_program.retrytime,
    t_stg_vw_pao_matrix_program.retrycompletestatus,
    t_stg_vw_pao_matrix_program.score,
    t_stg_vw_pao_matrix_program.successscore,
    t_stg_vw_pao_matrix_program.subjectid,
    t_stg_vw_pao_matrix_program.subjectname,
    t_stg_vw_pao_matrix_program.questionnumber,
    t_stg_vw_pao_matrix_program.questionid,
    t_stg_vw_pao_matrix_program.questionname,
    t_stg_vw_pao_matrix_program.questioncomment,
    t_stg_vw_pao_matrix_program.answervariantnumber,
    t_stg_vw_pao_matrix_program.answervariant,
    t_stg_vw_pao_matrix_program.answercomment,
    t_stg_vw_pao_matrix_program.questionmaxscore,
    t_stg_vw_pao_matrix_program.questionscore
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_vw_pao_matrix_program;


-- source: greenplum/scripts/stg/view/v_stg_vw_profile.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_profile (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_vw_profile
AS SELECT t_stg_vw_profile.actual_date,
    t_stg_vw_profile.age_y,
    t_stg_vw_profile.agr_end_date,
    t_stg_vw_profile.balance_code,
    t_stg_vw_profile.birth_date,
    t_stg_vw_profile.central_person,
    t_stg_vw_profile.disability_category,
    t_stg_vw_profile.disability_date,
    t_stg_vw_profile.disability_group,
    t_stg_vw_profile.education_code,
    t_stg_vw_profile.education_name,
    t_stg_vw_profile.employee_cell,
    t_stg_vw_profile.employee_cityphn,
    t_stg_vw_profile.employee_kipphn,
    t_stg_vw_profile.employee_localphn,
    t_stg_vw_profile.et_pos_id,
    t_stg_vw_profile.et_pos_name,
    t_stg_vw_profile.et_pos_name_full,
    t_stg_vw_profile.ext_email,
    t_stg_vw_profile.fblock,
    t_stg_vw_profile.fblock_name,
    t_stg_vw_profile.fblock_oss,
    t_stg_vw_profile.fblock_type_name,
    t_stg_vw_profile.gender,
    t_stg_vw_profile.is_agr_timed,
    t_stg_vw_profile.is_main_employee,
    t_stg_vw_profile.is_on_trial,
    t_stg_vw_profile.is_parental_leave,
    t_stg_vw_profile.is_part_time,
    t_stg_vw_profile.is_responsibilities,
    t_stg_vw_profile.i_pernr,
    t_stg_vw_profile.key_employee,
    t_stg_vw_profile.kotr_pct,
    t_stg_vw_profile.len_of_svc_days,
    t_stg_vw_profile.len_of_svc_ym,
    t_stg_vw_profile.load_date,
    t_stg_vw_profile.maternity_leave_end_date,
    t_stg_vw_profile.mod_date,
    t_stg_vw_profile.nationality,
    t_stg_vw_profile.nationality2,
    t_stg_vw_profile.org_id,
    t_stg_vw_profile.org_name,
    t_stg_vw_profile.org_name_full,
    t_stg_vw_profile.out_worker,
    t_stg_vw_profile.pernr,
    t_stg_vw_profile.pers_area,
    t_stg_vw_profile.per_fio,
    t_stg_vw_profile.per_grade_num,
    t_stg_vw_profile.per_grade_text,
    t_stg_vw_profile.pos_id,
    t_stg_vw_profile.pos_los_days,
    t_stg_vw_profile.pos_los_y,
    t_stg_vw_profile.pos_los_ym,
    t_stg_vw_profile.pos_name,
    t_stg_vw_profile.pos_name_full,
    t_stg_vw_profile.pos_pct,
    t_stg_vw_profile.pos_start_date,
    t_stg_vw_profile.report_date,
    t_stg_vw_profile.return_pao,
    t_stg_vw_profile.sap_guid,
    t_stg_vw_profile.sap_login,
    t_stg_vw_profile.sber_los_cnt_days,
    t_stg_vw_profile.sber_los_cnt_ym,
    t_stg_vw_profile.sber_los_days,
    t_stg_vw_profile.sber_los_ym,
    t_stg_vw_profile.sf_login,
    t_stg_vw_profile.staff_category,
    t_stg_vw_profile.staff_group,
    t_stg_vw_profile.start_date_salary,
    t_stg_vw_profile.surv_type,
    t_stg_vw_profile.tb_name,
    t_stg_vw_profile.trial_end_date,
    t_stg_vw_profile.trial_start_date,
    t_stg_vw_profile.worker_id,
    t_stg_vw_profile.workload_norm,
    t_stg_vw_profile.workplan_desc,
    t_stg_vw_profile.workplan_type,
    t_stg_vw_profile.wrk_email,
    t_stg_vw_profile.wrk_los_days,
    t_stg_vw_profile.wrk_los_ym
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_vw_profile;


-- source: greenplum/scripts/stg/view/v_stg_vw_profile_dzo.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_profile_dzo (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_stg.v_stg_vw_profile_dzo
AS SELECT t_stg_vw_profile_dzo.fblock,
    t_stg_vw_profile_dzo.trial_start_date,
    t_stg_vw_profile_dzo.sap_guid,
    t_stg_vw_profile_dzo.out_worker,
    t_stg_vw_profile_dzo.sber_los_cnt_ym,
    t_stg_vw_profile_dzo.report_date,
    t_stg_vw_profile_dzo.is_on_trial,
    t_stg_vw_profile_dzo.org_name,
    t_stg_vw_profile_dzo.i_pernr,
    t_stg_vw_profile_dzo.ext_email,
    t_stg_vw_profile_dzo.wrk_los_ym,
    t_stg_vw_profile_dzo.pos_los_y,
    t_stg_vw_profile_dzo.trial_end_date,
    t_stg_vw_profile_dzo.sf_login,
    t_stg_vw_profile_dzo.staff_group,
    t_stg_vw_profile_dzo.per_grade_num,
    t_stg_vw_profile_dzo.pos_id,
    t_stg_vw_profile_dzo.et_pos_name,
    t_stg_vw_profile_dzo.sber_los_cnt_days,
    t_stg_vw_profile_dzo.pos_name,
    t_stg_vw_profile_dzo.sap_login,
    t_stg_vw_profile_dzo.workplan_desc,
    t_stg_vw_profile_dzo.workload_norm,
    t_stg_vw_profile_dzo.wrk_email,
    t_stg_vw_profile_dzo.len_of_svc_days,
    t_stg_vw_profile_dzo.pos_pct,
    t_stg_vw_profile_dzo.start_date_salary,
    t_stg_vw_profile_dzo.load_date,
    t_stg_vw_profile_dzo.pos_los_ym,
    t_stg_vw_profile_dzo.age_y,
    t_stg_vw_profile_dzo.fblock_name,
    t_stg_vw_profile_dzo.is_parental_leave,
    t_stg_vw_profile_dzo.birth_date,
    t_stg_vw_profile_dzo.pos_los_days,
    t_stg_vw_profile_dzo.wrk_los_days,
    t_stg_vw_profile_dzo.is_agr_timed,
    t_stg_vw_profile_dzo.gender,
    t_stg_vw_profile_dzo.et_pos_id,
    t_stg_vw_profile_dzo.sber_los_ym,
    t_stg_vw_profile_dzo.actual_date,
    t_stg_vw_profile_dzo.surv_type,
    t_stg_vw_profile_dzo.per_fio,
    t_stg_vw_profile_dzo.pos_start_date,
    t_stg_vw_profile_dzo.org_name_full,
    t_stg_vw_profile_dzo.agr_end_date,
    t_stg_vw_profile_dzo.workplan_type,
    t_stg_vw_profile_dzo.worker_id,
    t_stg_vw_profile_dzo.sber_los_days,
    t_stg_vw_profile_dzo.len_of_svc_ym,
    t_stg_vw_profile_dzo.pernr,
    t_stg_vw_profile_dzo.staff_category,
    t_stg_vw_profile_dzo.et_pos_name_full,
    t_stg_vw_profile_dzo.pos_name_full,
    t_stg_vw_profile_dzo.fblock_oss,
    t_stg_vw_profile_dzo.org_id,
    t_stg_vw_profile_dzo.return_dzo,
    t_stg_vw_profile_dzo.mod_date,
    t_stg_vw_profile_dzo.is_main_employee,
    t_stg_vw_profile_dzo.is_responsibilities,
    t_stg_vw_profile_dzo.fblock_type_name,
    t_stg_vw_profile_dzo.is_part_time,
    t_stg_vw_profile_dzo.balance_code,
    t_stg_vw_profile_dzo.key_employee,
    t_stg_vw_profile_dzo.employee_cell,
    t_stg_vw_profile_dzo.per_grade_text,
    t_stg_vw_profile_dzo.employee_kipphn,
    t_stg_vw_profile_dzo.education_name,
    t_stg_vw_profile_dzo.pers_area,
    t_stg_vw_profile_dzo.nationality,
    t_stg_vw_profile_dzo.maternity_leave_end_date,
    t_stg_vw_profile_dzo.employee_localphn,
    t_stg_vw_profile_dzo.kotr_pct,
    t_stg_vw_profile_dzo.employee_cityphn,
    t_stg_vw_profile_dzo.nationality2,
    t_stg_vw_profile_dzo.education_code,
    t_stg_vw_profile_dzo.disability_date,
    t_stg_vw_profile_dzo.disability_category,
    t_stg_vw_profile_dzo.disability_group
   FROM s_grnplm_vd_rozn_ss_stg.t_stg_vw_profile_dzo;


-- source: greenplum/scripts/stg/view/v_stg_vw_ref_vw_ref_fos_jira.sql
-- object: s_grnplm_vd_rozn_ss_stg.v_stg_vw_ref_fos_jira (view)
create or replace view s_grnplm_vd_rozn_ss_stg.v_stg_vw_ref_fos_jira as
select
       TEAM_JIRA_PRJ_SPACE_DOMAIN_NM,
       ACTUAL_DATE,
       TEAM_JIRA_PRJ_END_DT,
       TEAM_JIRA_PRJ_START_DT,
       TEAM_JIRA_PRJ_SPACE_NAME,
       LOAD_DATE,
       TEAM_JIRA_PRJ_BOARD_URL,
       TEAM_CODE,
       TEAM_JIRA_PRJ_SPACE_DOMAIN_ID
from s_grnplm_vd_rozn_ss_stg.t_stg_vw_ref_fos_jira;

-- =============================================
-- Блок: CI11252449_pilot
-- Коммит: d17cacdd
-- Всего файлов: 30
-- =============================================;



-- source: greenplum/scripts/core/view/v_t_ecosys_clients_cx_day.sql
-- object: s_grnplm_vd_rozn_ss_core.v_t_ecosys_clients_cx_day (view)
create or replace view s_grnplm_vd_rozn_ss_core.v_t_ecosys_clients_cx_day as
select 
    epk_id ,
    day_dt ,
    serv_name_samokat ,
    serv_name_kuper ,
    serv_name_megamarket ,
    serv_name_zvuk ,
    serv_name_okko ,
    serv_name_citydrive ,
    serv_name_mobile ,
    serv_name_afisha ,
    serv_name_zdorovie ,
    serv_name_eapteka ,
    serv_name_device ,
    serv_name_domclick ,
    serv_name_sberauto ,
    serv_name_rabotaru ,
    serv_name_sberklass ,
    serv_name_algoritmika ,
    serv_name_foxford ,
    serv_name_netologia ,
    serv_name_doublegis ,
    serv_name_otello ,
    serv_num ,
    prime_group ,
    package_detail ,
    segment_name ,
    load_dttm 
from s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_day;


-- source: greenplum/scripts/exchange/view/v_t_ecosys_clients_cx_day.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_t_ecosys_clients_cx_day (view)
create or replace view s_grnplm_vd_rozn_ss_exchange.v_t_ecosys_clients_cx_day as
select 
    epk_id ,
    day_dt ,
    serv_name_samokat ,
    serv_name_kuper ,
    serv_name_megamarket ,
    serv_name_zvuk ,
    serv_name_okko ,
    serv_name_citydrive ,
    serv_name_mobile ,
    serv_name_afisha ,
    serv_name_zdorovie ,
    serv_name_eapteka ,
    serv_name_device ,
    serv_name_domclick ,
    serv_name_sberauto ,
    serv_name_rabotaru ,
    serv_name_sberklass ,
    serv_name_algoritmika ,
    serv_name_foxford ,
    serv_name_netologia ,
    serv_name_doublegis ,
    serv_name_otello ,
    serv_num ,
    prime_group ,
    package_detail ,
    segment_name ,
    load_dttm 
from s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_day;


-- source: greenplum/scripts/core/view/v_t_ecosys_clients_cx_month.sql
-- object: s_grnplm_vd_rozn_ss_core.v_t_ecosys_clients_cx_month (view)
create or replace view s_grnplm_vd_rozn_ss_core.v_t_ecosys_clients_cx_month as
select  
    epk_id ,
    month_dt ,
    serv_churn_rate txt,
    serv_name_samokat ,
    serv_name_kuper ,
    serv_name_megamarket ,
    serv_name_zvuk ,
    serv_name_okko ,
    serv_name_citydrive ,
    serv_name_mobile ,
    serv_name_afisha ,
    serv_name_zdorovie ,
    serv_name_eapteka ,
    serv_name_device ,
    serv_name_domclick ,
    serv_name_sberauto ,
    serv_name_rabotaru ,
    serv_name_sberklass ,
    serv_name_algoritmika ,
    serv_name_foxford ,
    serv_name_netologia ,
    serv_name_doublegis ,
    serv_name_otello ,
    serv_num ,
    prime_group ,
    package_detail ,
    segment_name ,
    load_dttm 
from s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_month;


-- source: greenplum/scripts/exchange/view/v_t_ecosys_clients_cx_month.sql
-- object: s_grnplm_vd_rozn_ss_exchange.v_t_ecosys_clients_cx_month (view)
create or replace view s_grnplm_vd_rozn_ss_exchange.v_t_ecosys_clients_cx_month as
select  
    epk_id ,
    month_dt ,
    serv_churn_rate txt,
    serv_name_samokat ,
    serv_name_kuper ,
    serv_name_megamarket ,
    serv_name_zvuk ,
    serv_name_okko ,
    serv_name_citydrive ,
    serv_name_mobile ,
    serv_name_afisha ,
    serv_name_zdorovie ,
    serv_name_eapteka ,
    serv_name_device ,
    serv_name_domclick ,
    serv_name_sberauto ,
    serv_name_rabotaru ,
    serv_name_sberklass ,
    serv_name_algoritmika ,
    serv_name_foxford ,
    serv_name_netologia ,
    serv_name_doublegis ,
    serv_name_otello ,
    serv_num ,
    prime_group ,
    package_detail ,
    segment_name ,
    load_dttm 
from s_grnplm_vd_rozn_ss_core.t_ecosys_clients_cx_month;


-- source: greenplum/scripts/reports/view/v_veterans_card.sql
-- object: s_grnplm_vd_rozn_ss_reports.v_veterans_card (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.v_veterans_card
AS WITH t1 AS (
         SELECT a.card_number,
            min(a.card_status_dt) AS open_dt
           FROM s_grnplm_vd_rozn_ss_stg.v_stg_scd_card_union a
          WHERE upper(a.pprb_status) = 'NORM'::text AND a.plastic_type_name = 'Карта ветерана'::text
          GROUP BY a.card_number
        )
 SELECT x.open_flg,
    x.open_dt_weekly,
    x.card_issue_dt,
    x.card_issue_weekly,
    x.pprb_status AS card_status_reason_id,
    x.card_status_pprb_name AS "Status",
    x.plastic_type_name,
        CASE
            WHEN x.card_osb_w4_nmb = '9038'::text THEN 'Московский банк'::character varying
            ELSE vsp.sgosbname
        END AS "Gosb",
        CASE
            WHEN x.card_osb_w4_nmb = '9038'::text THEN 'Москва'::character varying
            ELSE vsp.sregionname
        END AS "Region",
        CASE
            WHEN x.card_osb_w4_nmb = '9038'::text THEN 'Московский банк'::character varying
            ELSE vsp.stbname
        END AS "Tb",
    x.card_cnt_un AS "Card_count"
   FROM ( SELECT a.card_issue_dt,
            (date_trunc('week'::text, a.card_issue_dt) + '6 days'::interval)::date AS card_issue_weekly,
            a.card_tb_w4_nmb,
            a.card_osb_w4_nmb,
            a.card_division_dk,
            a.pprb_status,
            a.card_status_pprb_name,
            a.plastic_type_name,
                CASE
                    WHEN b.card_number IS NOT NULL THEN 1
                    ELSE 0
                END AS open_flg,
            (date_trunc('week'::text, b.open_dt) + '6 days'::interval)::date AS open_dt_weekly,
            count(*) AS card_cnt,
            count(DISTINCT a.card_number) AS card_cnt_un
           FROM s_grnplm_vd_rozn_ss_stg.v_stg_scd_card_union a
             LEFT JOIN t1 b ON a.card_number = b.card_number
          WHERE 1 = 1 AND a.card_issue_dt >= '2024-12-25 00:00:00'::timestamp without time zone AND a.row_actual_to_dt = '9999-12-31'::text AND a.plastic_type_name = 'Карта ветерана'::text
          GROUP BY a.card_issue_dt, (date_trunc('week'::text, a.card_issue_dt) + '6 days'::interval)::date, a.card_tb_w4_nmb, a.card_osb_w4_nmb, a.card_division_dk, a.pprb_status, a.card_status_pprb_name, a.plastic_type_name,
                CASE
                    WHEN b.card_number IS NOT NULL THEN 1
                    ELSE 0
                END, (date_trunc('week'::text, b.open_dt) + '6 days'::interval)::date) x
     LEFT JOIN s_grnplm_vd_rozn_ss_stg.v_stg_v_ref_geostr_xmap_freeze_daily vsp ON vsp.svspfullkey2 = x.card_division_dk AND vsp.dtto = '9999-12-31'::date;


-- source: greenplum/scripts/core/view/v_vsp_saphr_nrt_data.sql
-- object: s_grnplm_vd_rozn_ss_core.v_vsp_saphr_nrt_data (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_core.v_vsp_saphr_nrt_data
AS SELECT s.tab_num,
    s.report_date,
    s.chnl
   FROM ( SELECT fvwprof.i_pernr AS tab_num,
            fvwprof.vwpr_report_date AS report_date,
                CASE
                    WHEN fvwoss.et_pos_name ~~* '%Премьер%'::text OR (fvwoss.org_name ~~* ANY (ARRAY['%Премьер%'::text, '%перс%обсл%'::text])) OR fvwoss.org_type_name ~~* '%перс%обсл%'::text OR (fvwoss.parent_org_name ~~* ANY (ARRAY['%Премьер%'::text, '%перс%обсл%'::text])) OR fvwoss.tp_02_name ~~* '%перс%обсл%'::text OR fvwoss.tp_03_name ~~* '%перс%обсл%'::text OR fvwoss.tp_04_name ~~* '%перс%обсл%'::text OR fvwoss.type_pos_name ~~* '%Премьер%'::text THEN NULL::text
                    ELSE
                    CASE
                        WHEN (fvwoss.et_pos_name ~~* ANY (ARRAY['%Ведущий специалист по обслуживанию частных лиц%'::text, '%внедр%проект%продукт%'::text, '%ВСП%'::text, '%Менеджер организации поставок%'::text, '%менеджер по обслуживанию%'::text, '%Менеджер по продажам%'::text, '%Менеджер поддержки продаж%'::text, '%опер%качеств%'::text, '%Руководитель дополнительного офиса%'::text])) OR (fvwoss.org_name ~~* ANY (ARRAY['%внедр%проект%продукт%'::text, '%ВСП%'::text, '%Доп%офис%'::text, '%опер%качеств%'::text, '%опер%офис%'::text, '%подд%прод%'::text])) OR (fvwoss.org_type_name ~~* ANY (ARRAY['%внедр%проект%продукт%'::text, '%ВСП%'::text, '%опер%качеств%'::text, '%подд%прод%'::text])) OR (fvwoss.parent_org_name ~~* ANY (ARRAY['%внедр%проект%продукт%'::text, '%ВСП%'::text, '%опер%качеств%'::text, '%подд%прод%'::text])) OR (fvwoss.tp_02_name ~~* ANY (ARRAY['%внедр%проект%продукт%'::text, '%ВСП%'::text, '%опер%качеств%'::text, '%подд%прод%'::text])) OR (fvwoss.tp_03_name ~~* ANY (ARRAY['%внедр%проект%продукт%'::text, '%ВСП%'::text, '%опер%качеств%'::text, '%подд%прод%'::text])) OR (fvwoss.tp_04_name ~~* ANY (ARRAY['%внедр%проект%продукт%'::text, '%ВСП%'::text, '%опер%качеств%'::text, '%подд%прод%'::text])) OR (fvwoss.type_pos_name ~~* ANY (ARRAY['%ВСП%'::text, '%подд%прод%'::text])) THEN 'ВСП'::text
                        ELSE NULL::text
                    END
                END AS chnl
           FROM ( SELECT vwpr.i_pernr,
                    vwpr.pos_id,
                    vwpr.report_date AS vwpr_report_date
                   FROM s_grnplm_vd_rozn_ss_exchange.vw_profile vwpr
                  WHERE vwpr.i_pernr <> 0 AND vwpr.fblock = 38 AND vwpr.is_parental_leave <> 1) fvwprof
             JOIN ( SELECT vw81.i_pernr,
                    vw81.pos_id,
                    vw81.report_date AS vw81_report_date
                   FROM s_grnplm_vd_rozn_ss_exchange.vw_8_1 vw81
                  WHERE vw81.i_pernr <> 0) fvw81 ON fvwprof.i_pernr = fvw81.i_pernr AND fvwprof.pos_id = fvw81.pos_id AND fvwprof.vwpr_report_date = fvw81.vw81_report_date
             JOIN ( SELECT vwoss.pos_id,
                    vwoss.report_date,
                    vwoss.et_pos_name,
                    vwoss.org_name,
                    vwoss.org_type_name,
                    vwoss.parent_org_name,
                    vwoss.tp_02_name,
                    vwoss.tp_03_name,
                    vwoss.tp_04_name,
                    vwoss.type_pos_name
                   FROM s_grnplm_vd_rozn_ss_exchange.vw_oss vwoss
                  WHERE vwoss.fblock = 38) fvwoss ON fvw81.pos_id = fvwoss.pos_id AND fvw81.vw81_report_date = fvwoss.report_date) s
  WHERE 1 = 1 AND s.chnl IS NOT NULL;


-- source: greenplum/scripts/exchange/view/vw_pao_matrix_program.sql
-- object: s_grnplm_vd_rozn_ss_exchange.vw_pao_matrix_program (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_exchange.vw_pao_matrix_program
AS SELECT t_pao_matrix_program.report_dt,
    t_pao_matrix_program.assignmentstatus,
    t_pao_matrix_program.questionnumber,
    t_pao_matrix_program.questionname,
    t_pao_matrix_program.answervariantnumber,
    t_pao_matrix_program.answervariant,
    t_pao_matrix_program.is_parental_leave,
    t_pao_matrix_program.staff_group,
    t_pao_matrix_program.per_grade_num,
    t_pao_matrix_program.lvl_01_org_name,
    t_pao_matrix_program.lvl_02_org_name,
    t_pao_matrix_program.lvl_03_org_name,
    t_pao_matrix_program.segm_general,
    t_pao_matrix_program.cnt,
    t_pao_matrix_program.cnt_client
   FROM s_grnplm_vd_rozn_ss_core.t_pao_matrix_program;


-- source: greenplum/scripts/reports/view/vw_pao_matrix_program.sql
-- object: s_grnplm_vd_rozn_ss_reports.vw_pao_matrix_program (view)
CREATE OR REPLACE VIEW s_grnplm_vd_rozn_ss_reports.vw_pao_matrix_program
AS SELECT t_pao_matrix_program.report_dt,
    t_pao_matrix_program.assignmentstatus,
    t_pao_matrix_program.questionnumber,
    t_pao_matrix_program.questionname,
    t_pao_matrix_program.answervariantnumber,
    t_pao_matrix_program.answervariant,
    t_pao_matrix_program.is_parental_leave,
    t_pao_matrix_program.staff_group,
    t_pao_matrix_program.per_grade_num,
    t_pao_matrix_program.lvl_01_org_name,
    t_pao_matrix_program.lvl_02_org_name,
    t_pao_matrix_program.lvl_03_org_name,
    t_pao_matrix_program.segm_general,
    t_pao_matrix_program.cnt,
    t_pao_matrix_program.cnt_client
   FROM s_grnplm_vd_rozn_ss_core.t_pao_matrix_program;

