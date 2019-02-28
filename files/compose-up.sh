#!/bin/bash

export HOST_LOG_DIR=${IDPORT_LOG_DIR}
export DOCKER_HOME=/opt/docker
export COMPOSE_HOME=${DOCKER_HOME}/compose
export CONTAINER_LOG_DIR=${DOCKER_HOME}/log
${DOCKER_HOME}/docker-host-perms.sh

FILE=${COMPOSE_HOME}/docker-compose.yml
export GID=$(getent group idport_logs | cut -d: -f3)

docker-compose --project-name idport -f $FILE up -d