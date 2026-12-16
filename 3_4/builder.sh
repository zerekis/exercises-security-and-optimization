#!/bin/sh

set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"
TEMP_DIR=$(mktemp -d)

cleanup() {
  rm -rf "$TEMP_DIR"
}

trap cleanup 0

git clone "https://github.com/${GITHUB_REPO}.git" "$TEMP_DIR/repo"

docker build -t "$DOCKER_IMAGE" "$TEMP_DIR/repo"

printf '%s' "$DOCKER_PWD" | docker login --username "$DOCKER_USER" --password-stdin

docker push "$DOCKER_IMAGE"
