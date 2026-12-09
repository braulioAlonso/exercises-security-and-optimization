#!/bin/sh

if [ "$#" -ne 2 ]; then
    echo "Uso: ./builder.sh <repositorio-github> <imagen-docker>"
    exit 1
fi

set -e

GITHUB_REPO="$1"
DOCKERHUB_REPO="$2"

TEMP_DIR=$(mktemp -d)

trap 'rm -rf "$TEMP_DIR"' EXIT

git clone "https://github.com/$GITHUB_REPO" "$TEMP_DIR"

cd "$TEMP_DIR"

docker build -t "$DOCKERHUB_REPO" .

docker push "$DOCKERHUB_REPO"

echo "Imagen publicada correctamente: $DOCKERHUB_REPO"
