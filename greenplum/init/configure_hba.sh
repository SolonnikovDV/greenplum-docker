#!/usr/bin/env bash
# Allow psql from Docker host (e.g. 172.18.0.1) — idempotent.
set -euo pipefail

source /usr/local/greenplum-db/greenplum_path.sh
: "${MASTER_DATA_DIRECTORY:=/data/master/gpseg-1}"

hba="${MASTER_DATA_DIRECTORY}/pg_hba.conf"
marker="# dev_stand: allow host connections"

if [[ ! -f "${hba}" ]]; then
  echo "pg_hba.conf not found: ${hba}" >&2
  exit 1
fi

if ! grep -qF "${marker}" "${hba}"; then
  cat >>"${hba}" <<'EOF'
# dev_stand: allow host connections
host    all    all    172.16.0.0/12     md5
host    all    all    192.168.0.0/16    md5
host    all    all    127.0.0.1/32      md5
host    all    all    ::1/128           md5
EOF
  gpstop -u
  echo "pg_hba.conf updated (dev_stand host access)"
fi

if [[ -n "${GREENPLUM_PASSWORD:-}" ]]; then
  role="${GREENPLUM_USER:-${GP_USER:-gpadmin}}"
  escaped="${GREENPLUM_PASSWORD//\'/\'\'}"
  psql -d postgres -v ON_ERROR_STOP=1 -c "alter role ${role} password '${escaped}';"
  echo "${role} password synced with GREENPLUM_PASSWORD"
fi
