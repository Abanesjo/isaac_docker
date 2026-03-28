#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
IMAGE_NAME="isaac-sim:6.0-dev"
CONTAINER_NAME="isaac-sim"

docker build -t "${IMAGE_NAME}" "${SCRIPT_DIR}"

docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true

mkdir -p ~/docker/isaac-sim

docker create \
    --name "${CONTAINER_NAME}" \
    --network host \
    --gpus all \
    --runtime=nvidia \
    -e DISPLAY="${DISPLAY}" \
    -e NVIDIA_DRIVER_CAPABILITIES=all \
    -e ACCEPT_EULA=Y \
    -e PRIVACY_CONSENT=Y \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v "${HOME}/.Xauthority:/root/.Xauthority:ro" \
    -v /usr/share/vulkan/icd.d/nvidia_icd.json:/etc/vulkan/icd.d/nvidia_icd.json:ro \
    -v ~/docker/isaac-sim:/workspace:rw \
    -v /dev/shm:/dev/shm \
    "${IMAGE_NAME}"

echo "Container '${CONTAINER_NAME}' created."
echo "Start with: ./start_container.sh"
