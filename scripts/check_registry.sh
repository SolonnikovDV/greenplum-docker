#!/usr/bin/env bash
set -euo pipefail

echo "=== Host connectivity (curl) ==="
for url in \
  "https://registry-1.docker.io/v2/" \
  "https://ghcr.io/v2/" \
  "https://github.com"
do
  if curl -sS -o /dev/null -w "%{http_code}" --connect-timeout 8 --max-time 15 "${url}" >/tmp/check_code 2>/tmp/check_err; then
    echo "OK  ${url} (HTTP $(cat /tmp/check_code))"
  else
    echo "FAIL ${url}"
    sed 's/^/      /' /tmp/check_err || true
  fi
done

echo
echo "=== Docker daemon ==="
if ! docker info >/dev/null 2>&1; then
  echo "Docker daemon not running"
  exit 1
fi
docker info 2>/dev/null | sed -n '1,8p'

echo
echo "=== Local Greenplum images ==="
found=0
while IFS= read -r line; do
  case "${line}" in
    *greenplum*|*gpdb*|*woblerr*|*ionxwood*)
      echo "${line}"
      found=1
      ;;
  esac
done < <(docker images --format '{{.Repository}}:{{.Tag}}' 2>/dev/null || true)
if [[ "${found}" -eq 0 ]]; then
  echo "(none)"
fi

echo
echo "=== Quick test pull (5s timeout) ==="
if docker pull --quiet hello-world:latest 2>/tmp/pull_err; then
  echo "OK  docker pull hello-world:latest"
else
  echo "FAIL docker pull (any registry unreachable from Docker)"
  sed 's/^/      /' /tmp/pull_err || true
  echo
  echo "If curl OK but docker pull FAIL → fix Docker Desktop network/proxy/DNS."
  echo "Workaround: offline load — see dev_stand/README.md#offline-image-load"
fi
