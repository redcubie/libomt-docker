#!/bin/bash

DOCKER_NAME="libomt-build"
DOCKER_TAG="latest"

docker buildx build . --tag ${DOCKER_NAME}:${DOCKER_TAG}
echo "Building done"

NAME2="libomt"
docker buildx build . --file=Dockerfile.data --tag ${NAME2}:${DOCKER_TAG}
echo "Data dockerimage \"${NAME2}:${DOCKER_TAG}\" created"
