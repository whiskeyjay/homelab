#!/bin/bash

set -e

BUILDER=whmcsvr-builder

# Use BuildKit's bundled QEMU for cross-platform build steps.
if ! docker buildx inspect "$BUILDER" >/dev/null 2>&1; then
    docker buildx create --name "$BUILDER" --driver docker-container
fi
trap 'docker buildx rm "$BUILDER"' EXIT

docker login -u whiskeyjay
docker buildx build --builder "$BUILDER" -t whiskeyjay/whmcsvr:latest -t whiskeyjay/whmcsvr:v26.4.1 --platform linux/amd64,linux/arm64 . --push
