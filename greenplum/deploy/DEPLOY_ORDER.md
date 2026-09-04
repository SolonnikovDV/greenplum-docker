# DEPLOY_ORDER

Topological deploy order for `dev_stand/deploy.sql` on Greenplum dev_stand.

## Schemas (Layer 0)

| Schema | Role |
|--------|------|
| `s_grnplm_vd_rozn_ss_core` | Core tables, functions, sequences, views |
| `s_grnplm_vd_rozn_ss_stg` | Staging tables, views, ETL functions |
| `s_grnplm_vd_rozn_ss_exchange` | Exchange tables + views |
| `s_grnplm_vd_rozn_ss_reports` | Report views |
| `s_grnplm_vd_rozn_ss_core_dm` | DM views |
| `s_grnplm_vd_rozn_ss_external_dm` | External DM (DROP only in bundle) |

Upstream MPP/UDL schemas are stubbed in `02_mpp_stubs.sql`.

## Types (Layer 0b)

| Type | Purpose |
|------|---------|
| `tp_log_entry` | Single log event in ETL composite log |
| `tp_log_instance` | Run context + `tp_log_entry[]` for `srv_*` logging |
| `tp_parent_static` | Parent-feature static info array element |

## Layers (run in sequence)

1. `00_schemas.sql`
2. `01_types.sql` (tp_log_entry, tp_log_instance, tp_parent_static)
3. `02_mpp_stubs.sql` (+ internal ext_* stubs)
4. `layers/L01_sequences.sql` (6 objects)
5. `layers/L02_infra_tables.sql` (15 objects)
6. `layers/L03_tables.sql` (380 objects)
7. `03_aliases.sql` (dm_clnt_marker alias)
8. `layers/L04_views.sql` (213 objects)
9. `layers/L05a_srv_functions.sql` (31 objects)
10. `layers/L05b_stg_functions.sql` (257 objects)
11. `layers/L05c_core_functions.sql` (124 objects)
12. `layers/L06_indexes.sql` (0 objects)
13. `verify_deploy.sql`

## Dependency graph (high level)

```mermaid
flowchart TB
  schemas[00_schemas]
  types[01_types]
  stubs[02_mpp_stubs]
  seq[L01_sequences]
  infra[L02_infra_tables]
  tables[L03_tables]
  views[L04_views]
  srvFn[L05a_srv_functions]
  stgFn[L05b_stg_functions]
  coreFn[L05c_core_functions]
  idx[L06_indexes]
  schemas --> types --> stubs --> seq --> infra --> tables --> views
  views --> srvFn --> stgFn --> coreFn --> idx
```

## Object categories

| Layer | Types |
|-------|-------|
| L01 | SEQUENCE |
| L02 | infra TABLE (srv_*, t_dq_*, ref_pipeline) |
| L03 | TABLE |
| L04 | VIEW |
| L05a | srv/proc infrastructure FUNCTION |
| L05b | stg ETL FUNCTION |
| L05c | core business FUNCTION |
| L06 | INDEX |

## Key dependencies

- `srv_create_log` → `srv_add_log_entry` → `srv_save_log` (infrastructure chain)
- `sp_build_*` → `sp_fill_*` → `sp_prep_*` (ETL orchestration)
- Views in `core_dm` / `reports` depend on core/stg tables
- `ref_pipeline_procedures` (inline in `etl_log_check.sql`) deployed in L02 before pipeline functions

## Run

```bash
cd dev_stand
python3 greenplum/deploy/split_deploy.py
bash greenplum/scripts/deploy.sh
```
