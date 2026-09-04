#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAND_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"
DEPLOY_DIR="${STAND_DIR}/greenplum/deploy"
LOG_DIR="${DEPLOY_DIR}/logs"
MANIFEST="${DEPLOY_DIR}/manifest.json"

usage() {
  echo "Usage: $0 [--dry-run] [--layer L03_tables] [--skip-bootstrap]"
  exit 1
}

DRY_RUN=0
SKIP_BOOTSTRAP=0
ONLY_LAYER=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=1; shift ;;
    --skip-bootstrap) SKIP_BOOTSTRAP=1; shift ;;
    --layer) ONLY_LAYER="${2:-}"; shift 2 ;;
    -h|--help) usage ;;
    *) echo "Unknown arg: $1"; usage ;;
  esac
done

cd "${STAND_DIR}"

if [[ ! -f .env ]]; then
  echo "Missing dev_stand/.env"
  exit 1
fi

# shellcheck disable=SC1091
source .env

mkdir -p "${LOG_DIR}"

run_sql() {
  local label="$1"
  local file="$2"
  local log="${LOG_DIR}/${label}.log"
  echo "==> ${label}: ${file}"
  if [[ "${DRY_RUN}" -eq 1 ]]; then
    echo "    (dry-run)"
    return 0
  fi
  if [[ ! -f "${file}" ]]; then
    echo "    skip: file not found"
    return 0
  fi
  PGPASSWORD="${GP_PASSWORD}" psql \
    -h 127.0.0.1 \
    -p "${GP_HOST_PORT:-15432}" \
    -U "${GP_USER:-gpadmin}" \
    -d "${GP_DATABASE:-postgres}" \
    -v ON_ERROR_STOP=0 \
    -f "${file}" \
    >"${log}" 2>&1 || true
  local err_count
  err_count="$(grep -cE 'ERROR:|FATAL:' "${log}" || true)"
  echo "    log: ${log} (errors: ${err_count})"
}

bash "${STAND_DIR}/greenplum/scripts/configure_host_access.sh" >/dev/null 2>&1 || true

if [[ "${SKIP_BOOTSTRAP}" -eq 0 && -z "${ONLY_LAYER}" ]]; then
  run_sql "00_schemas" "${DEPLOY_DIR}/00_schemas.sql"
  run_sql "01_types" "${DEPLOY_DIR}/01_types.sql"
  run_sql "02_mpp_stubs" "${DEPLOY_DIR}/02_mpp_stubs.sql"
fi

layers=(
  L01_sequences
  L02_infra_tables
  L03_tables
  L04_views
  L05a_srv_functions
  L05b_stg_functions
  L05c_core_functions
  L06_indexes
)

for layer in "${layers[@]}"; do
  if [[ -n "${ONLY_LAYER}" && "${ONLY_LAYER}" != "${layer}" ]]; then
    continue
  fi
  run_sql "${layer}" "${DEPLOY_DIR}/layers/${layer}.sql"
  if [[ "${layer}" == "L03_tables" && -z "${ONLY_LAYER}" ]]; then
    run_sql "03_aliases" "${DEPLOY_DIR}/03_aliases.sql"
  fi
done

if [[ -z "${ONLY_LAYER}" && "${DRY_RUN}" -eq 0 ]]; then
  run_sql "verify_deploy" "${DEPLOY_DIR}/verify_deploy.sql"
fi

if [[ "${DRY_RUN}" -eq 0 ]]; then
  {
    echo ""
    echo "## Last deploy run ($(date -u '+%Y-%m-%d %H:%M UTC'))"
    echo ""
    echo "| Layer | Errors |"
    echo "|-------|-------:|"
    for log in "${LOG_DIR}"/*.log; do
      [[ -f "${log}" ]] || continue
      label="$(basename "${log}" .log)"
      err_count="$(grep -cE 'ERROR:|FATAL:' "${log}" 2>/dev/null || echo 0)"
      echo "| ${label} | ${err_count} |"
    done
    echo ""
  } >> "${DEPLOY_DIR}/deploy_report.md"
fi

if [[ -f "${MANIFEST}" ]]; then
  echo "manifest: ${MANIFEST}"
fi
echo "deploy finished (resilient mode, see ${LOG_DIR}/)"
