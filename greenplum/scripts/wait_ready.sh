#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAND_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"
TIMEOUT_SEC="${GP_READY_TIMEOUT_SEC:-600}"
INTERVAL_SEC=5
REPORT_SEC=30

cd "${STAND_DIR}"

if [[ ! -f .env ]]; then
  echo "Missing .env"
  exit 1
fi

# shellcheck disable=SC1091
source .env

container="${GP_CONTAINER_NAME:-dev_stand_greenplum}"
user="${GP_USER:-gpadmin}"

deadline=$((SECONDS + TIMEOUT_SEC))
last_health=""
last_report=-999

echo "Waiting for ${container} (timeout ${TIMEOUT_SEC}s)..."
echo "Docker Started ≠ Greenplum готов: init идёт минуты, health=starting в это время нормален."

while (( SECONDS < deadline )); do
  health="$(docker inspect --format='{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "${container}" 2>/dev/null || echo missing)"

  if [[ "${health}" == "healthy" ]]; then
    echo "${container} is healthy"
    exit 0
  fi

  if docker exec -u "${user}" "${container}" bash -lc \
    "source /usr/local/greenplum-db/greenplum_path.sh && psql -d ${GP_DATABASE:-postgres} -At -c 'select 1'" 2>/dev/null | grep -q 1; then
    echo "${container} accepts connections"
    exit 0
  fi

  if [[ "${health}" != "${last_health}" ]] || (( SECONDS - last_report >= REPORT_SEC )); then
    echo "  status: health=${health} (ещё ждём готовности GP, не лог контейнера)"
    last_health="${health}"
    last_report="${SECONDS}"
  fi
  sleep "${INTERVAL_SEC}"
done

echo "Timeout waiting for ${container}"
docker inspect --format 'status={{.State.Status}} health={{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "${container}" 2>/dev/null || true
docker logs --tail=80 "${container}" || true
exit 1
