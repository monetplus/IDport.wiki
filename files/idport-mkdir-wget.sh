#!/usr/bin/env bash

# COLORS
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

export HOST_LOG_DIR=/var/log/idport     # change also in compose-up.sh
export IDPORT_HOME=/opt/idport          # change also in compose-up.sh
export COMPOSE_HOME=${IDPORT_HOME}/compose # change also in compose-up.sh
export IDPORT_CONF_DIR=${IDPORT_HOME}/conf
export HOST_DB_DATA=${IDPORT_HOME}/db-data

export FILES_URL=https://github.com/monetplus/IDport/wiki/files # do not change

echo -e "${GREEN}Creating directory structure...${NC}"

cmd="mkdir -p ${HOST_LOG_DIR}"
echo ${cmd}
`${cmd}`

cmd="mkdir -p ${IDPORT_HOME}"
echo ${cmd}
`${cmd}`

cmd="mkdir -p ${COMPOSE_HOME}"
echo ${cmd}
`${cmd}`

cmd="mkdir -p ${IDPORT_CONF_DIR}/cert"
echo ${cmd}
`${cmd}`

cmd="mkdir -p ${IDPORT_CONF_DIR}/ext"
echo ${cmd}
`${cmd}`

cmd="mkdir -p ${HOST_DB_DATA}"
echo ${cmd}
`${cmd}`

echo -e "${GREEN}Directory structure created${NC}"

echo -e "${GREEN}Downloading required files...${NC}"

cmd="wget ${FILES_URL}/docker-compose.yml -O ${COMPOSE_HOME}/docker-compose.yml"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

cmd="wget ${FILES_URL}/passwords.env -O ${COMPOSE_HOME}/passwords.env"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

cmd="wget ${FILES_URL}/docker-host-perms.sh -O ${IDPORT_HOME}/docker-host-perms.sh && chmod +x ${IDPORT_HOME}/docker-host-perms.sh"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

cmd="wget ${FILES_URL}/compose-up.sh -O ${IDPORT_HOME}/compose-up.sh && chmod +x ${IDPORT_HOME}/compose-up.sh"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

echo -e "${GREEN}Required files downloaded${NC}"

echo -e "Use following command to run idport: ${YELLOW}${IDPORT_HOME}/compose-up.sh${NC}"