#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAND_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"
SMOKE_SQL="${SCRIPT_DIR}/../init/smoke_gp_syntax.sql"

cd "${STAND_DIR}"

if [[ ! -f .env ]]; then
  echo "Missing .env — copy from .env.example"
  exit 1
fi

# shellcheck disable=SC1091
source .env

container="${GP_CONTAINER_NAME:-dev_stand_greenplum}"
user="${GP_USER:-gpadmin}"

bash "${SCRIPT_DIR}/wait_ready.sh"

echo "Running GP syntax smoke..."

docker exec -i -u "${user}" "${container}" bash -lc \
  "source /usr/local/greenplum-db/greenplum_path.sh && psql -d ${GP_DATABASE:-postgres} -v ON_ERROR_STOP=1" \
  < "${SMOKE_SQL}"

version_line="$(docker exec -u "${user}" "${container}" bash -lc \
  "source /usr/local/greenplum-db/greenplum_path.sh && psql -d ${GP_DATABASE:-postgres} -At -c \"select version();\"" \
  | tr -d '\r')"

if [[ "${version_line}" != *"Greenplum Database"* ]]; then
  echo "Expected Greenplum Database in version(), got:"
  echo "${version_line}"
  exit 1
fi

echo "smoke: pass (${version_line})"
