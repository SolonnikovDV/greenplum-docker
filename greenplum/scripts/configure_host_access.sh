#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAND_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"

cd "${STAND_DIR}"

if [[ ! -f .env ]]; then
  echo "Missing .env"
  exit 1
fi

# shellcheck disable=SC1091
source "${STAND_DIR}/.env"

container="${GP_CONTAINER_NAME:-dev_stand_greenplum}"
user="${GP_USER:-gpadmin}"

if [[ "$(docker inspect -f '{{.State.Running}}' "${container}" 2>/dev/null || echo false)" != "true" ]]; then
  echo "${container} is not running"
  exit 1
fi

docker exec -i -u "${user}" "${container}" bash -lc "bash -s" < "${SCRIPT_DIR}/../init/configure_hba.sh"
docker exec -i -u "${user}" "${container}" bash -lc "bash -s" < "${SCRIPT_DIR}/../init/configure_catalog.sh"

port="${GP_HOST_PORT:-15432}"
db="${GP_DATABASE:-postgres}"
pass="${GP_PASSWORD:-changeme}"

if PGPASSWORD="${pass}" psql -h 127.0.0.1 -p "${port}" -U "${user}" -d "${db}" -At -c "select 1" 2>/dev/null | grep -q 1; then
  echo "host access OK: ${user}@127.0.0.1:${port}/${db}"
else
  echo "host access check failed — try: PGPASSWORD=<GP_PASSWORD> psql -h 127.0.0.1 -p ${port} -U ${user} -d ${db}"
  exit 1
fi
