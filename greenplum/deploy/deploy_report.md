# deploy_report.md

## Summary

- Total objects: **1026**
- External stub schemas: **10**

### By type

| Type | Count |
|------|------:|
| function | 412 |
| sequence | 6 |
| table | 395 |
| view | 213 |

### By schema

| Schema | Count |
|--------|------:|
| s_grnplm_vd_rozn_ss_core | 285 |
| s_grnplm_vd_rozn_ss_core_dm | 16 |
| s_grnplm_vd_rozn_ss_exchange | 44 |
| s_grnplm_vd_rozn_ss_reports | 30 |
| s_grnplm_vd_rozn_ss_stg | 651 |

### Layers

| Layer | Count |
|-------|------:|
| L01_sequences | 6 |
| L02_infra_tables | 15 |
| L03_tables | 380 |
| L04_views | 213 |
| L05a_srv_functions | 31 |
| L05b_stg_functions | 257 |
| L05c_core_functions | 124 |

### External dependencies (stubbed)

- `s_grnplm_ld_rozn_electron_aaas_dm`: lnk_epkid2epkid_fin
- `s_grnplm_vd_rozn_mpp_aaas_vd`: dim_ecosys_client_agg_day
- `s_grnplm_vd_rozn_mpp_daas_bf_vd`: v_ref_geostr_xmap_freeze_daily_uq
- `s_grnplm_vd_rozn_mpp_daas_hdp_vd`: cod_dep_agrmnt, cod_dep_agrmnt_full, cod_dep_agrmnt_txn_det, dep_agrmnt_state, dep_agrmnt_txn_det, dm_card_merchants, ft_card_txn_union, ft_client_aggr_mnth, ft_client_mnth_aggr, ft_epk_campaign_daily, ft_sberprime_sberprime, ref_card_mcc, ref_card_mcc_group, ref_card_mcc_subgroup, ref_card_product, ref_card_txn_type, scd_card_agrmnt_union, scd_card_card_union
- `s_grnplm_vd_rozn_mpp_daas_ub_vd`: v_agr_bal_prod, v_agr_trade_coa_du_hist, v_agr_trade_coa_pif, v_agr_trade_optn
- `s_grnplm_vd_rozn_ss_core`: ext_transact_credit_main_loaner, ext_vsp_saphr_nrt_data
- `s_grnplm_vd_rozn_ss_nps`: epk_client
- `s_grnplm_vd_rozn_ss_stg`: ext_, ext_agr_trade_coa_du_hist, ext_agr_trade_coa_pif, ext_agr_trade_optn, ext_blago_agr_bal, ext_client_operations, ext_cod, ext_cod13_dep_agrmnt, ext_cod13_dep_agrmnt_txn_det, ext_cod_dep_agrmnt_full, ext_crncy_rate_pprb, ext_custcod_dm_tariff_plan_, ext_custcod_dm_tariff_plan_13, ext_custepk_epkid_2_finalepkid, ext_custom_rozn_autopay_payments, ext_dep_agrmnt_aggr, ext_dep_agrmnt_txn_det_union, ext_ft_acct_state_daily, ext_ft_client_aggr_mnth, ext_introd_orders_releases1 (+121 more)
- `s_grnplm_vd_rozn_ss_udlprod`: svd_cxanalitics_kpe, svd_pens_kod_dict, svd_sberos_mrg, t_rep_ekp_rkicp_tb
- `s_grnplm_vd_rozn_ss_users_temp`: bas_sik_chislennost_pao_view, fos_sberjile, fos_sberjile_max_dt2

## Blockers / notes

- PXF `ext_*` tables are stubbed as empty tables; runtime ETL still needs PXF.
- MPP stubs provide compile-time only, not production data.
- `deploy.sql` original order is unsafe; use layered deploy via `deploy.sh`.
- `CREATE TEMPORARY TABLE` inside function bodies is ignored by the parser.
- Composite types in `01_types.sql`: tp_log_entry, tp_log_instance, tp_parent_static.

## Deploy command

```bash
cd dev_stand
python3 greenplum/deploy/split_deploy.py   # regenerate layers/manifest
bash greenplum/scripts/deploy.sh           # resilient layer deploy
```

Logs: `greenplum/deploy/logs/*.log`

## Last deploy run (2026-07-09 05:36 UTC)

| Layer | Errors |
|-------|-------:|
| 00_schemas | 0
0 |
| 01_types | 0
0 |
| 02_mpp_stubs | 0
0 |
| 03_aliases | 0
0 |
| L01_sequences | 6 |
| L02_infra_tables | 14 |
| L03_tables | 369 |
| L04_views | 17 |
| L05a_srv_functions | 0
0 |
| L05b_stg_functions | 91 |
| L05c_core_functions | 1 |
| L06_indexes | 0
0 |
| verify_deploy | 0
0 |


## Last deploy run (2026-07-09 05:37 UTC)

| Layer | Errors |
|-------|-------:|
| 00_schemas | 0
0 |
| 01_types | 0
0 |
| 02_mpp_stubs | 0
0 |
| 03_aliases | 0
0 |
| L01_sequences | 6 |
| L02_infra_tables | 14 |
| L03_tables | 369 |
| L04_views | 17 |
| L05a_srv_functions | 0
0 |
| L05b_stg_functions | 91 |
| L05c_core_functions | 0
0 |
| L06_indexes | 0
0 |
| verify_deploy | 0
0 |


## Last deploy run (2026-07-09 05:38 UTC)

| Layer | Errors |
|-------|-------:|
| 00_schemas | 0
0 |
| 01_types | 0
0 |
| 02_mpp_stubs | 0
0 |
| 03_aliases | 0
0 |
| L01_sequences | 6 |
| L02_infra_tables | 14 |
| L03_tables | 383 |
| L04_views | 16 |
| L05a_srv_functions | 0
0 |
| L05b_stg_functions | 91 |
| L05c_core_functions | 0
0 |
| L06_indexes | 0
0 |
| verify_deploy | 0
0 |


## Last deploy run (2026-07-09 07:30 UTC)

| Layer | Errors |
|-------|-------:|
| 00_schemas | 0
0 |
| 01_types | 0
0 |
| 02_mpp_stubs | 0
0 |
| 03_aliases | 0
0 |
| L01_sequences | 0
0 |
| L02_infra_tables | 0
0 |
| L03_tables | 0
0 |
| L04_views | 15 |
| L05a_srv_functions | 0
0 |
| L05b_stg_functions | 91 |
| L05c_core_functions | 0
0 |
| L06_indexes | 0
0 |
| verify_deploy | 0
0 |


## Last deploy run (2026-07-09 07:38 UTC)

| Layer | Errors |
|-------|-------:|
| 00_schemas | 0
0 |
| 01_types | 0
0 |
| 02_mpp_stubs | 0
0 |
| 03_aliases | 0
0 |
| L01_sequences | 0
0 |
| L02_infra_tables | 0
0 |
| L03_tables | 0
0 |
| L04_views | 15 |
| L05a_srv_functions | 0
0 |
| L05b_stg_functions | 91 |
| L05c_core_functions | 0
0 |
| L06_indexes | 0
0 |
| verify_deploy | 0
0 |

