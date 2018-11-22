# Product IAM APIs v1.1.1


<a name="overview"></a>
## Overview
This is a specification of APIs which serve needs of Identity Access Management [external] & authentication server CASE.

[Swagger YAML](files/iam.yaml)

### Version information
*Version* : 1.1.1


### License information
*License* : © Monet+, a.s.  
*License URL* : https://www.monetplus.cz/  


### URI scheme
*BasePath* : /mep-iam-mock


### Tags

* case-controller : IAM Controller for Case
* iam-controller : IAM Controller (for MEP)
* ping-controller : Health Check IAM Controller




<a name="paths"></a>
## Paths

<a name="notifyinstancestatechangedusingpost"></a>

<details>
<summary>notifyInstanceStateChange</summary>

### Instance state changed notification
```
POST /iam/v1/iam4case/notifyInstanceStateChanged
```


#### Description
Service is called when new instance is activated or deactivated (using mobile phone or when expired); if state change is performed by explicit call on CASE (e.g. deactivateInstance), notification is not called


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-TRN-ID**  <br>*required*|Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.|string|
|**Body**|**request**  <br>*required*|NotifyInstanceStateChangedRequest|[NotifyInstanceStateChangedRequest](#notifyinstancestatechangedrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[SuccessResponse](#successresponse)|
|**400**|Fail or Error Response|[ErrorResponse](#errorresponse)|
|**500**|Internal Server Error|No Content|
|**503**|Service Unavailable|No Content|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-controller


#### Example HTTP request

##### Request path
```
/iam/v1/iam4case/notifyInstanceStateChanged
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "instanceInfo" : {
    "activityContext" : {
      "ipAddress" : "string",
      "threatFlags" : "string",
      "geoLocation" : {
        "latitude" : 0.0,
        "longitude" : 0.0
      }
    },
    "blockedUntil" : "2017-01-01T12:00:00Z",
    "expireTime" : "2018-01-01T12:00:00Z",
    "methodType" : "string",
    "instanceId" : "string",
    "instanceState" : "string"
  },
  "muid" : "demo"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
}
```


##### Response 400
```json
{
  "status" : "error",
  "code" : 1001,
  "message" : "Error by specification"
}
```
</details>


<a name="notifymethodstatechangedusingpost"></a>

<details>
<summary>notifyMethodStateChange</summary>

### Method state changed notification
```
POST /iam/v1/iam4case/notifyMethodStateChanged
```


#### Description
Service is called in case of blocking method with wrong attempts. If method state change is performed by explicit call on CASE (e.g. blockMethod), notification is not sent back to IAM. Also service is not called when temporary blocking expires (for temporary blocking there is notification sent with information about blocking time when the the block happens).


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-TRN-ID**  <br>*required*|Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.|string|
|**Body**|**notifyMethodStateChangedRequest**  <br>*required*|NotifyMethodStateChangedRequest|[NotifyMethodStateChangedRequest](#notifymethodstatechangedrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[SuccessResponse](#successresponse)|
|**400**|Fail or Error Response|[ErrorResponse](#errorresponse)|
|**500**|Internal Server Error|No Content|
|**503**|Service Unavailable|No Content|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-controller


#### Example HTTP request

##### Request path
```
/iam/v1/iam4case/notifyMethodStateChanged
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodInfo" : {
    "blockedUntil" : "2017-01-01T12:00:00Z",
    "expireTime" : "2018-01-01T12:00:00Z",
    "methodState" : "string",
    "methodType" : "string"
  },
  "muid" : "demo"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
}
```


##### Response 400
```json
{
  "status" : "error",
  "code" : 1001,
  "message" : "Error by specification"
}
```
</details>

<a name="notifytransactionstatechangedusingpost"></a>

<details>
<summary>notifyTransactionStateChanged</summary>

### Transaction state changed notification
```
POST /iam/v1/iam4case/notifyTransactionStateChanged
```


#### Description
Service is called at user action of confirm / reject transaction using mobile device or when last wrong attempt will block method (and cause transaction could not be confirmed); when BE cancels transaction (calling cancelTransaction), when it is expired or confirmed with calling service verifyTransactionCode, the notification is not called.


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-TRN-ID**  <br>*required*|Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.|string|
|**Body**|**notifyTransactionStateChangedRequest**  <br>*required*|NotifyTransactionStateChangedRequest|[NotifyTransactionStateChangedRequest](#notifytransactionstatechangedrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[SuccessResponse](#successresponse)|
|**400**|Fail or Error Response|[ErrorResponse](#errorresponse)|
|**500**|Internal Server Error|No Content|
|**503**|Service Unavailable|No Content|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-controller


#### Example HTTP request

##### Request path
```
/iam/v1/iam4case/notifyTransactionStateChanged
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "caseId" : "xBrvtpAW+slBUmhIBg8t9tM3WHQ2u0Z3eFQY88uHoYnfB0YcsvgLEPTvO2WB2WMRGeRoXmUEIeTcQnApAEZsDNAz/SAwKGm8meMMbvFpHfHkuJJu+YjUI/+AHh/uaMav",
  "muid" : "demo",
  "notificationDestination" : "ntf-rcv-1",
  "transactionState" : "string"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
}
```


##### Response 400
```json
{
  "status" : "error",
  "code" : 1001,
  "message" : "Error by specification"
}
```
</details>

<a name="sendmessageusingpost"></a>

<details>
<summary>sendMessage</summary>

### Send message
```
POST /iam/v1/iam4case/sendMessage
```


#### Description
Send message through defined channel to defined contact.


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-TRN-ID**  <br>*required*|Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.|string|
|**Body**|**sendMessageRequest**  <br>*required*|SendMessageRequest|[SendMessageRequest](#sendmessagerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK. In channel enumeration value ANY is not returned.|[SendMessageResponse](#sendmessageresponse)|
|**400**|Fail or Error Response|[ErrorResponse](#errorresponse)|
|**500**|Internal Server Error|No Content|
|**503**|Service Unavailable|No Content|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-controller


#### Example HTTP request

##### Request path
```
/iam/v1/iam4case/sendMessage
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "channel" : "string",
  "destination" : {
    "type" : "string",
    "value" : "demo@monetplus.cz"
  },
  "message" : {
    "locale" : {
      "country" : "string",
      "displayCountry" : "string",
      "displayLanguage" : "string",
      "displayName" : "string",
      "displayScript" : "string",
      "displayVariant" : "string",
      "extensionKeys" : [ { } ],
      "iso3Country" : "string",
      "iso3Language" : "string",
      "language" : "string",
      "script" : "string",
      "unicodeLocaleAttributes" : [ "string" ],
      "unicodeLocaleKeys" : [ "string" ],
      "variant" : "string"
    },
    "template" : "string",
    "text" : "Zpráva k odeslání"
  }
}
```


#### Example HTTP response

##### Response 200
```json
{
  "data" : {
    "channel" : "string",
    "destination" : {
      "type" : "string",
      "value" : "demo@monetplus.cz"
    }
  },
  "status" : "success"
}
```


##### Response 400
```json
{
  "status" : "error",
  "code" : 1001,
  "message" : "Error by specification"
}
```
</details>

<a name="getaliasesusingget"></a>
<details>
<summary>aliases</summary>

### Get aliases (optionally for chosen realm)
```
GET /iam/v1/iam4mep/aliases
```


#### Description
Service returns known aliases for MUID within particular realm.


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-TRN-ID**  <br>*required*|Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.|string|
|**Query**|**muid**  <br>*required*|Unique identity identifier. Required parameter.|string|
|**Query**|**realm**  <br>*optional*|Realm identifier.Returns all aliases of all realms if not specified.|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[GetAliasesResponse](#getaliasesresponse)|
|**400**|Fail or Error Response|[ErrorResponse](#errorresponse)|
|**500**|Internal Server Error|No Content|
|**503**|Service Unavailable|No Content|


#### Consumes

* `\*/*`


#### Produces

* `application/json`


#### Tags

* iam-controller


#### Example HTTP request

##### Request path
```
/iam/v1/iam4mep/aliases?muid=string
```


##### Request header
```json
"string"
```


#### Example HTTP response

##### Response 200
```json
{
  "data" : {
    "aliases" : [ {
      "alias" : "string",
      "realm" : "string",
      "type" : "string"
    } ]
  },
  "status" : "success"
}
```


##### Response 400
```json
{
  "status" : "error",
  "code" : 1001,
  "message" : "Error by specification"
}
```
</details>

<a name="identityusingpost"></a>

<details>
<summary>identity</summary>

### Get identity information
```
POST /iam/v1/iam4mep/identity
```


#### Description
Service returns defined set of information about identity.


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-TRN-ID**  <br>*required*|Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.|string|
|**Body**|**request**  <br>*required*|request|[GetIdentityRequest](#getidentityrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[GetIdentityResponse](#getidentityresponse)|
|**400**|Fail or Error Response|[ErrorResponse](#errorresponse)|
|**500**|Internal Server Error|No Content|
|**503**|Service Unavailable|No Content|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* iam-controller


#### Example HTTP request

##### Request path
```
/iam/v1/iam4mep/identity
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "alias" : {
    "alias" : "string",
    "realm" : "string",
    "type" : "string"
  },
  "applicationIdHint" : "APP_ID_HINT",
  "identityStatusRequired" : false,
  "requiredAttributes" : [ "string" ],
  "requiredMethods" : [ "string" ],
  "requiredScopes" : [ "string" ]
}
```


#### Example HTTP response

##### Response 200
```json
{
  "data" : {
    "identity" : {
      "attributes" : [ {
        "type" : "string",
        "value" : "string"
      } ],
      "grantedScopes" : [ "string" ],
      "identityState" : "string",
      "methodInfoArray" : [ {
        "blockedUntil" : "2017-01-01T12:00:00Z",
        "expireTime" : "2018-01-01T12:00:00Z",
        "methodState" : "string",
        "methodType" : "string"
      } ],
      "muid" : "string"
    }
  },
  "status" : "success"
}
```


##### Response 400
```json
{
  "status" : "error",
  "code" : 1001,
  "message" : "Error by specification"
}
```
</details>

<a name="pingusingget"></a>

<details>
<summary>ping</summary>

### IAM service ping (optionally with all dependencies)
```
GET /iam/v1/ping
```


#### Description
Verifies IAM services availability on a particular node. (This service is exposed as others on secured port (TLS connection - https) and also it is exposed on an open port for http request from load balancer.)


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-TRN-ID**  <br>*optional*|Unique identifier of executed operation. It is recommended to write this identifier to operating logs, it serves as a correlation identifier.<br>It is presumed it will not be used for ping.|string|
|**Query**|**checkDependentComponents**  <br>*optional*|True if is is required to also check availability of dependant components (e.g. DB, SMS gateway, etc.).False / not filled - do not check availability of dependant components.|boolean|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[SuccessResponse](#successresponse)|
|**400**|Fail or Error Response|[ErrorResponse](#errorresponse)|
|**500**|Internal Server Error|No Content|
|**503**|Service Unavailable|No Content|


#### Consumes

* `\*/*`


#### Produces

* `application/json`


#### Tags

* ping-controller


#### Example HTTP request

##### Request path
```
/iam/v1/ping
```


##### Request header
```json
"string"
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
}
```


##### Response 400
```json
{
  "status" : "error",
  "code" : 1001,
  "message" : "Error by specification"
}
```

</details>


<a name="definitions"></a>
## Definitions

<a name="activitycontext"></a>
### ActivityContext

|Name|Description|Schema|
|---|---|---|
|**geoLocation**  <br>*required*|**Example** : `"[geolocation](#geolocation)"`|[GeoLocation](#geolocation)|
|**ipAddress**  <br>*required*|**Example** : `"string"`|string|
|**threatFlags**  <br>*required*|**Example** : `"string"`|string|


<a name="alias"></a>
### Alias

|Name|Description|Schema|
|---|---|---|
|**alias**  <br>*optional*|**Example** : `"string"`|string|
|**realm**  <br>*optional*|**Example** : `"string"`|enum (INTERNAL, OP_GOOGLE, OP_FACEBOOK, OP_LINKEDIN, OP_MOJEID, EIDAS_NIA)|
|**type**  <br>*optional*|**Example** : `"string"`|enum (MUID, USERNAME, EMAIL, X509_SUBJ, SAM_ACCOUNT_NAME, USER_PRINCIPAL_NAME, TELEPHONE_NUMBER, GUID, OPC_SUBJ, X509_CERT, KERBEROS_PRINCIPAL_NAME)|


<a name="aliasdata"></a>
### AliasData
Required attribute of JSend envelope for 'success' and 'fail' status.


|Name|Description|Schema|
|---|---|---|
|**aliases**  <br>*required*|Alias structure conatins alias type and its value.  <br>**Example** : `[ "[alias](#alias)" ]`|< [Alias](#alias) > array|


<a name="attribute"></a>
### Attribute

|Name|Description|Schema|
|---|---|---|
|**type**  <br>*optional*|**Example** : `"string"`|enum (SUBJECT, NAME, GIVEN_NAME, FAMILY_NAME, MIDDLE_NAME, NICKNAME, PREFERRED_USERNAME, PROFILE, PICTURE, WEBSITE, EMAIL, EMAIL_VERIFIED, GENDER, BIRTHDATE, ZONEINFO, LOCALE, PHONE_NUMBER, PHONE_NUMBER_VERIFIED, ADDRESS, UPDATED_AT, EMPLOYEE_ID, ACTIVATION_CHANNEL)|
|**value**  <br>*optional*|**Example** : `"string"`|string|


<a name="character"></a>
### Character
*Type* : object


<a name="errorresponse"></a>
### ErrorResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|Numerical error code by EA.  <br>**Example** : `1001`|integer (int32)|
|**message**  <br>*optional*|Error description (e.g. SMS sending service not available).  <br>**Example** : `"Error by specification"`|string|
|**status**  <br>*required*|Required attribute of JSend envelope  <br>**Example** : `"error"`|enum (error)|


<a name="geolocation"></a>
### GeoLocation

|Name|Description|Schema|
|---|---|---|
|**latitude**  <br>*required*|**Example** : `0.0`|number (double)|
|**longitude**  <br>*required*|**Example** : `0.0`|number (double)|


<a name="getaliasesresponse"></a>
### GetAliasesResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[aliasdata](#aliasdata)"`|[AliasData](#aliasdata)|
|**status**  <br>*required*|Required attribute of JSend envelope  <br>**Example** : `"success"`|enum (success)|


<a name="getidentityrequest"></a>
### GetIdentityRequest

|Name|Description|Schema|
|---|---|---|
|**alias**  <br>*required*|**Example** : `"[alias](#alias)"`|[Alias](#alias)|
|**applicationIdHint**  <br>*optional*|Application identifier in which context is request called. Parameter is passed only when it is known in application context. IAM can process request based on knowledge of application context. Parameter is typically passed from federation processes, CASE do not pass this parameter.  <br>**Example** : `"APP_ID_HINT"`|string|
|**identityStatusRequired**  <br>*optional*|It is required that output contains information of identity state.Optional parameter - if not passed, identity state information is not required.  <br>**Example** : `false`|boolean|
|**requiredAttributes**  <br>*optional*|It is required that output contains attributes stated in array. IAM passes only known values. Optional parameter - if not passed, no attributes are required.  <br>**Example** : `[ "string" ]`|< enum (SUBJECT, NAME, GIVEN_NAME, FAMILY_NAME, MIDDLE_NAME, NICKNAME, PREFERRED_USERNAME, PROFILE, PICTURE, WEBSITE, EMAIL, EMAIL_VERIFIED, GENDER, BIRTHDATE, ZONEINFO, LOCALE, PHONE_NUMBER, PHONE_NUMBER_VERIFIED, ADDRESS, UPDATED_AT, EMPLOYEE_ID, ACTIVATION_CHANNEL) > array|
|**requiredMethods**  <br>*optional*|It is required that output contains information of method states given in array. IAM passes only known values. Optional parameter - if not passed, no method information are required.  <br>**Example** : `[ "string" ]`|< enum (PASSWORD, ACTIVATION_CODE, SMS, CM) > array|
|**requiredScopes**  <br>*optional*|Scopes/roles list which have to be checked for given identity. Optional parameter - if not passed, it is expected returning of all roles available in call context for given identity.  <br>**Example** : `[ "string" ]`|< string > array|


<a name="getidentityresponse"></a>
### GetIdentityResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[identitydata](#identitydata)"`|[IdentityData](#identitydata)|
|**status**  <br>*required*|Required attribute of JSend envelope  <br>**Example** : `"success"`|enum (success)|


<a name="identity"></a>
### Identity

|Name|Description|Schema|
|---|---|---|
|**attributes**  <br>*optional*|Identity attributes. Returned only if it was requested. Empty array is returned in case that none of requested attributes are not known.  <br>**Example** : `[ "[attribute](#attribute)" ]`|< [Attribute](#attribute) > array|
|**grantedScopes**  <br>*optional*|Scopes/roles list available in request context for given identity. If input set of requiredScopes was passed, then set of grantedScopes should not contain roles/scopes, which was not requested in input set.Empty array is returned in case that none of requested scopes/roles are available.  <br>**Example** : `[ "string" ]`|< string > array|
|**identityState**  <br>*optional*|Identity state.Returned only if it was requested.  <br>**Example** : `"string"`|enum (ACTIVE, BLOCKED, DISABLED, EXPIRED)|
|**methodInfoArray**  <br>*optional*|Information about requested methods of identity. Returned only if it was requested. Empty array is returned in case that none of requested methods are not known.  <br>**Example** : `[ "[methodinfo](#methodinfo)" ]`|< [MethodInfo](#methodinfo) > array|
|**muid**  <br>*optional*|Identity's MUID.  <br>**Example** : `"string"`|string|


<a name="identitydata"></a>
### IdentityData
Required attribute of JSend envelope for 'success' and 'fail' status.


|Name|Description|Schema|
|---|---|---|
|**identity**  <br>*optional*|**Example** : `"[identity](#identity)"`|[Identity](#identity)|


<a name="instanceinfo"></a>
### InstanceInfo

|Name|Description|Schema|
|---|---|---|
|**activityContext**  <br>*optional*|**Example** : `"[activitycontext](#activitycontext)"`|[ActivityContext](#activitycontext)|
|**blockedUntil**  <br>*optional*|format: ISO 8601 (Java 8, JSR 310)  <br>**Example** : `"2017-01-01T12:00:00Z"`|string (date-time)|
|**expireTime**  <br>*optional*|format: ISO 8601 (Java 8, JSR 310)  <br>**Example** : `"2018-01-01T12:00:00Z"`|string (date-time)|
|**instanceId**  <br>*required*|**Example** : `"string"`|string|
|**instanceState**  <br>*required*|**Example** : `"string"`|enum (ACTIVE, BLOCKED_MAN, DEACTIVATED, EXPIRED, INITIATED)|
|**methodType**  <br>*required*|**Example** : `"string"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM)|


<a name="locale"></a>
### Locale

|Name|Description|Schema|
|---|---|---|
|**country**  <br>*optional*|**Example** : `"string"`|string|
|**displayCountry**  <br>*optional*|**Example** : `"string"`|string|
|**displayLanguage**  <br>*optional*|**Example** : `"string"`|string|
|**displayName**  <br>*optional*|**Example** : `"string"`|string|
|**displayScript**  <br>*optional*|**Example** : `"string"`|string|
|**displayVariant**  <br>*optional*|**Example** : `"string"`|string|
|**extensionKeys**  <br>*optional*|**Example** : `[ "[character](#character)" ]`|< [Character](#character) > array|
|**iso3Country**  <br>*optional*|**Example** : `"string"`|string|
|**iso3Language**  <br>*optional*|**Example** : `"string"`|string|
|**language**  <br>*optional*|**Example** : `"string"`|string|
|**script**  <br>*optional*|**Example** : `"string"`|string|
|**unicodeLocaleAttributes**  <br>*optional*|**Example** : `[ "string" ]`|< string > array|
|**unicodeLocaleKeys**  <br>*optional*|**Example** : `[ "string" ]`|< string > array|
|**variant**  <br>*optional*|**Example** : `"string"`|string|


<a name="message"></a>
### Message

|Name|Description|Schema|
|---|---|---|
|**locale**  <br>*required*|Required message localization.  <br>**Example** : `"[locale](#locale)"`|[Locale](#locale)|
|**template**  <br>*required*|Template identifier. Defines template used for message formatting. Another templates could be defined when needed (especially when using FS FTA).  <br>**Example** : `"string"`|enum (DIRECT, AUTHENTICATION_OTP, ACTIVATION_CODE, ACTIVATION_CHECK_CODE)|
|**text**  <br>*required*|Code value itself.  <br>**Example** : `"Zpráva k odeslání"`|string|


<a name="messagedestination"></a>
### MessageDestination

|Name|Description|Schema|
|---|---|---|
|**type**  <br>*required*|**Example** : `"string"`|enum (EMAIL, PHONE_NUMBER, MUID, ADDRESS)|
|**value**  <br>*optional*|**Example** : `"demo@monetplus.cz"`|string|


<a name="methodinfo"></a>
### MethodInfo

|Name|Description|Schema|
|---|---|---|
|**blockedUntil**  <br>*optional*|format: ISO 8601 (Java 8, JSR 310)  <br>**Example** : `"2017-01-01T12:00:00Z"`|string (date-time)|
|**expireTime**  <br>*optional*|format: ISO 8601 (Java 8, JSR 310)  <br>**Example** : `"2018-01-01T12:00:00Z"`|string (date-time)|
|**methodState**  <br>*optional*|**Example** : `"string"`|enum (ACTIVE, BLOCKED_MAN, BLOCKED_USAGE_TEMP, BLOCKED_USAGE_PERM, DEACTIVATED)|
|**methodType**  <br>*optional*|**Example** : `"string"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM)|


<a name="notifyinstancestatechangedrequest"></a>
### NotifyInstanceStateChangedRequest

|Name|Description|Schema|
|---|---|---|
|**instanceInfo**  <br>*required*|**Example** : `"[instanceinfo](#instanceinfo)"`|[InstanceInfo](#instanceinfo)|
|**muid**  <br>*required*|Identity's MUID.  <br>**Example** : `"demo"`|string|


<a name="notifymethodstatechangedrequest"></a>
### NotifyMethodStateChangedRequest

|Name|Description|Schema|
|---|---|---|
|**methodInfo**  <br>*required*|**Example** : `"[methodinfo](#methodinfo)"`|[MethodInfo](#methodinfo)|
|**muid**  <br>*required*|Identity's MUID.  <br>**Example** : `"demo"`|string|


<a name="notifytransactionstatechangedrequest"></a>
### NotifyTransactionStateChangedRequest

|Name|Description|Schema|
|---|---|---|
|**caseId**  <br>*required*|Transaction identifier  <br>**Example** : `"xBrvtpAW+slBUmhIBg8t9tM3WHQ2u0Z3eFQY88uHoYnfB0YcsvgLEPTvO2WB2WMRGeRoXmUEIeTcQnApAEZsDNAz/SAwKGm8meMMbvFpHfHkuJJu+YjUI/+AHh/uaMav"`|string|
|**muid**  <br>*optional*|Identity's MUID.<br>This parameter do not have to be passed always. If IAM needs to know user's context, it should map it to caseId at transaction initiation.  <br>**Example** : `"demo"`|string|
|**notificationDestination**  <br>*optional*|Target for sending notification  <br>**Example** : `"ntf-rcv-1"`|string|
|**transactionState**  <br>*required*|Transaction states  <br>**Example** : `"string"`|enum (INITIATED, LOADED, EXPIRED, AUTHORIZED, FAILED, CANCELED)|


<a name="sendmessagedata"></a>
### SendMessageData
Required attribute of JSend envelope for 'success' and 'fail' status.


|Name|Description|Schema|
|---|---|---|
|**channel**  <br>*required*|Channel required for sending message. Defines required channel for sending message.  <br>**Example** : `"string"`|enum (SMS, EMAIL, LETTER, ANY)|
|**destination**  <br>*required*|**Example** : `"[messagedestination](#messagedestination)"`|[MessageDestination](#messagedestination)|


<a name="sendmessagerequest"></a>
### SendMessageRequest

|Name|Description|Schema|
|---|---|---|
|**channel**  <br>*required*|Channel required for sending message. Defines required channel for sending message.  <br>**Example** : `"string"`|enum (SMS, EMAIL, LETTER, ANY)|
|**destination**  <br>*required*|**Example** : `"[messagedestination](#messagedestination)"`|[MessageDestination](#messagedestination)|
|**message**  <br>*required*|**Example** : `"[message](#message)"`|[Message](#message)|


<a name="sendmessageresponse"></a>
### SendMessageResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[sendmessagedata](#sendmessagedata)"`|[SendMessageData](#sendmessagedata)|
|**status**  <br>*required*|Required attribute of JSend envelope  <br>**Example** : `"success"`|enum (success)|


<a name="successresponse"></a>
### SuccessResponse

|Name|Description|Schema|
|---|---|---|
|**status**  <br>*required*|Required attribute of JSend envelope  <br>**Example** : `"success"`|enum (success)|





