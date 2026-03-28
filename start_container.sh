#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="isaac-sim"

xhost +local:docker 2>/dev/null || true

docker start "${CONTAINER_NAME}"

echo "Container '${CONTAINER_NAME}' started."
echo "Enter with: docker exec -it ${CONTAINER_NAME} bash"
