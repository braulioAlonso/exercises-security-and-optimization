#!/bin/sh

set -e

if [ "$#" -ne 2 ]; then
    echo "Uso: ./builder.sh <repositorio-github> <imagen-docker>"
    exit 1
fi

GITHUB_REPO="$1"
DOCKERHUB_REPO="$2"

# Validar las variables de entorno
if [ -z "$DOCKER_USER" ] || [ -z "$DOCKER_PWD" ]; then
    echo "Error: debe definir DOCKER_USER y DOCKER_PWD."
    exit 1
fi

# Crear directorio temporal
TEMP_DIR=$(mktemp -d)

trap 'rm -rf "$TEMP_DIR"' EXIT

# Clonar repositorio
git clone "https://github.com/$GITHUB_REPO" "$TEMP_DIR"

cd "$TEMP_DIR"

# Construir imagen Docker
docker build -t "$DOCKERHUB_REPO" .

# Iniciar sesión utilizando las variables de entorno
printf '%s\n' "$DOCKER_PWD" | docker login \
    --username "$DOCKER_USER" --password-stdin

# Publicar imagen en Docker Hub
docker push "$DOCKERHUB_REPO"

echo "Imagen publicada correctamente: $DOCKERHUB_REPO"