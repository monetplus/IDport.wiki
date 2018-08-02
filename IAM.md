## Description of IAM REST interface

It is possible to open following description in http://editor.swagger.io.

[Swagger YAML](files/iam.yaml)


```
swagger: '2.0'
info:
  description: 'This is a specification of APIs which serve needs of Identity Access Management [external] & authentication server CASE.'
  version: 1.1.1
  title: Product IAM APIs v1.1.1
  license:
    name: '© Monet+, a.s.'
    url: 'https://www.monetplus.cz/'
basePath: /iam
tags:
  - name: iam-controller
    description: IAM Controller (for MEP)
  - name: ping-controller
    description: Health Check IAM Controller
  - name: case-controller
    description: IAM Controller for Case
paths:
  /iam/v1/iam4case/notifyInstanceStateChanged:
    post:
      tags:
        - case-controller
      summary: Notifikace o změně stavu instance
      description: 'Služba je volána při aktivaci nové instance nebo při deaktivaci instance (z mobilu či při expiraci); pokud je změna stavu instance provedena explicitním voláním na CASE (např. deactivateInstance), notifikace se zpětně nevolá.'
      operationId: notifyInstanceStateChangedUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unikátní identifikátor prováděné operace. Je doporučeno, aby byl tento identifikátor zapisován do provozních logů, slouží jako korelační identifikátor.
          required: true
          type: string
        - in: body
          name: request
          description: NotifyInstanceStateChangedRequest
          required: true
          schema:
            $ref: '#/definitions/NotifyInstanceStateChangedRequest'
      responses:
        '200':
          description: OK
          schema:
            $ref: '#/definitions/SuccessResponse'
        '400':
          description: Fail or Error Response
          schema:
            $ref: '#/definitions/ErrorResponse'
        '500':
          description: Internal Server Error
        '503':
          description: Service Unavailable
  /iam/v1/iam4case/notifyMethodStateChanged:
    post:
      tags:
        - case-controller
      summary: Notifikace o změně stavu metody
      description: 'Služba je volána v případě zablokování metody chybnými pokusy. Pokud je změna stavu metody provedena explicitním voláním na CASE (např. blockMethod), notifikace se do IAM zpětně nevolá. Stejně tak se služba nevolá, pokud vyprší čas dočasné blokace metody (v dočasné blokace se posílá informace o času blokace při zablokování).'
      operationId: notifyMethodStateChangedUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unikátní identifikátor prováděné operace. Je doporučeno, aby byl tento identifikátor zapisován do provozních logů, slouží jako korelační identifikátor.
          required: true
          type: string
        - in: body
          name: notifyMethodStateChangedRequest
          description: NotifyMethodStateChangedRequest
          required: true
          schema:
            $ref: '#/definitions/NotifyMethodStateChangedRequest'
      responses:
        '200':
          description: OK
          schema:
            $ref: '#/definitions/SuccessResponse'
        '400':
          description: Fail or Error Response
          schema:
            $ref: '#/definitions/ErrorResponse'
        '500':
          description: Internal Server Error
        '503':
          description: Service Unavailable
  /iam/v1/iam4case/notifyTransactionStateChanged:
    post:
      tags:
        - case-controller
      summary: Notifikace o změně stavu transakce
      description: 'Služba je volána při uživatelské akci potvrzení/zamítnutí transakce z mobilního zařízení nebo pokud posledním chybným pokusem dojde k blokaci metody a tím k nemožnosti transakci potvrdit; při backendovém zrušení transakce (voláním cancelTransaction), její expiraci či ověření voláním služby verifyTransactionCode se notifikace nevolá.'
      operationId: notifyTransactionStateChangedUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unikátní identifikátor prováděné operace. Je doporučeno, aby byl tento identifikátor zapisován do provozních logů, slouží jako korelační identifikátor.
          required: true
          type: string
        - in: body
          name: notifyTransactionStateChangedRequest
          description: NotifyTransactionStateChangedRequest
          required: true
          schema:
            $ref: '#/definitions/NotifyTransactionStateChangedRequest'
      responses:
        '200':
          description: OK
          schema:
            $ref: '#/definitions/SuccessResponse'
        '400':
          description: Fail or Error Response
          schema:
            $ref: '#/definitions/ErrorResponse'
        '500':
          description: Internal Server Error
        '503':
          description: Service Unavailable
  /iam/v1/iam4case/sendMessage:
    post:
      tags:
        - case-controller
      summary: Odeslání zprávy
      description: Odeslání zprávy definovaným kanálem na definovaný kontakt.
      operationId: sendMessageUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unikátní identifikátor prováděné operace. Je doporučeno, aby byl tento identifikátor zapisován do provozních logů, slouží jako korelační identifikátor.
          required: true
          type: string
        - in: body
          name: sendMessageRequest
          description: SendMessageRequest
          required: true
          schema:
            $ref: '#/definitions/SendMessageRequest'
      responses:
        '200':
          description: OK. Ve výčtu channel se v response nevrací ANY.
          schema:
            $ref: '#/definitions/SendMessageResponse'
        '400':
          description: Fail or Error Response
          schema:
            $ref: '#/definitions/ErrorResponse'
        '500':
          description: Internal Server Error
        '503':
          description: Service Unavailable
  /iam/v1/iam4mep/aliases:
    get:
      tags:
        - iam-controller
      summary: Získání aliasů (volitelně pro zvolený realm)
      description: Služba vrací pro MUID známé aliasy v rámci konkrétního realmu.
      operationId: getAliasesUsingGET
      consumes:
        - '*/*'
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unikátní identifikátor prováděné operace. Je doporučeno, aby byl tento identifikátor zapisován do provozních logů, slouží jako korelační identifikátor.
          required: true
          type: string
        - name: muid
          in: query
          description: Unikátní identifikátor identity.Povinný parametr.
          required: true
          type: string
        - name: realm
          in: query
          description: 'Identifikátor realmu.Pokud není specifikován, tak se vrací aliasy všech realmů.'
          required: false
          type: string
      responses:
        '200':
          description: OK
          schema:
            $ref: '#/definitions/GetAliasesResponse'
        '400':
          description: Fail or Error Response
          schema:
            $ref: '#/definitions/ErrorResponse'
        '500':
          description: Internal Server Error
        '503':
          description: Service Unavailable
  /iam/v1/iam4mep/identity:
    post:
      tags:
        - iam-controller
      summary: Získání informací o identitě
      description: 'Služba, která umí vrátit definovanou sadu informací o identitě.'
      operationId: identityUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unikátní identifikátor prováděné operace. Je doporučeno, aby byl tento identifikátor zapisován do provozních logů, slouží jako korelační identifikátor.
          required: true
          type: string
        - in: body
          name: request
          description: request
          required: true
          schema:
            $ref: '#/definitions/GetIdentityRequest'
      responses:
        '200':
          description: OK
          schema:
            $ref: '#/definitions/GetIdentityResponse'
        '400':
          description: Fail or Error Response
          schema:
            $ref: '#/definitions/ErrorResponse'
        '500':
          description: Internal Server Error
        '503':
          description: Service Unavailable
  /iam/v1/ping:
    get:
      tags:
        - ping-controller
      summary: PING IAM služby / PING IAM služby se všemi závislostmi
      description: Ověří dostupnost služeb IAM na konkrétním node. (Tato služba je vystavena stejně jako ostatní na zabezpečeném portu (TLS spojení - https) ale také na otevřeném portu pro http dotaz od load balanceru)
      operationId: pingUsingGET
      consumes:
        - '*/*'
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unikátní identifikátor prováděné operace. Je doporučeno, aby byl tento identifikátor zapisován do provozních logů, slouží jako korelační identifikátor.
            Předpokládáme, že u pingu se zpravidla nebude používat.
          required: false
          type: string
        - name: checkDependentComponents
          in: query
          description: |-
            True, pokud se má kontrolovat taky dostupnost závislých komponent (např. DB, SMS brána, atp.);
            False nebo nevyplněno pokud se nemá kontrolovat dostupnost závislých komponent
          required: false
          type: boolean
      responses:
        '200':
          description: OK
          schema:
            $ref: '#/definitions/SuccessResponse'
        '400':
          description: Fail or Error Response
          schema:
            $ref: '#/definitions/ErrorResponse'
        '500':
          description: Internal Server Error
        '503':
          description: Service Unavailable
definitions:
  ActivityContext:
    type: object
    properties:
      ipAddress:
        type: string
      threatFlags:
        type: string
      geoLocation:
        $ref: '#/definitions/GeoLocation'
  Alias:
    type: object
    properties:
      alias:
        type: string
      realm:
        type: string
        enum:
          - INTERNAL
          - OP_GOOGLE
          - OP_FACEBOOK
          - OP_LINKEDIN
          - OP_MOJEID
          - EIDAS_NIA
      type:
        type: string
        enum:
          - MUID
          - USERNAME
          - EMAIL
          - X509_SUBJ
          - SAM_ACCOUNT_NAME
          - USER_PRINCIPAL_NAME
          - TELEPHONE_NUMBER
          - GUID
          - OPC_SUBJ
          - X509_CERT
          - KERBEROS_PRINCIPAL_NAME
  AliasData:
    type: object
    required:
      - aliases
    properties:
      aliases:
        type: array
        description: Struktura Alias nese typ aliasu identity a jeho hodnotu.
        items:
          $ref: '#/definitions/Alias'
    description: Required attribute of JSend envelope for 'success' and 'fail' status.
  Attribute:
    type: object
    properties:
      type:
        type: string
        enum:
          - SUBJECT
          - NAME
          - GIVEN_NAME
          - FAMILY_NAME
          - MIDDLE_NAME
          - NICKNAME
          - PREFERRED_USERNAME
          - PROFILE
          - PICTURE
          - WEBSITE
          - EMAIL
          - EMAIL_VERIFIED
          - GENDER
          - BIRTHDATE
          - ZONEINFO
          - LOCALE
          - PHONE_NUMBER
          - PHONE_NUMBER_VERIFIED
          - ADDRESS
          - UPDATED_AT
          - EMPLOYEE_ID
          - ACTIVATION_CHANNEL
      value:
        type: string
  ErrorResponse:
    type: object
    required:
      - status
    properties:
      status:
        type: string
        example: error
        description: Required attribute of JSend envelope
        enum:
          - error
      code:
        type: integer
        format: int32
        example: 1001
        description: Číselný kód chyby podle EA.
      message:
        type: string
        example: Chyba dle specifikace
        description: Popis chyby (př. nedostupná služba pro odesílání SMS).
  GeoLocation:
    type: object
    properties:
      latitude:
        type: number
        format: double
      longitude:
        type: number
        format: double
  GetAliasesResponse:
    type: object
    required:
      - status
    properties:
      data:
        $ref: '#/definitions/AliasData'
      status:
        type: string
        example: success
        description: Required attribute of JSend envelope
        enum:
          - success
  GetIdentityRequest:
    type: object
    required:
      - alias
    properties:
      alias:
        $ref: '#/definitions/Alias'
      applicationIdHint:
        type: string
        example: APP_ID_HINT
        description: 'Identifikátor aplikace, v jejímž kontextu je dotaz volán.Parametr je předáván pouze pokud je znám kontext aplikace. IAM může procesování založit na znalosti kontextu aplikace.Parametr je typicky předáván z federativních procesů, CASE tento parametr nepředává.'
      identityStatusRequired:
        type: boolean
        example: false
        description: 'Na výstupu je požadována informace o stavu identity.Volitelný parametr - pokud není předán, informace o stavu identity není požadována.'
      requiredAttributes:
        type: array
        description: 'Na výstupu jsou požadovány atributy, které jsou uvedeny v poli.IAM předává jen ty hodnoty, které zná.Volitelný parametr - pokud není předán, nejsou požadovány žádné atributy.'
        items:
          type: string
          enum:
            - SUBJECT
            - NAME
            - GIVEN_NAME
            - FAMILY_NAME
            - MIDDLE_NAME
            - NICKNAME
            - PREFERRED_USERNAME
            - PROFILE
            - PICTURE
            - WEBSITE
            - EMAIL
            - EMAIL_VERIFIED
            - GENDER
            - BIRTHDATE
            - ZONEINFO
            - LOCALE
            - PHONE_NUMBER
            - PHONE_NUMBER_VERIFIED
            - ADDRESS
            - UPDATED_AT
            - EMPLOYEE_ID
            - ACTIVATION_CHANNEL
      requiredMethods:
        type: array
        description: 'Na výstupu jsou požadovány informace o stavu metod, které jsou uvedeny v poli.IAM předává jen ty hodnoty, které zná.Volitelný parametr - pokud není předán, nejsou požadovány žádné informace o metodách.'
        items:
          type: string
          enum:
            - PASSWORD
            - ACTIVATION_CODE
            - OT_PASS
            - CM
            - SMS
            - CC_CODE
            - DOMAIN_PASSWORD
            - SPNEGO
            - TLS_CLIENT
            - OP_GOOGLE
            - OP_FACEBOOK
            - OP_LINKEDIN
            - OP_MOJEID
            - EIDAS_NIA
            - FIDO
            - EMAIL_CODE
            - PKI
            - EMPIDCSPIN
            - CSPIN
            - EMERGENCY_SMS
            - CS_PIN_SUPERORDINATE
      requiredScopes:
        type: array
        description: 'Seznam scopes/rolí, které mají být pro danou identitu zkoumány.Parametr je volitelný a pokud není předán, pak je očekáváno vrácení všech rolí, které jsou v kontextu volání pro danou identitu dostupné.'
        items:
          type: string
  GetIdentityResponse:
    type: object
    required:
      - status
    properties:
      data:
        $ref: '#/definitions/IdentityData'
      status:
        type: string
        example: success
        description: Required attribute of JSend envelope
        enum:
          - success
  IdentityData:
    type: object
    properties:
      attributes:
        type: array
        description: 'Atributy identity. Jsou vráceny pouze pokud byly požadovány. Pokud není žádný z požadovaných atributů známý, je vráceno prázdné pole.'
        items:
          $ref: '#/definitions/Attribute'
      grantedScopes:
        type: array
        description: 'Seznam scopes/rolí, který je v kontextu požadavku pro danou identitu dostupný. Pokud byla předána vstupní množina requiredScopes, pak by grantedScopes neměly obsahovat scopes/role, které ve vstupní množině nebyly požadovány.Pokud není dostupný ani jeden scope/role, je vráceno prázdné pole.'
        items:
          type: string
      identityState:
        type: string
        description: Stav identity.Je vrácen pouze pokud byl požadován.
        enum:
          - ACTIVE
          - BLOCKED
          - DISABLED
          - EXPIRED
      methodInfoArray:
        type: array
        description: 'Informace o požadovaných metodách identity.Jsou vráceny pouze pokud byly požadovány. Pokud není znám stav žádné z požadovaných metod, je vráceno prázdné pole.'
        items:
          $ref: '#/definitions/MethodInfo'
      muid:
        type: string
        description: MUID identity.
    description: Required attribute of JSend envelope for 'success' and 'fail' status.
  InstanceInfo:
    type: object
    properties:
      activityContext:
        $ref: '#/definitions/ActivityContext'
      blockedUntil:
        type: string
        format: date-time
        example: '2017-01-01T12:00:00Z'
        description: 'format: ISO 8601 (Java 8, JSR 310)'
      expireTime:
        type: string
        format: date-time
        example: '2018-01-01T12:00:00Z'
        description: 'format: ISO 8601 (Java 8, JSR 310)'
      methodType:
        type: string
        enum:
          - PASSWORD
          - ACTIVATION_CODE
          - OT_PASS
          - CM
          - SMS
          - CC_CODE
          - DOMAIN_PASSWORD
          - SPNEGO
          - TLS_CLIENT
          - OP_GOOGLE
          - OP_FACEBOOK
          - OP_LINKEDIN
          - OP_MOJEID
          - EIDAS_NIA
          - FIDO
          - EMAIL_CODE
          - PKI
          - EMPIDCSPIN
          - CSPIN
          - EMERGENCY_SMS
          - CS_PIN_SUPERORDINATE
      instanceId:
        type: string
      instanceState:
        type: string
        enum:
          - ACTIVE
          - BLOCKED_TEMP
          - BLOCKED_MAN
          - EXPIRED
          - DEACTIVATED
          - INITIATED
          - AK_PART
          - AK_COMPLETE
          - AK_USED
          - BLOCKED_USAGE
  Locale:
    type: object
  Message:
    type: object
    required:
      - locale
      - template
      - text
    properties:
      locale:
        example: cs
        description: Požadovaná lokalizace zprávy. (PojČS používá vždy cs)
        $ref: '#/definitions/Locale'
      template:
        type: string
        description: 'Identifikátor šablony. Definuje šablonu, podle které má být zpráva formátována. Další šablony mohou být definovány dle potřeby (především při použití FS FTA).'
        enum:
          - DIRECT
          - AUTHENTICATION_OTP
          - ACTIVATION_CODE
          - ACTIVATION_CHECK_CODE
      text:
        type: string
        example: Zpráva k odeslání
        description: Vlastní hodnota kódu.
  MessageDestination:
    type: object
    properties:
      type:
        type: string
        enum:
          - EMAIL
          - PHONE_NUMBER
          - MUID
          - ADDRESS
      value:
        type: string
        example: demo@monetplus.cz
  MethodInfo:
    type: object
    properties:
      blockedUntil:
        type: string
        format: date-time
        example: '2017-01-01T12:00:00Z'
        description: 'format: ISO 8601 (Java 8, JSR 310)'
      expireTime:
        type: string
        format: date-time
        example: '2018-01-01T12:00:00Z'
        description: 'format: ISO 8601 (Java 8, JSR 310)'
      methodState:
        type: string
        enum:
          - CREATED
          - ACTIVE
          - BLOCKED_MAN
          - DEACTIVATED
          - NO_INSTANCE
          - EXPIRED
          - BLOCKED_USAGE_TEMP
          - BLOCKED_USAGE_PERM
      methodType:
        type: string
        enum:
          - PASSWORD
          - ACTIVATION_CODE
          - OT_PASS
          - CM
          - SMS
          - CC_CODE
          - DOMAIN_PASSWORD
          - SPNEGO
          - TLS_CLIENT
          - OP_GOOGLE
          - OP_FACEBOOK
          - OP_LINKEDIN
          - OP_MOJEID
          - EIDAS_NIA
          - FIDO
          - EMAIL_CODE
          - PKI
          - EMPIDCSPIN
          - CSPIN
          - EMERGENCY_SMS
          - CS_PIN_SUPERORDINATE
  NotifyInstanceStateChangedRequest:
    type: object
    required:
      - instanceInfo
      - muid
    properties:
      instanceInfo:
        $ref: '#/definitions/InstanceInfo'
      muid:
        type: string
        example: demo
        description: MUID identity.
  NotifyMethodStateChangedRequest:
    type: object
    required:
      - methodInfo
      - muid
    properties:
      methodInfo:
        $ref: '#/definitions/MethodInfo'
      muid:
        type: string
        example: demo
        description: MUID identity.
  NotifyTransactionStateChangedRequest:
    type: object
    required:
      - caseId
      - transactionState
    properties:
      caseId:
        type: string
        example: xBrvtpAW+slBUmhIBg8t9tM3WHQ2u0Z3eFQY88uHoYnfB0YcsvgLEPTvO2WB2WMRGeRoXmUEIeTcQnApAEZsDNAz/SAwKGm8meMMbvFpHfHkuJJu+YjUI/+AHh/uaMav
        description: Identifikátor transakce
      muid:
        type: string
        example: demo
        description: 'MUID identity.<br>Tento parametr nemusí být předán vždy. Pokud IAM potřebuje znát kontext uživatele, měl by si jej mapovat na caseId při založení transakce.'
      notificationDestination:
        type: string
        example: ntf-rcv-1
        description: Cíl pro odeslání notifikace
      transactionState:
        type: string
        description: Stavy transakcí
        enum:
          - AUTHORIZED
          - REJECTED
          - INITIATED
          - EXPIRED
          - LOADED
          - CANCELED
          - BLOCKED_TEMP
          - BLOCKED_USAGE
  SendMessageData:
    type: object
    required:
      - channel
      - destination
    properties:
      channel:
        type: string
        description: |
          Kanál požadovaný pro odeslání zprávy. Definuje požadovaný kanál pro odeslání zprávy.
        enum:
          - SMS
          - EMAIL
          - LETTER
          - ANY
      destination:
        $ref: '#/definitions/MessageDestination'
    description: Required attribute of JSend envelope for 'success' and 'fail' status.
  SendMessageRequest:
    type: object
    required:
      - channel
      - destination
      - message
    properties:
      channel:
        type: string
        description: |
          Kanál požadovaný pro odeslání zprávy. Definuje požadovaný kanál pro odeslání zprávy.
        enum:
          - SMS
          - EMAIL
          - LETTER
          - ANY
      destination:
        $ref: '#/definitions/MessageDestination'
      message:
        $ref: '#/definitions/Message'
  SendMessageResponse:
    type: object
    required:
      - status
    properties:
      data:
        $ref: '#/definitions/SendMessageData'
      status:
        type: string
        example: success
        description: Required attribute of JSend envelope
        enum:
          - success
  SuccessResponse:
    type: object
    required:
      - status
    properties:
      status:
        type: string
        example: success
        description: Required attribute of JSend envelope
        enum:
          - success
```
