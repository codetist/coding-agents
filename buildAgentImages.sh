#!/bin/bash
set -euo pipefail

npm_version() {
    podman run --rm \
        --entrypoint npm localhost/dev-base:latest \
        view "$1" version
}

BUILD_ARGS=()

case "${1:-}" in
    --force)
        BUILD_ARGS+=(--no-cache)
        echo "Forcing rebuild of all images"
        ;;
    "")
        ;;
    *)
        echo "Usage: $0 [--force]" >&2
        exit 1
        ;;
esac

#
# Build Dev image
#
podman build ${BUILD_ARGS[@]+"${BUILD_ARGS[@]}"} -t dev-base:latest ./podman/base

#
# Build Pi Coding Agent image
#
PI_VERSION=$(npm_version @earendil-works/pi-coding-agent)
echo "Building Pi Coding Agent ${PI_VERSION}"

podman build ${BUILD_ARGS[@]+"${BUILD_ARGS[@]}"} \
    --build-arg PI_VERSION="${PI_VERSION}" \
    -t pi-agent:latest ./podman/agents/pi

#
# Build OpenCode image
#
OPENCODE_VERSION=$(npm_version @opencode/cli)

echo "Building OpenCode Agent ${OPENCODE_VERSION}"

podman build ${BUILD_ARGS[@]+"${BUILD_ARGS[@]}"} \
    --build-arg OPENCODE_VERSION="${OPENCODE_VERSION}" \
    -t opencode-agent:latest ./podman/agents/opencode

#
# Cleanup
#
echo "Removing dangling dev-agent images"

podman image prune -f \
    --filter "label=local.project=dev-agents"
exit 0