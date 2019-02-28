#!/bin/bash

export HOST_LOG_DIR=${IDPORT_LOG_DIR}
export CONTAINER_LOG_DIR=/home/case/log
${COMPOSE_HOME}/docker-host-perms.sh

FILE=${COMPOSE_HOME}/docker-compose.yml
export GID=$(getent group idport_logs | cut -d: -f3)

docker-compose --project-name idport -f $FILE up -d