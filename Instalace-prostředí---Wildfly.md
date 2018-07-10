#### Proměnné v textu
| Proměnná | Popis | Příklad |
|:-| :-| :-|
| ${WILDFLY_HOME} | Adresář obsahující instalaci WildFly serveru | `/opt/wildfly`|
| ${SERVER_MODE} | Mód, ve kterém je server spuštěn. | `standalone` &#124; `domain` |

### Konfigurace WildFly
Konfigurace se provádí v souboru `${WILDFLY_HOME}/${SERVER_MODE}/configuration/${SERVER_MODE}.xml`.

#### System properties
Je potřeba definovat adresáře, odkud se budou načítat konfigurace aplikací a druhý, kam se budou ukládat logy jednotlivých aplikací.
```
<system-properties>
    <property name="mep.log.dir" value="/srv/log/idport/applications"/>
    <property name="mep.conf.dir" value="/srv/app/idport/configuration"/>
</system-properties>
```

#### Datasources
Server musí poskytovat následující datasources s následujícími JNDI jmény:
* java:jboss/datasources/IDPORT_AMEPAUDIT
* java:jboss/datasources/IDPORT_AMEPCASE
* java:jboss/datasources/MEP_AMEPCONFIGAPPDS
Definice nového datasource v sekci `<datasources>`:
```
<datasource jndi-name="java:jboss/datasources/IDPORT_AMEPCASE" pool-name="idport_amepcase_pool" enabled="true">
    <connection-url>jdbc:oracle:thin:@localhost:1521:XE</connection-url>
    <driver-class>oracle.jdbc.OracleDriver</driver-class>
    <driver>oracle</driver>
    <security>
        <user-name>IDPORT_AMEP_CASE</user-name>
        <password>PASSWORD</password>
    </security>
    <validation>
        <valid-connection-checker class-name="org.jboss.jca.adapters.jdbc.extensions.oracle.OracleValidConnectionChecker"/>
        <background-validation>true</background-validation>
        <stale-connection-checker class-name="org.jboss.jca.adapters.jdbc.extensions.oracle.OracleStaleConnectionChecker"/>
        <exception-sorter class-name="org.jboss.jca.adapters.jdbc.extensions.oracle.OracleExceptionSorter"/>
    </validation>
</datasource>
```

##### Oracle driver
Získání driveru:
*  Stáhnout [Oracle JDBC driver](http://www.oracle.com/technetwork/apps-tech/jdbc-112010-090769.html): ojdbc6.jar,
*  vytvořit složku  `${WILDFLY_HOME}/modules/com/oracle/main`,
*  zkopírovat stažený driver  `ojdbc6.jar`  složky vytvořené v předchozím kroku,
*  ve stejné složce vytvořit  `module.xml` s následujícím obsahem: 
    ```
    <module xmlns="urn:jboss:module:1.1" name="com.oracle">
      <resources>
        <resource-root path="ojdbc6.jar"/>
      </resources>
      <dependencies>
        <module name="javax.api"/>
        <module name="javax.transaction.api"/>
      </dependencies>
    </module>
    ```

Oracle driver je nutné registrovat v souboru `${SERVER_MODE}.xml`  v sekci `<drivers>`:
```
<driver name="oracle" module="com.oracle">
    <xa-datasource-class>oracle.jdbc.OracleDriver</xa-datasource-class>
</driver>
```