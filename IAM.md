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
host: 'localhost:8080'
basePath: /mep-iam-mock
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
      summary: Instance state changed notification
      description: 'Service is called when new instance is activated or deactivated (using mobile phone or when expired); if state change is performed by explicit call on CASE (e.g. deactivateInstance), notification is not called'
      operationId: notifyInstanceStateChangedUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.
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
      summary: Method state changed notification
      description: 'Service is called in case of blocking method with wrong attempts. If method state change is performed by explicit call on CASE (e.g. blockMethod), notification is not sent back to IAM. Also service is not called when temporary blocking expires (for temporary blocking there is notification sent with information about blocking time when the the block happens).'
      operationId: notifyMethodStateChangedUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.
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
      summary: Transaction state changed notification
      description: 'Service is called at user action of confirm / reject transaction using mobile device or when last wrong attempt will block method (and cause transaction could not be confirmed); when BE cancels transaction (calling cancelTransaction), when it is expired or confirmed with calling service verifyTransactionCode, the notification is not called.'
      operationId: notifyTransactionStateChangedUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.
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
      summary: Send message
      description: Send message through defined channel to defined contact.
      operationId: sendMessageUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.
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
          description: OK. In channel enumeration value ANY is not returned.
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
      summary: Get aliases (optionally for chosen realm)
      description: Service returns known aliases for MUID within particular realm.
      operationId: getAliasesUsingGET
      consumes:
        - '*/*'
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.
          required: true
          type: string
        - name: muid
          in: query
          description: Unique identity identifier. Required parameter.
          required: true
          type: string
        - name: realm
          in: query
          description: Realm identifier.Returns all aliases of all realms if not specified.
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
      summary: Get identity information
      description: Service returns defined set of information about identity.
      operationId: identityUsingPOST
      consumes:
        - application/json
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.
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
      summary: IAM service ping (optionally with all dependencies)
      description: Verifies IAM services availability on a particular node. (This service is exposed as others on secured port (TLS connection - https) and also it is exposed on an open port for http request from load balancer.)
      operationId: pingUsingGET
      consumes:
        - '*/*'
      produces:
        - application/json
      parameters:
        - name: X-TRN-ID
          in: header
          description: |
            Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.
            It is presumed it will not be used for ping.
          required: false
          type: string
        - name: checkDependentComponents
          in: query
          description: 'True if is is required to also check availability of dependant components (e.g. DB, SMS gateway, etc.).False / not filled - do not check availability of dependant components.'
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
    required:
      - geoLocation
      - ipAddress
      - threatFlags
    properties:
      ipAddress:
        type: string
      threatFlags:
        type: string
      geoLocation:
        $ref: '#/definitions/GeoLocation'
  Locale:
    type: object
    properties:
      country:
        type: string
      displayCountry:
        type: string
      displayLanguage:
        type: string
      displayName:
        type: string
      displayScript:
        type: string
      displayVariant:
        type: string
      extensionKeys:
        type: array
        items:
          $ref: '#/definitions/Character'
      iso3Country:
        type: string
      iso3Language:
        type: string
      language:
        type: string
      script:
        type: string
      unicodeLocaleAttributes:
        type: array
        items:
          type: string
      unicodeLocaleKeys:
        type: array
        items:
          type: string
      variant:
        type: string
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
  MessageDestination:
    type: object
    required:
      - type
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
  Message:
    type: object
    required:
      - locale
      - template
      - text
    properties:
      locale:
        example: cs
        description: Required message localization.
        $ref: '#/definitions/Locale'
      template:
        type: string
        description: Template identifier. Defines template used for message formatting. Another templates could be defined when needed (especially when using FS FTA).
        enum:
          - DIRECT
          - AUTHENTICATION_OTP
          - ACTIVATION_CODE
          - ACTIVATION_CHECK_CODE
      text:
        type: string
        example: Zpráva k odeslání
        description: Code value itself.
  Character:
    type: object
  SendMessageData:
    type: object
    required:
      - channel
      - destination
    properties:
      channel:
        type: string
        description: |
          Channel required for sending message. Defines required channel for sending message.
        enum:
          - SMS
          - EMAIL
          - LETTER
          - ANY
      destination:
        $ref: '#/definitions/MessageDestination'
    description: Required attribute of JSend envelope for 'success' and 'fail' status.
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
  NotifyTransactionStateChangedRequest:
    type: object
    required:
      - caseId
      - transactionState
    properties:
      caseId:
        type: string
        example: xBrvtpAW+slBUmhIBg8t9tM3WHQ2u0Z3eFQY88uHoYnfB0YcsvgLEPTvO2WB2WMRGeRoXmUEIeTcQnApAEZsDNAz/SAwKGm8meMMbvFpHfHkuJJu+YjUI/+AHh/uaMav
        description: Transaction identifier
      muid:
        type: string
        example: demo
        description: 'Identity''s MUID.<br>This parameter do not have to be passed always. If IAM needs to know user''s context, it should map it to caseId at transaction initiation.'
      notificationDestination:
        type: string
        example: ntf-rcv-1
        description: Target for sending notification
      transactionState:
        type: string
        description: Transaction states
        enum:
          - INITIATED
          - LOADED
          - EXPIRED
          - AUTHORIZED
          - FAILED
          - CANCELED
  InstanceInfo:
    type: object
    required:
      - instanceId
      - instanceState
      - methodType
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
          - SMS
          - CM
      instanceId:
        type: string
      instanceState:
        type: string
        enum:
          - ACTIVE
          - BLOCKED_MAN
          - DEACTIVATED
          - EXPIRED
          - INITIATED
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
        description: Numerical error code by EA.
      message:
        type: string
        example: Error by specification
        description: Error description (e.g. SMS sending service not available).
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
        description: Identity's MUID.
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
          Channel required for sending message. Defines required channel for sending message.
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
  AliasData:
    type: object
    required:
      - aliases
    properties:
      aliases:
        type: array
        description: Alias structure conatins alias type and its value.
        items:
          $ref: '#/definitions/Alias'
    description: Required attribute of JSend envelope for 'success' and 'fail' status.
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
  IdentityData:
    type: object
    properties:
      identity:
        $ref: '#/definitions/Identity'
    description: Required attribute of JSend envelope for 'success' and 'fail' status.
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
          - ACTIVE
          - BLOCKED_MAN
          - BLOCKED_USAGE_TEMP
          - BLOCKED_USAGE_PERM
          - DEACTIVATED
      methodType:
        type: string
        enum:
          - PASSWORD
          - ACTIVATION_CODE
          - SMS
          - CM
  GeoLocation:
    type: object
    required:
      - latitude
      - longitude
    properties:
      latitude:
        type: number
        format: double
      longitude:
        type: number
        format: double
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
        description: Identity's MUID.
  Identity:
    type: object
    properties:
      attributes:
        type: array
        description: Identity attributes. Returned only if it was requested. Empty array is returned in case that none of requested attributes are not known.
        items:
          $ref: '#/definitions/Attribute'
      grantedScopes:
        type: array
        description: 'Scopes/roles list available in request context for given identity. If input set of requiredScopes was passed, then set of grantedScopes should not contain roles/scopes, which was not requested in input set.Empty array is returned in case that none of requested scopes/roles are available.'
        items:
          type: string
      identityState:
        type: string
        description: Identity state.Returned only if it was requested.
        enum:
          - ACTIVE
          - BLOCKED
          - DISABLED
          - EXPIRED
      methodInfoArray:
        type: array
        description: Information about requested methods of identity. Returned only if it was requested. Empty array is returned in case that none of requested methods are not known.
        items:
          $ref: '#/definitions/MethodInfo'
      muid:
        type: string
        description: Identity's MUID.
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
        description: 'Application identifier in which context is request called. Parameter is passed only when it is known in application context. IAM can process request based on knowledge of application context. Parameter is typically passed from federation processes, CASE do not pass this parameter.'
      identityStatusRequired:
        type: boolean
        example: false
        description: 'It is required that output contains information of identity state.Optional parameter - if not passed, identity state information is not required.'
      requiredAttributes:
        type: array
        description: 'It is required that output contains attributes stated in array. IAM passes only known values. Optional parameter - if not passed, no attributes are required.'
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
        description: 'It is required that output contains information of method states given in array. IAM passes only known values. Optional parameter - if not passed, no method information are required.'
        items:
          type: string
          enum:
            - PASSWORD
            - ACTIVATION_CODE
            - SMS
            - CM
      requiredScopes:
        type: array
        description: 'Scopes/roles list which have to be checked for given identity. Optional parameter - if not passed, it is expected returning of all roles available in call context for given identity.'
        items:
          type: string
```
