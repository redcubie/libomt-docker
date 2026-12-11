#!/bin/bash

DOCKER_NAME="libomt"
DOCKER_TAG="latest"

container_id=$(docker create ${DOCKER_NAME}:${DOCKER_TAG} --entrypoint /)

docker cp $container_id:/out ./

docker rm $container_id
