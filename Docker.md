#### Proměnné v textu
| Proměnná | Popis | Příklad |
|:-| :-| :-|
| ${COMPOSE_HOME} | Adresář, ve kterém bude soubor s konfigurací pro docker-compose | `/home/docker/compose` |

## Docker

### Instalace Docker na CentOS 7:

* [Postup na oficiálních stránkách](https://docs.docker.com/install/linux/docker-ce/centos/)
* Použité příkazy:
```
`### Remove old versions`
`$` `sudo`  `yum remove docker \`
`docker-client \`
`docker-client-latest \`
`docker-common \`
`docker-latest \`
`docker-latest-logrotate \`
`docker-logrotate \`
`docker-selinux \`
`docker-engine-selinux \`
`docker-engine`

`### Install required tools`
`$` `sudo`  `yum` `install`  `-y yum-utils \`
`device-mapper-persistent-data \`
`lvm2`

`### Add official repository`
`$` `sudo`  `yum-config-manager \`
`--add-repo \`
`https:``//download``.docker.com``/linux/centos/docker-ce``.repo`

`### Install Docker`
`$` `sudo`  `yum` `install`  `-y docker-ce`

`### Run Docker deamon`
`$` `sudo`  `systemctl start docker`

`### Test installation`
`$ docker -``v`

`### (Optional) Run Docker after start`
`$` `sudo`  `systemctl` `enable`  `docker`
```

### Instalace docker-compose na CentOS 7
* [Postup na oficiálních stránkách](https://docs.docker.com/compose/install/)
* Použité příkazy:
```
`### Download Docker Compose`
`$` `sudo`  `curl -L https:``//github``.com``/docker/compose/releases/download/1``.21.2``/docker-compose-``$(``uname`  `-s)-$(``uname`  `-m) -o` `/usr/local/bin/docker-compose`

`### Allow executing`
`$` `sudo`  `chmod`  `+x` `/usr/local/bin/docker-compose`

`### Verify installation`
`$ docker-compose -version`
```
### Spuštění IDPORT
Ve složce `${COMPOSE_HOME}` je potřeba vytvořit soubor `docker-compose.yml` s následujícím obsahem:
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
        ports:
          - "8090:8080"
        environment:
          - "IDPORT_DB_ADDRESS=casedb"
        depends_on:
          - casedb

    casedb:
        image: 172.27.185.100:8083/idport-db
        ports:
          - "1521:1521"
        healthcheck:
          test: ["CMD", "/usr/sbin/healthcheck.sh"]
          interval: 30s
          retries: 16
```

Spuštění IDPORT aplikací se provede následujícím příkazem:
```
$ docker-compose --project-name idport -f ${COMPOSE_HOME}/docker-compose.yml up -d
```

#### Docker: Known issues
(momentně se neprojevuje) Aplikace nastartují dříve, než skončí inicializace databáze (než se provedou SQL skripty, které tvoří schémata, uživatele, vkládají potřebná data...).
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