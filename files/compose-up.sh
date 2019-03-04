#!/bin/bash

if [[ "$1" == "-h" ]]; then
  echo -e "${YELLOW}Usage:${NC}"
  echo "`basename $0`"
  echo "`basename $0` /opt/idport /var/log/idport"
  echo "`basename $0` /opt/idport /var/log/idport /opt/idport/compose /opt/idport/conf /opt/idport/db-data"
  echo -e "${YELLOW}Parameters:${NC}:"
  echo "1: installation home"
  echo "2: log directory"
  echo "3: compose home"
  echo "4: configuration directory"
  echo "5: database data files"
  exit 0
fi

export IDPORT_HOME=${1:-/opt/idport}          # change also in idport-mkdir-wget.sh
export HOST_LOG_DIR=${2:-/var/log/idport}     # change also in idport-mkdir-wget.sh
export COMPOSE_HOME=${3:-${IDPORT_HOME}/compose} # change also in idport-mkdir-wget.sh
export IDPORT_CONF_DIR=${4:-${IDPORT_HOME}/conf} # change also in idport-mkdir-wget.sh
export HOST_DB_DATA=${5:-${IDPORT_HOME}/db-data} # change also in idport-mkdir-wget.sh

export CONTAINER_LOG_DIR=/home/case/log # do not change

${IDPORT_HOME}/docker-host-perms.sh

FILE=${COMPOSE_HOME}/docker-compose.yml
export GID=$(getent group idport_logs | cut -d: -f3)

docker-compose --project-name idport -f $FILE up -d