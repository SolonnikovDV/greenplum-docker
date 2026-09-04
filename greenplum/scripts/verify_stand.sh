#!/usr/bin/env bash
# Verify Greenplum stand: version, catalog flags, deployed schemas.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAND_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"

cd "${STAND_DIR}"
# shellcheck disable=SC1091
source .env

host="127.0.0.1"
port="${GP_HOST_PORT:-15432}"
user="${GP_USER:-gpadmin}"
db="${GP_DATABASE:-postgres}"
pass="${GP_PASSWORD:-changeme}"

export PGPASSWORD="${pass}"

echo "==> version"
psql -h "${host}" -p "${port}" -U "${user}" -d "${db}" -At -c "SELECT version();"

echo "==> database catalog (IDE/JDBC visibility)"
psql -h "${host}" -p "${port}" -U "${user}" -d "${db}" -c \
  "SELECT datname, datistemplate, datallowconn FROM pg_database ORDER BY datname;"

echo "==> visible to JDBC (datistemplate = false)"
psql -h "${host}" -p "${port}" -U "${user}" -d "${db}" -At -c \
  "SELECT datname FROM pg_database WHERE datistemplate = false ORDER BY datname;"

echo "==> deployed schemas"
psql -h "${host}" -p "${port}" -U "${user}" -d "${db}" -At -c \
  "SELECT count(*) FROM pg_namespace WHERE nspname LIKE 's_grnplm%';"

echo "==> OK"
