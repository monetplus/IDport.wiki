#### Variables used in the text
| Variable | Description | Example |
|:-| :-| :-|
| ${COMPOSE_HOME} | Directory with configuration file for docker-compose | `/home/docker/compose` |
| ${DISTRO} | Linux distribution: debian / ubuntu | debian |

## Docker

### Docker installation on CentOS 7:

* [Instructions on the official site](https://docs.docker.com/install/linux/docker-ce/centos/)
* Used commands:
```
### Remove old versions
$ sudo yum remove docker \
docker-client \
docker-client-latest \
docker-common \
docker-latest \
docker-latest-logrotate \
docker-logrotate \
docker-selinux \
docker-engine-selinux \
docker-engine

### Install required tools
$ sudo yum install -y yum-utils \
device-mapper-persistent-data \
lvm2 \
http://mirror.centos.org/centos/7/extras/x86_64/Packages/container-selinux-2.66-1.el7.noarch.rpm

### Add official repository
$ sudo yum-config-manager \
--add-repo \
https://download.docker.com/linux/centos/docker-ce.repo

### Install Docker
$ sudo yum install -y docker-ce

### Run Docker deamon
$ sudo systemctl start docker

### Test installation
$ docker -v

### (Optional) Run Docker after start
$ sudo systemctl enable docker
```

### Installation of docker-compose on CentOS 7
* [Instructions on the official site](https://docs.docker.com/compose/install/)
* Used commands:
```
### Download Docker Compose
$ sudo curl -L https://github.com/docker/compose/releases/download/1.21.2/docker-compose-$(uname -s)-$(uname -m) -o /usr/local/bin/docker-compose

### Allow executing
$ sudo chmod +x /usr/local/bin/docker-compose

### Verify installation
$ docker-compose -version
```

### Docker installation on Debian/Ubuntu distro

* Used commands:
```
### Remove old versions
$ sudo apt-get remove docker docker-engine docker.io

### Install Docker using repos.
$ sudo apt-get update
$ sudo apt-get install \
     apt-transport-https \
     ca-certificates \
     curl \
     gnupg2 \
     software-properties-common
$ curl -fsSL https://download.docker.com/linux/{distro}/gpg | sudo apt-key add -
$ sudo add-apt-repository \
   "deb [arch=amd64] https://download.docker.com/linux/distro \
   $(lsb_release -cs) \
   stable"
{ 
Special on debian wheezy:
Comment out this line in /etc/apt/sources.list
	deb-src [arch=amd64] https://download.docker.com/linux/debian wheezy stable
}
$ sudo apt-get update
$ sudo apt-get install docker-ce

### Install docker-compose:
$ sudo rm /usr/local/bin/docker-compose
$ curl -L https://github.com/docker/compose/releases/download/1.11.1/docker-compose-`uname -s`-`uname -m` > /usr/local/bin/docker-compose
$ chmod +x /usr/local/bin/docker-compose
$ sudo ln -sf /usr/local/bin/docker-compose /usr/bin/docker-compose
```

### IDPORT startup
You need to create file docker-compose.yml in ${COMPOSE_HOME} directory with following content:
```
version: '3'
services:
    iapi-ms:
        image: 172.27.185.100:8083/idport-app-iapi-ms
        ports:
          - "8081:8080"
        depends_on:
          - casedb
          - iam
          - hz
        volumes:
          - /home/docker/log:/opt/jboss/wildfly/standalone/log
          - /home/docker/log:/home/case/log
        environment:
          - "IDPORT_DB_ADDRESS=casedb"
          - "IAM_ADDRESS=iam"
          - "HZ_ADDRESS=hz"
          - "CORE_ADDRESS=core"
          - "CORS_ALLOWED_ORIGINS=*"

    core:
        image: 172.27.185.100:8083/idport-app-core
        volumes:
          - /home/docker/log:/srv/log/deva/idport/casecore/
        environment:
          - "IDPORT_DB_ADDRESS=casedb"

    fg:
        image: 172.27.185.100:8083/idport-app-fg
        ports:
          - "443:8443"
        volumes:
          - /home/docker/log:/home/case/log
        environment:
          - "CASEMS_ADDRESS=http://iapi-ms"

    iam:
        image: 172.27.185.100:8083/idport-app-iam

    hz:
        image: 172.27.185.100:8083/idport-app-hz
        environment:
          - "JAVA_OPTS=-DIDPORT_DB_ADDRESS=casedb -DIDPORT_DB_PORT=1521"
        depends_on:
          - casedb

    pushsrv:
        image: 172.27.185.100:8083/idport-app-pushsrv
        environment:
          - "IDPORT_DB_ADDRESS=casedb"
        depends_on:
          - casedb

    casedb:
        image: 172.27.185.100:8083/idport-db
        healthcheck:
          test: ["CMD", "/usr/sbin/healthcheck.sh"]
          interval: 30s
          retries: 16
    fe:
        image: 172.27.185.100:8083/idport-fe
        ports:
          - "8085:80"
```

You can start IDPORT applications with following command:
```
$ docker-compose --project-name idport -f ${COMPOSE_HOME}/docker-compose.yml up -d
```

#### Docker: Known issues
(does not happen at the moment) The applications start faster than the the database initialisation is finished (faster than SQL scripts which are creating schemas and users, insert data etc.).
Therefore application servers cannot create datasources for applications.
The solution is to restart containers with application servers after the database is ready.

The database is intialized, if there is following row in the database container log:
```
SQL> Disconnected from Oracle Database 11g Express Edition Release 11.2.0.2.0 - 64bit Production
```

You can open logs with following command:
```
docker logs -f idport_casedb_1
```

Yue can restart the application containers with following command:
```
docker restart idport_iapi-ms_1 idport_hz_1 idport_pushsrv_1
```

Problem of https client communicating with http host solved with:
```
$ sudo echo -e '{\n    "insecure-registries": ["172.27.185.100:8083"]\n}' > /etc/docker/daemon.json
```
