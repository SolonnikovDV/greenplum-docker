#!/usr/bin/env bash
# Build local Greenplum 6.25.3 image from woblerr/docker-greenplum (PG 9.4.26).
# Requires Docker Hub access for ubuntu:22.04 base image.
set -euo pipefail

TAG="${1:-6.25.3}"
IMAGE_LOCAL="gp-dq-greenplum:${TAG}"
IMAGE_BUILT="greenplum:${TAG}-ubuntu22.04"
BUILD_DIR="${BUILD_DIR:-/tmp/docker-greenplum-build}"
UBUNTU_IMAGE="${UBUNTU_IMAGE:-ubuntu:22.04}"

echo "==> GP ${TAG} local build (needs Docker Hub for ${UBUNTU_IMAGE})"

if ! docker image inspect "${UBUNTU_IMAGE}" >/dev/null 2>&1; then
  echo "Pulling base image ${UBUNTU_IMAGE}..."
  if ! docker pull "${UBUNTU_IMAGE}"; then
    cat <<EOF

ERROR: cannot pull ${UBUNTU_IMAGE} from Docker Hub (network/registry).

This is NOT a Greenplum bug — Docker daemon has no access to registry-1.docker.io.
Same issue as TLS handshake timeout in README troubleshooting.

Workarounds:
  1) Use prebuilt image (same PG 9.4.26 engine):
       GREENPLUM_IMAGE=ghcr.io/woblerr/greenplum:6.27.1
  2) Fix Docker network: restart Docker Desktop, toggle VPN, set DNS 8.8.8.8
  3) On another machine: docker pull ubuntu:22.04 && docker save ... | docker load
  4) bash scripts/check_registry.sh

Skip local 6.25.3 build until ubuntu:22.04 is available locally.
EOF
    exit 1
  fi
else
  echo "Base image ${UBUNTU_IMAGE} already present."
fi

if [[ ! -d "${BUILD_DIR}/.git" ]]; then
  git clone --depth 1 https://github.com/woblerr/docker-greenplum.git "${BUILD_DIR}"
fi

cd "${BUILD_DIR}"
make build_gpdb_6_ubuntu TAG_GPDB_6="${TAG}"
docker tag "${IMAGE_BUILT}" "${IMAGE_LOCAL}"

echo ""
echo "Built ${IMAGE_LOCAL} (from ${IMAGE_BUILT})"
echo "In dev_stand/.env set:"
echo "  GREENPLUM_IMAGE=${IMAGE_LOCAL}"
echo "  GREENPLUM_DATABASE_NAME=gp_dq"
echo "  GP_DATABASE=gp_dq"
echo "Then: bash scripts/bootstrap.sh --defaults"
