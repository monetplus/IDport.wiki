#!/bin/bash

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

GROUP=idport_logs
GID=23456
echo -n "Adding group $GROUP ... "
if [ $(getent group $GROUP) ]; then
  echo -e "${GREEN}OK${NC} - group already exists."
else
  while [ $(getent group $GID) ]; do
	GID=$[$GID+1]
  done
  if groupadd -g $GID $GROUP ; then
    echo -e "${GREEN}OK${NC} - group added."
  else
    echo -e "${RED}FAIL${NC}"
  fi
fi
LOG_DIR=${HOST_LOG_DIR}
echo "Changing permissions on logging directory: $LOG_DIR"
if chown -R :$GROUP $LOG_DIR && chmod g+s $LOG_DIR && setfacl -m "d:u::rwx,d:g::rwx,d:o:---,u::rwx,g::rwx,o:---" $LOG_DIR ; then
  echo -e "${GREEN}OK${NC} - permissions set."
else
  echo -e "${RED}FAIL${NC}"
fi

