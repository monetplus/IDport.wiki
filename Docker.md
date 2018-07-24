#### Proměnné v textu
| Proměnná | Popis | Příklad |
|:-| :-| :-|
| ${COMPOSE_HOME} | Adresář, ve kterém bude soubor s konfigurací pro docker-compose | `/home/docker/compose` |
| ${DISTRO} | Distribuce linuxu: debian / ubuntu | debian |

## Docker

### Instalace Docker na CentOS 7:

* [Postup na oficiálních stránkách](https://docs.docker.com/install/linux/docker-ce/centos/)
* Použité příkazy:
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
lvm2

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

### Instalace docker-compose na CentOS 7
* [Postup na oficiálních stránkách](https://docs.docker.com/compose/install/)
* Použité příkazy:
```
### Download Docker Compose
$ sudo curl -L https://github.com/docker/compose/releases/download/1.21.2/docker-compose-$(uname -s)-$(uname -m) -o /usr/local/bin/docker-compose

### Allow executing
$ sudo chmod +x /usr/local/bin/docker-compose

### Verify installation
$ docker-compose -version
```

### Instalace Docker na Linux distro

* Použité příkazy:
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

### Problem with https client communicating with http host solved with:
```
$ sudo echo -e '{\n    "insecure-registries": ["172.27.185.100:8083"]\n}' > /etc/docker/daemon.json
```

### Spuštění IDPORT
Ve složce ${COMPOSE_HOME} je potřeba vytvořit soubor docker-compose.yml s následujícím obsahem:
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

Spuštění IDPORT aplikací se provede následujícím příkazem:
```
$ docker-compose --project-name idport -f ${COMPOSE_HOME}/docker-compose.yml up -d
```

#### Docker: Known issues
(momentálně se neprojevuje) Aplikace nastartují dříve, než skončí inicializace databáze (než se provedou SQL skripty, které tvoří schémata, uživatele, vkládají potřebná data...).
Aplikačním serverům se proto nepodaří vytvořit si datasources pro aplikace.
Řešení je provést restart kontejnerů s aplikačními servery poté, co je databáze připravená.

Databáze je inicializovaná ve chvíli, kdy se v logu kontejneru s databází objeví řádek:
```
SQL> Disconnected from Oracle Database 11g Express Edition Release 11.2.0.2.0 - 64bit Production
```

Logy je možné zobrazit následujícím příkazem:
```
docker logs -f idport_casedb_1
```

Restart se provede příkazem:
```
docker restart idport_iapi-ms_1 idport_hz_1 idport_pushsrv_1
```