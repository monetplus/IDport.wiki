#!/usr/bin/env bash

# COLORS
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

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

export IDPORT_HOME=${1:-/opt/idport}          # change also in compose-up.sh or start-idport script
export HOST_LOG_DIR=${2:-/var/log/idport}     # change also in compose-up.sh or start-idport script
export COMPOSE_HOME=${3:-${IDPORT_HOME}/compose} # change also in compose-up.sh or start-idport script
export IDPORT_CONF_DIR=${4:-${IDPORT_HOME}/conf} # change also in compose-up.sh or start-idport script
export HOST_DB_DATA=${5:-${IDPORT_HOME}/db-data} # change also in compose-up.sh or start-idport script

export FILES_URL=https://github.com/monetplus/IDport/wiki/files # do not change
export USER_SCRIPTS_HOME=/usr/local/bin # do not change
START_COMMAND=start-idport          # do not change
STOP_COMMAND=stop-idport            # do not change
CERT_DIR=${IDPORT_CONF_DIR}/cert    # do not change

echo -e "${GREEN}Removing old idport images...${NC}"

cmd="docker rmi -f $(docker images --format '{{.Repository}}:{{.Tag}}' | grep 'idport')"
echo "  ${cmd}"
`${cmd}`

echo -e "${GREEN}Old images removed${NC}"

echo -e "${GREEN}Removing content from used directories...${NC}"

cmd="rm -rf ${IDPORT_HOME}"
echo ${cmd}
`${cmd}`

cmd="rm -rf ${HOST_LOG_DIR}"
echo ${cmd}
`${cmd}`

cmd="rm -rf ${COMPOSE_HOME}"
echo ${cmd}
`${cmd}`

cmd="rm -rf ${IDPORT_CONF_DIR}/cert"
echo ${cmd}
`${cmd}`

cmd="rm -rf ${IDPORT_CONF_DIR}/ext"
echo ${cmd}
`${cmd}`

cmd="rm -rf ${HOST_DB_DATA}"
echo ${cmd}
`${cmd}`

echo -e "${GREEN}Content removed${NC}"

echo -e "${GREEN}Creating directory structure...${NC}"

cmd="mkdir -p ${IDPORT_HOME}"
echo ${cmd}
`${cmd}`

cmd="mkdir -p ${HOST_LOG_DIR}"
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

cmd="wget ${FILES_URL}/docker-host-perms.sh -O ${IDPORT_HOME}/docker-host-perms.sh"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

cmd="chmod +x ${IDPORT_HOME}/docker-host-perms.sh"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

cmd="wget ${FILES_URL}/compose-up.sh -O ${IDPORT_HOME}/compose-up.sh"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

cmd="chmod +x ${IDPORT_HOME}/compose-up.sh"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

echo -e "${GREEN}Required files downloaded${NC}"

echo -e "${GREEN}Creating start / stop scripts...${NC}"

START_SCRIPT=${IDPORT_HOME}/${START_COMMAND}.sh
STOP_SCRIPT=${IDPORT_HOME}/${STOP_COMMAND}.sh

START_SCRIPT_LINK=${USER_SCRIPTS_HOME}/${START_COMMAND}
STOP_SCRIPT_LINK=${USER_SCRIPTS_HOME}/${STOP_COMMAND}

rm -f ${START_SCRIPT_LINK}
cat > ${START_SCRIPT} << EOL
#!/usr/bin/env bash

${IDPORT_HOME}/compose-up.sh ${IDPORT_HOME} ${HOST_LOG_DIR} ${COMPOSE_HOME} ${IDPORT_CONF_DIR} ${HOST_DB_DATA}
EOL

cmd="chmod +x ${START_SCRIPT}"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

cmd="ln -s ${START_SCRIPT} ${START_SCRIPT_LINK}"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

rm -f ${STOP_SCRIPT_LINK}
cat > ${STOP_SCRIPT} << EOL
#!/usr/bin/env bash

docker-compose --project-name idport -f ${COMPOSE_HOME}/docker-compose.yml down
EOL

cmd="chmod +x ${STOP_SCRIPT}"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

cmd="ln -s ${STOP_SCRIPT} ${STOP_SCRIPT_LINK}"
echo -e "${YELLOW}${cmd}${NC}"
`${cmd}`

echo -e "${GREEN}Scripts created${NC}"

echo -e "${GREEN}Generating self-signed certificate...${NC}"
openssl req -x509 -newkey rsa:4096 -keyout ${CERT_DIR}/cert.key -out ${CERT_DIR}/cert.pem -days 365 -nodes -subj "/C=CZ/CN=localhost"
echo -e "${GREEN}Self-signed certificate generated. ${RED}Replace the certificate located at ${CERT_DIR} for production use!${NC}"

echo -e "Use following command to run idport:  ${YELLOW}${START_COMMAND}${NC} (as root)"
echo -e "Use following command to stop idport: ${YELLOW}${STOP_COMMAND}${NC} (as root)"

echo ""
echo -e "${YELLOW}Note:${NC} On a slow machines there is a chance that DB initialization takes too much time and other applications will give up creating datasources."
echo -e "To verify that IDPORT started successfully run ${YELLOW}docker logs -f idport_casedb_1${NC} and wait for following lines to appear:"
echo '#########################
DATABASE IS READY TO USE!
#########################'
echo "After that you can restart all applications requiring a database connection with following command:"
echo -e "${YELLOW}docker restart docker restart idport_hz_1 idport_iapi_1 idport_casems_1 idport_pushsrv_1 idport_apache_1 idport_core_1${NC}"