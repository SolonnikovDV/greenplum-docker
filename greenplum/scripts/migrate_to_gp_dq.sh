#!/usr/bin/env bash
# GP6 forbids UPDATE pg_database. Clone 'postgres' → 'gp_dq' (datistemplate=false) for IDE/JDBC.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAND_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"

cd "${STAND_DIR}"
# shellcheck disable=SC1091
source .env

host="127.0.0.1"
port="${GP_HOST_PORT:-15432}"
user="${GP_USER:-gpadmin}"
src_db="${1:-postgres}"
dst_db="${2:-gp_dq}"
pass="${GP_PASSWORD:-changeme}"

export PGPASSWORD="${pass}"

psql_tpl() {
  psql -h "${host}" -p "${port}" -U "${user}" -d template1 "$@"
}

exists="$(psql_tpl -At -c "SELECT 1 FROM pg_database WHERE datname='${dst_db}'" || true)"

if [[ "${exists}" == "1" ]]; then
  echo "Database '${dst_db}' already exists."
  flag="$(psql_tpl -At -c "SELECT datistemplate FROM pg_database WHERE datname='${dst_db}'")"
  echo "datistemplate=${flag}"
  exit 0
fi

echo "Closing sessions on '${src_db}' (close psql / Database Client first)..."
for attempt in 1 2 3 4 5 6 7 8 9 10; do
  psql_tpl -v ON_ERROR_STOP=1 -c \
    "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = '${src_db}' AND pid <> pg_backend_pid();" \
    >/dev/null 2>&1 || true
  active="$(psql_tpl -At -c \
    "SELECT count(*) FROM pg_stat_activity WHERE datname = '${src_db}' AND pid <> pg_backend_pid();")"
  if [[ "${active}" == "0" ]]; then
    break
  fi
  echo "  attempt ${attempt}: ${active} session(s) still on '${src_db}'"
  sleep 2
done

active="$(psql_tpl -At -c \
  "SELECT count(*) FROM pg_stat_activity WHERE datname = '${src_db}' AND pid <> pg_backend_pid();")"
if [[ "${active}" != "0" ]]; then
  echo "ERROR: ${active} session(s) still use '${src_db}'."
  echo "Close all psql terminals and Database Client connections, then re-run:"
  echo "  bash greenplum/scripts/migrate_to_gp_dq.sh"
  psql_tpl -c \
    "SELECT pid, usename, application_name, client_addr, state FROM pg_stat_activity WHERE datname = '${src_db}';"
  exit 1
fi

echo "Cloning '${src_db}' → '${dst_db}' (may take 1–3 min)..."
psql_tpl -v ON_ERROR_STOP=1 -c \
  "CREATE DATABASE ${dst_db} WITH TEMPLATE ${src_db} OWNER ${user};"

flag="$(psql_tpl -At -c "SELECT datistemplate FROM pg_database WHERE datname='${dst_db}'")"
echo "Created '${dst_db}' (datistemplate=${flag})"
echo "Update dev_stand/.env:"
echo "  GP_DATABASE=${dst_db}"
echo "  GREENPLUM_DATABASE_NAME=${dst_db}"
echo "JDBC URL: jdbc:postgresql://127.0.0.1:${port}/${dst_db}"
