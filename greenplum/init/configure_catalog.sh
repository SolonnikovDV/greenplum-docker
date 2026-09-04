#!/usr/bin/env bash
# Catalog checks for IDE/JDBC (GP6 blocks direct UPDATE on pg_database).
set -euo pipefail

source /usr/local/greenplum-db/greenplum_path.sh

DB="${GREENPLUM_DATABASE_NAME:-${GP_DATABASE:-gp_dq}}"

flag="$(psql -d postgres -At -c "SELECT datistemplate FROM pg_database WHERE datname='${DB}';" 2>/dev/null || echo "?")"

if [[ "${flag}" == "t" ]]; then
  echo "WARN: database '${DB}' has datistemplate=true — JDBC/IDE object tree will be empty."
  echo "      Run on host: bash greenplum/scripts/migrate_to_gp_dq.sh"
  echo "      Or set JDBC dialect to Common (see greenplum/IDE-JDBC.md)."
elif [[ "${flag}" == "f" ]]; then
  echo "catalog OK: '${DB}' visible to IDE (datistemplate=false)"
else
  echo "catalog: database '${DB}' not found (datistemplate=${flag})"
fi
