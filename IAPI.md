# Product IAPI APIs v1


<a name="overview"></a>
## Overview
This is a specification of APIs of IDPort version IAPI.

[Swagger YAML](files/iapi.yaml)

### Version information
*Version* : 1.0


### License information
*License* : © Monet+, a.s.  
*License URL* : https://idport.cz/  


### URI scheme
*Host* : ${BASE_URL}  
*BasePath* : /case-iapi


### Tags

* case-iapi-rest-controller : IAPI Rest Controller for CASE




<a name="paths"></a>
## Paths

<a name="activateinstanceusingpost"></a>

<details>
<summary>activateInstance</summary>

### activateInstance
```
POST /v1/activateInstance
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[ActivateInstanceRequest](#activateinstancerequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendActivateInstanceResponse](#jsendactivateinstanceresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/activateInstance
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa",
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "instanceInfo" : ""
  }
}
```

</details>

<a name="activatemethodusingpost"></a>

<details>
<summary>activateMethod</summary>

### activateMethod
```
POST /v1/activateMethod
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[ActivateMethodRequest](#activatemethodrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendActivateMethodResponse](#jsendactivatemethodresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/activateMethod
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodSpecific" : {
    "algType" : 2
  },
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "methodSpecific" : ""
  }
}
```

</details>

<a name="getactivationcodeusingpost"></a>

<details>
<summary>getActivationCode</summary>

### getActivationCode
```
POST /v1/activationCode
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[GetActivationCodeRequest](#getactivationcoderequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendGetActivationCodeResponse](#jsendgetactivationcoderesponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/activationCode
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "code" : "240537",
    "qrData" : "UVI1fDF8QTAzNDk0QkV8Y2cydDFAbW9uZXRwbHVzLmN6fDIzNzQyMQ==",
    "userId" : "cg2t1@monetplus.cz"
  }
}
```

</details>

<a name="blockinstanceusingpost"></a>

<details>
<summary>blockInstance</summary>

### blockInstance
```
POST /v1/blockInstance
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[BlockInstanceRequest](#blockinstancerequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendBlockInstanceResponse](#jsendblockinstanceresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/blockInstance
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa",
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : { }
}
```

</details>

<a name="blockmethodusingpost"></a>

<details>
<summary>blockMethod</summary>

### blockMethod
```
POST /v1/blockMethod
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[BlockMethodRequest](#blockmethodrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendBlockMethodResponse](#jsendblockmethodresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/blockMethod
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : { }
}
```

</details>

<a name="canceltransactionusingpost"></a>

<details>
<summary>cancelTransaction</summary>

### cancelTransaction
```
POST /v1/cancelTransaction
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[CancelTransactionRequest](#canceltransactionrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendCancelTransactionResponse](#jsendcanceltransactionresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/cancelTransaction
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "caseId" : "41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf",
  "muid" : "cg2t1",
  "reason" : "SWAGGER test"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : { }
}
```

</details>

<a name="deactivateinstanceusingpost"></a>

<details>
<summary>deactivateInstance</summary>

### deactivateInstance
```
POST /v1/deactivateInstance
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[DeactivateInstanceRequest](#deactivateinstancerequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendDeactivateInstanceResponse](#jsenddeactivateinstanceresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/deactivateInstance
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa",
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : { }
}
```

</details>

<a name="deactivatemethodusingpost"></a>

<details>
<summary>deactivateMethod</summary>

### deactivateMethod
```
POST /v1/deactivateMethod
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[DeactivateMethodRequest](#deactivatemethodrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendDeactivateMethodResponse](#jsenddeactivatemethodresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/deactivateMethod
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : { }
}
```

</details>

<a name="initiateinstanceusingpost"></a>

<details>
<summary>initiateInstance</summary>

### initiateInstance
```
POST /v1/initiateInstance
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[InitiateInstanceRequest](#initiateinstancerequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendInitiateInstanceResponse](#jsendinitiateinstanceresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/initiateInstance
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodSpecific" : {
    "value" : "BRS2IIsHA/vX+burYewoRgi+DMXvOb+wabBiUMtNNPM="
  },
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "name" : "Swagger instance test name",
  "tenant" : "Monet+",
  "validTo" : "2018-07-13T09:28:01Z"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "instanceInfo" : ""
  }
}
```

</details>

<a name="initiatetransactionusingpost"></a>

<details>
<summary>initiateTransaction</summary>

### initiateTransaction
```
POST /v1/initiateTransaction
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[InitiateTransactionRequest](#initiatetransactionrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendInitiateTransactionResponse](#jsendinitiatetransactionresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/initiateTransaction
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "notificationDestination" : "test destination",
  "operationType" : "AUTHENTICATION",
  "processingOptions" : {
    "authorizationFlow" : "ONLINE_OFFLINE",
    "offlineChallenge" : "QR"
  },
  "tenant" : "Monet+",
  "transactionData" : {
    "data" : "PFdZU0lXWVMgeG1sbnM9Imh0dHA6Ly9tZXAubW9uZXRwbHVzLmN6IiB4bWxuczp4c2k9Imh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hLWluc3RhbmNlIiB2ZXJzaW9uPSIxLjIiIHhzaTpzY2hlbWFMb2NhdGlvbj0iaHR0cDovL21lcC5tb25ldHBsdXMuY3ogbWVwX3d5c2l3eXNfMV8yLnhzZCI+DQoJPHQ+DQoJCTxsdlNwZWMgbD0iTsOhemV2IHRyYW5zYWtjZSIgbHdzPSIiIHdzPSIiPlDFmWlobMOhxaFlbsOtIGRvIGFwbGlrYWNlPC9sdlNwZWM+DQoJCTxsdiBpZD0iQVBQX0lEIiBsPSJBcGxpa2FjZSI+QkxVRTwvbHY+DQoJCTxsdiBpZD0iVFJBTlNBQ1RJT05fSUQiIGw9IklEIG9wZXJhY2UiPjE2MDcyNjAwMDAwMDA1NzwvbHY+DQoJCTxsdiBpZD0iQVBQTElDQVRJT05fTkFNRSIgbD0iTsOhemV2IGFwbGlrYWNlIj5CTFVFPC9sdj4NCgkJPGx2IGlkPSJUSU1FU1RBTVAiIGw9IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiPjI2LjA3LjIwMTYgMTU6MjQ6MjA8L2x2Pg0KCQk8bHYgaWQ9IkNBU0VfTkFNRSIgbD0iTsOhemV2IHRyYW5zYWtjZSI+UMWZaWhsw6HFoWVuw60gZG8gYXBsaWthY2U8L2x2Pg0KCTwvdD4NCjwvV1lTSVdZUz4=",
    "locale" : "cs",
    "template" : "AUTHENTICATION"
  },
  "type" : "PIN",
  "validity" : "2020-10-10T05:05:05.235Z"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "caseId" : "41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf",
    "methodSpecific" : {
      "salt" : "5dpn/LfE8uoVqoTc+v5ujE1ftnVxhtJ0GkCPZQr37pY=",
      "cipherPublicKey" : "MIHfMA0GCSqGSIb3DQEBAQUAA4HNADCByQKBwQCbA+nA4Oyfe4OiFeYGRK8O02+q3ObJ3IZPhYw7SJ5ULhygpZNhIcL5X0c1c2/yHuVoD7PKmoguQUu5Jj5uRC2ovvC8+X+xPRfohrhw8IXQ/DJC8AqRifCCUWshL8qzA4NNzIDIcMG+gLstSHdcMt6+opQb7AemGPfKiWVYw8wsTI9omkfT5QeMWTGJjBD38DFTLzEua/E56lm4MKDM4rk2PxD0Va0h2aZG7T0F6RwqhM7YYLhbc9LVwr840U9/EfUCAwEAAQ==",
      "algType" : 2,
      "nonce" : "l9ned9tLn4hpytmcXjLS2hiYcs85iPDwM6Kx5QRxiPoNilzlAi8BoDxt7YJ/nQ1o"
    }
  }
}
```

</details>

<a name="getmethodinfousingpost"></a>

<details>
<summary>getMethodInfo</summary>

### getMethodInfo
```
POST /v1/methodInfo
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[GetMethodInfoRequest](#getmethodinforequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendGetMethodInfoResponse](#jsendgetmethodinforesponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/methodInfo
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodTypes" : [ "PASSWORD" ],
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "methodInfo" : [ {
      "methodType" : "PASSWORD",
      "state" : "ACTIVE",
      "activeInstances" : 1,
      "instances" : [ {
        "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa",
        "state" : "ACTIVE",
        "instanceName" : "Swagger instance test name"
      }, {
        "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwb",
        "state" : "INITIATED",
        "instanceName" : "Swagger instance test name 2"
      } ],
      "failedAttempts" : 0,
      "remainingAttempts" : 3
    } ]
  }
}
```

</details>

<a name="getmethodparamsusingpost"></a>

<details>
<summary>getMethodParams</summary>

### getMethodParams
```
POST /v1/methodParams
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[GetMethodParamsRequest](#getmethodparamsrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendGetMethodParamsResponse](#jsendgetmethodparamsresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/methodParams
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "methodSpecific" : {
      "algType" : 2,
      "salt" : "5dpn/LfE8uoVqoTc+v5ujE1ftnVxhtJ0GkCPZQr37pY="
    }
  }
}
```

</details>

<a name="pingusingget"></a>

<details>
<summary>ping</summary>

### ping
```
GET /v1/ping
```


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[IdPortCaseResponse](#idportcaseresponse)|


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/ping
```


#### Example HTTP response

##### Response 200
```json
{
  "result" : {
    "code" : 0,
    "errorSpecificData" : {
      "data" : "object",
      "wrapperName" : "string"
    },
    "message" : "string"
  }
}
```

</details>

<a name="setinstancepropertyusingpost"></a>

<details>
<summary>setInstanceProperty</summary>

### setInstanceProperty
```
POST /v1/setInstanceProperty
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[SetInstancePropertyRequest](#setinstancepropertyrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendSetInstancePropertyResponse](#jsendsetinstancepropertyresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/setInstanceProperty
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa",
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "name" : "Swagger instance test name",
  "tenant" : "Monet+",
  "validTo" : "2018-07-13T09:28:01Z"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : { }
}
```

</details>

<a name="gettransactionstateusingpost"></a>

<details>
<summary>getTransactionState</summary>

### getTransactionState
```
POST /v1/transactionState
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[GetTransactionStateRequest](#gettransactionstaterequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendGetTransactionStateResponse](#jsendgettransactionstateresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/transactionState
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "caseId" : "41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf",
  "muid" : "cg2t1"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "muid" : "string",
    "state" : "INITIATED"
  }
}
```

</details>

<a name="unblockinstanceusingpost"></a>

<details>
<summary>unblockInstance</summary>

### unblockInstance
```
POST /v1/unblockInstance
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[UnblockInstanceRequest](#unblockinstancerequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendUnblockInstanceResponse](#jsendunblockinstanceresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/unblockInstance
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa",
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : { }
}
```

</details>

<a name="unblockmethodusingpost"></a>

<details>
<summary>unblockMethod</summary>

### unblockMethod
```
POST /v1/unblockMethod
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[UnblockMethodRequest](#unblockmethodrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendUnblockMethodResponse](#jsendunblockmethodresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/unblockMethod
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : { }
}
```

</details>

<a name="verifytransactionusingpost"></a>

<details>
<summary>verifyTransaction</summary>

### verifyTransaction
```
POST /v1/verifyTransaction
```


#### Parameters

|Type|Name|Description|Schema|Default|
|---|---|---|---|---|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|X-CHANNEL-ID|string|`"1"`|
|**Header**|**X-TRN-ID**  <br>*optional*|X-TRN-ID|string|`"2"`|
|**Body**|**req**  <br>*required*|req|[VerifyTransactionRequest](#verifytransactionrequest)||


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[JSendVerifyTransactionResponse](#jsendverifytransactionresponse)|


#### Consumes

* `application/json;charset=UTF-8`


#### Produces

* `application/json;charset=UTF-8`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/verifyTransaction
```


##### Request header
```json
"string"
```


##### Request body
```json
{
  "caseId" : "41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf",
  "chap" : {
    "authProtocol" : 1,
    "challenge" : "MzM5MjA1",
    "response" : "MzM5MjA1",
    "username" : "cg2t1"
  },
  "code" : "kuxejDzuNbSh1z6VGzYqo7Bv90IpfRavzGfxBYN9yl6D549zaSawq6+Cb0RDQLUz+vpFCgPBMHs73AQO1TpkVCACO/XiDfAf6P2ad61pPlXN02+L6fARtxXcOqowuM5AdPQioV4Byo1/guSjsT/BGNL0MpIjw5NgMtpB5NNw24+2PYx+8lzZM25NPTNaylTJNXBiCL3kBV/p68hc2p4EDzSSRjgA0uTH1oNMIqyNXXPOFGCKU9RSylrBnwLpCUkq",
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success",
  "data" : {
    "instanceInfo" : ""
  }
}
```




</details>


<a name="definitions"></a>
## Definitions

<a name="activateinstancerequest"></a>
### ActivateInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="activateinstanceresponse"></a>
### ActivateInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**instanceInfo**  <br>*optional*|**Example** : `""`|string|


<a name="activatemethodrequest"></a>
### ActivateMethodRequest

|Name|Description|Schema|
|---|---|---|
|**methodSpecific**  <br>*optional*|**Example** : `{<br>  "algType" : 2<br>}`|object|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="activatemethodresponse"></a>
### ActivateMethodResponse

|Name|Description|Schema|
|---|---|---|
|**methodSpecific**  <br>*optional*|**Example** : `""`|string|


<a name="blockinstancerequest"></a>
### BlockInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="blockinstanceresponse"></a>
### BlockInstanceResponse
*Type* : object


<a name="blockmethodrequest"></a>
### BlockMethodRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="blockmethodresponse"></a>
### BlockMethodResponse
*Type* : object


<a name="canceltransactionrequest"></a>
### CancelTransactionRequest

|Name|Description|Schema|
|---|---|---|
|**caseId**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf"`|string (byte)|
|**muid**  <br>*optional*|it is empty for the case of an anonymous transaction  <br>**Example** : `"cg2t1"`|string|
|**reason**  <br>*optional*|**Example** : `"SWAGGER test"`|string|


<a name="canceltransactionresponse"></a>
### CancelTransactionResponse
*Type* : object


<a name="chap"></a>
### Chap

|Name|Description|Schema|
|---|---|---|
|**authProtocol**  <br>*required*|**Example** : `1`|integer (int64)|
|**challenge**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"MzM5MjA1"`|string (byte)|
|**response**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"MzM5MjA1"`|string (byte)|
|**username**  <br>*required*|**Example** : `"cg2t1"`|string|


<a name="deactivateinstancerequest"></a>
### DeactivateInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="deactivateinstanceresponse"></a>
### DeactivateInstanceResponse
*Type* : object


<a name="deactivatemethodrequest"></a>
### DeactivateMethodRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="deactivatemethodresponse"></a>
### DeactivateMethodResponse
*Type* : object


<a name="errordata"></a>
### ErrorData

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"object"`|object|
|**wrapperName**  <br>*optional*|**Example** : `"string"`|string|


<a name="getactivationcoderequest"></a>
### GetActivationCodeRequest

|Name|Description|Schema|
|---|---|---|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="getactivationcoderesponse"></a>
### GetActivationCodeResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `"240537"`|string|
|**qrData**  <br>*optional*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"UVI1fDF8QTAzNDk0QkV8Y2cydDFAbW9uZXRwbHVzLmN6fDIzNzQyMQ=="`|string (byte)|
|**userId**  <br>*optional*|**Example** : `"cg2t1@monetplus.cz"`|string|


<a name="getmethodinforequest"></a>
### GetMethodInfoRequest

|Name|Description|Schema|
|---|---|---|
|**methodTypes**  <br>*required*|**Example** : `[ "PASSWORD" ]`|< enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT) > array|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="getmethodinforesponse"></a>
### GetMethodInfoResponse

|Name|Description|Schema|
|---|---|---|
|**methodInfo**  <br>*optional*|**Example** : `[ {<br>  "methodType" : "PASSWORD",<br>  "state" : "ACTIVE",<br>  "activeInstances" : 1,<br>  "instances" : [ {<br>    "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa",<br>    "state" : "ACTIVE",<br>    "instanceName" : "Swagger instance test name"<br>  }, {<br>    "instanceId" : "PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwb",<br>    "state" : "INITIATED",<br>    "instanceName" : "Swagger instance test name 2"<br>  } ],<br>  "failedAttempts" : 0,<br>  "remainingAttempts" : 3<br>} ]`|< [MethodInfo](#methodinfo) > array|


<a name="getmethodparamsrequest"></a>
### GetMethodParamsRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="getmethodparamsresponse"></a>
### GetMethodParamsResponse

|Name|Description|Schema|
|---|---|---|
|**methodSpecific**  <br>*optional*|**Example** : `{<br>  "algType" : 2,<br>  "salt" : "5dpn/LfE8uoVqoTc+v5ujE1ftnVxhtJ0GkCPZQr37pY="<br>}`|object|


<a name="gettransactionstaterequest"></a>
### GetTransactionStateRequest

|Name|Description|Schema|
|---|---|---|
|**caseId**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf"`|string (byte)|
|**muid**  <br>*optional*|it is empty for the case of an anonymous transaction  <br>**Example** : `"cg2t1"`|string|


<a name="gettransactionstateresponse"></a>
### GetTransactionStateResponse

|Name|Description|Schema|
|---|---|---|
|**muid**  <br>*optional*|**Example** : `"string"`|string|
|**state**  <br>*optional*|**Example** : `"INITIATED"`|enum (INITIATED, LOADED, EXPIRED, AUTHORIZED, FAILED, CANCELED)|


<a name="idportcaseresponse"></a>
### IdPortCaseResponse

|Name|Description|Schema|
|---|---|---|
|**result**  <br>*optional*|**Example** : `"[result](#result)"`|[Result](#result)|


<a name="initiateinstancerequest"></a>
### InitiateInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**methodSpecific**  <br>*optional*|depends on MethodType  <br>**Example** : `{<br>  "value" : "BRS2IIsHA/vX+burYewoRgi+DMXvOb+wabBiUMtNNPM="<br>}`|object|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**name**  <br>*optional*|**Example** : `"Swagger instance test name"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|
|**validTo**  <br>*optional*|**Example** : `"2018-07-13T09:28:01Z"`|string (date-time)|


<a name="initiateinstanceresponse"></a>
### InitiateInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**instanceInfo**  <br>*optional*|**Example** : `""`|string|


<a name="initiatetransactionrequest"></a>
### InitiateTransactionRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, SMS, CM)|
|**muid**  <br>*optional*|the anonymous transaction is established if MUID is missing  <br>**Example** : `"cg2t1"`|string|
|**notificationDestination**  <br>*optional*|**Example** : `"test destination"`|string|
|**operationType**  <br>*optional*|**Example** : `"AUTHENTICATION"`|enum (AUTHENTICATION, AUTHORIZATION)|
|**processingOptions**  <br>*optional*|**Example** : `"[processingoptions](#processingoptions)"`|[ProcessingOptions](#processingoptions)|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|
|**transactionData**  <br>*optional*|**Example** : `"[transactiondata](#transactiondata)"`|[TransactionData](#transactiondata)|
|**type**  <br>*optional*|for CM only  <br>**Example** : `"PIN"`|enum (PIN, NO_PIN, ALT_SECRET, INFORMATION_MESSAGE)|
|**validity**  <br>*optional*|use the appropriate timestamp  <br>**Example** : `"2020-10-10T05:05:05.235Z"`|string (date-time)|


<a name="initiatetransactionresponse"></a>
### InitiateTransactionResponse

|Name|Description|Schema|
|---|---|---|
|**caseId**  <br>*optional*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf"`|string (byte)|
|**methodSpecific**  <br>*optional*|**Example** : `{<br>  "salt" : "5dpn/LfE8uoVqoTc+v5ujE1ftnVxhtJ0GkCPZQr37pY=",<br>  "cipherPublicKey" : "MIHfMA0GCSqGSIb3DQEBAQUAA4HNADCByQKBwQCbA+nA4Oyfe4OiFeYGRK8O02+q3ObJ3IZPhYw7SJ5ULhygpZNhIcL5X0c1c2/yHuVoD7PKmoguQUu5Jj5uRC2ovvC8+X+xPRfohrhw8IXQ/DJC8AqRifCCUWshL8qzA4NNzIDIcMG+gLstSHdcMt6+opQb7AemGPfKiWVYw8wsTI9omkfT5QeMWTGJjBD38DFTLzEua/E56lm4MKDM4rk2PxD0Va0h2aZG7T0F6RwqhM7YYLhbc9LVwr840U9/EfUCAwEAAQ==",<br>  "algType" : 2,<br>  "nonce" : "l9ned9tLn4hpytmcXjLS2hiYcs85iPDwM6Kx5QRxiPoNilzlAi8BoDxt7YJ/nQ1o"<br>}`|object|


<a name="jsendactivateinstanceresponse"></a>
### JSendActivateInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[activateinstanceresponse](#activateinstanceresponse)"`|[ActivateInstanceResponse](#activateinstanceresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendactivatemethodresponse"></a>
### JSendActivateMethodResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[activatemethodresponse](#activatemethodresponse)"`|[ActivateMethodResponse](#activatemethodresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendblockinstanceresponse"></a>
### JSendBlockInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[blockinstanceresponse](#blockinstanceresponse)"`|[BlockInstanceResponse](#blockinstanceresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendblockmethodresponse"></a>
### JSendBlockMethodResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[blockmethodresponse](#blockmethodresponse)"`|[BlockMethodResponse](#blockmethodresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendcanceltransactionresponse"></a>
### JSendCancelTransactionResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[canceltransactionresponse](#canceltransactionresponse)"`|[CancelTransactionResponse](#canceltransactionresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsenddeactivateinstanceresponse"></a>
### JSendDeactivateInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[deactivateinstanceresponse](#deactivateinstanceresponse)"`|[DeactivateInstanceResponse](#deactivateinstanceresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsenddeactivatemethodresponse"></a>
### JSendDeactivateMethodResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[deactivatemethodresponse](#deactivatemethodresponse)"`|[DeactivateMethodResponse](#deactivatemethodresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendgetactivationcoderesponse"></a>
### JSendGetActivationCodeResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[getactivationcoderesponse](#getactivationcoderesponse)"`|[GetActivationCodeResponse](#getactivationcoderesponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendgetmethodinforesponse"></a>
### JSendGetMethodInfoResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[getmethodinforesponse](#getmethodinforesponse)"`|[GetMethodInfoResponse](#getmethodinforesponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendgetmethodparamsresponse"></a>
### JSendGetMethodParamsResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[getmethodparamsresponse](#getmethodparamsresponse)"`|[GetMethodParamsResponse](#getmethodparamsresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendgettransactionstateresponse"></a>
### JSendGetTransactionStateResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[gettransactionstateresponse](#gettransactionstateresponse)"`|[GetTransactionStateResponse](#gettransactionstateresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendinitiateinstanceresponse"></a>
### JSendInitiateInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[initiateinstanceresponse](#initiateinstanceresponse)"`|[InitiateInstanceResponse](#initiateinstanceresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendinitiatetransactionresponse"></a>
### JSendInitiateTransactionResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[initiatetransactionresponse](#initiatetransactionresponse)"`|[InitiateTransactionResponse](#initiatetransactionresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendsetinstancepropertyresponse"></a>
### JSendSetInstancePropertyResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[setinstancepropertyresponse](#setinstancepropertyresponse)"`|[SetInstancePropertyResponse](#setinstancepropertyresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendunblockinstanceresponse"></a>
### JSendUnblockInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[unblockinstanceresponse](#unblockinstanceresponse)"`|[UnblockInstanceResponse](#unblockinstanceresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendunblockmethodresponse"></a>
### JSendUnblockMethodResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[unblockmethodresponse](#unblockmethodresponse)"`|[UnblockMethodResponse](#unblockmethodresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="jsendverifytransactionresponse"></a>
### JSendVerifyTransactionResponse

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*optional*|**Example** : `"[verifytransactionresponse](#verifytransactionresponse)"`|[VerifyTransactionResponse](#verifytransactionresponse)|
|**status**  <br>*optional*|**Example** : `"success"`|string|


<a name="methodinfo"></a>
### MethodInfo

|Name|Description|Schema|
|---|---|---|
|**activeInstances**  <br>*optional*|**Example** : `0`|integer (int32)|
|**blockedUntil**  <br>*optional*|**Example** : `"string"`|string (date-time)|
|**failedAttempts**  <br>*optional*|**Example** : `0`|integer (int32)|
|**instances**  <br>*optional*|**Example** : `[ "object" ]`|< object > array|
|**methodType**  <br>*optional*|**Example** : `"string"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**remainingAttempts**  <br>*optional*|**Example** : `0`|integer (int32)|
|**state**  <br>*optional*|**Example** : `"string"`|enum (ACTIVE, BLOCKED_MAN, BLOCKED_USAGE_TEMP, BLOCKED_USAGE_PERM, DEACTIVATED)|


<a name="processingoptions"></a>
### ProcessingOptions

|Name|Description|Schema|
|---|---|---|
|**authorizationFlow**  <br>*optional*|**Example** : `"ONLINE_OFFLINE"`|enum (ONLINE, OFFLINE, ONLINE_OFFLINE)|
|**offlineChallenge**  <br>*optional*|**Example** : `"QR"`|enum (QR, NONE, QR_NONE)|


<a name="result"></a>
### Result

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**errorSpecificData**  <br>*optional*|**Example** : `"[errordata](#errordata)"`|[ErrorData](#errordata)|
|**message**  <br>*optional*|**Example** : `"string"`|string|


<a name="setinstancepropertyrequest"></a>
### SetInstancePropertyRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**name**  <br>*optional*|**Example** : `"Swagger instance test name"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|
|**validTo**  <br>*optional*|**Example** : `"2018-07-13T09:28:01Z"`|string (date-time)|


<a name="setinstancepropertyresponse"></a>
### SetInstancePropertyResponse
*Type* : object


<a name="transactiondata"></a>
### TransactionData
it depends on methodType (for SMS and CM is required, for PWD isn't


|Name|Description|Schema|
|---|---|---|
|**data**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"PFdZU0lXWVMgeG1sbnM9Imh0dHA6Ly9tZXAubW9uZXRwbHVzLmN6IiB4bWxuczp4c2k9Imh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hLWluc3RhbmNlIiB2ZXJzaW9uPSIxLjIiIHhzaTpzY2hlbWFMb2NhdGlvbj0iaHR0cDovL21lcC5tb25ldHBsdXMuY3ogbWVwX3d5c2l3eXNfMV8yLnhzZCI+DQoJPHQ+DQoJCTxsdlNwZWMgbD0iTsOhemV2IHRyYW5zYWtjZSIgbHdzPSIiIHdzPSIiPlDFmWlobMOhxaFlbsOtIGRvIGFwbGlrYWNlPC9sdlNwZWM+DQoJCTxsdiBpZD0iQVBQX0lEIiBsPSJBcGxpa2FjZSI+QkxVRTwvbHY+DQoJCTxsdiBpZD0iVFJBTlNBQ1RJT05fSUQiIGw9IklEIG9wZXJhY2UiPjE2MDcyNjAwMDAwMDA1NzwvbHY+DQoJCTxsdiBpZD0iQVBQTElDQVRJT05fTkFNRSIgbD0iTsOhemV2IGFwbGlrYWNlIj5CTFVFPC9sdj4NCgkJPGx2IGlkPSJUSU1FU1RBTVAiIGw9IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiPjI2LjA3LjIwMTYgMTU6MjQ6MjA8L2x2Pg0KCQk8bHYgaWQ9IkNBU0VfTkFNRSIgbD0iTsOhemV2IHRyYW5zYWtjZSI+UMWZaWhsw6HFoWVuw60gZG8gYXBsaWthY2U8L2x2Pg0KCTwvdD4NCjwvV1lTSVdZUz4="`|string (byte)|
|**locale**  <br>*required*|ISO 639-1  <br>**Example** : `"cs"`|string|
|**template**  <br>*required*|**Example** : `"AUTHENTICATION"`|string|


<a name="unblockinstancerequest"></a>
### UnblockInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="unblockinstanceresponse"></a>
### UnblockInstanceResponse
*Type* : object


<a name="unblockmethodrequest"></a>
### UnblockMethodRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="unblockmethodresponse"></a>
### UnblockMethodResponse
*Type* : object


<a name="verifytransactionrequest"></a>
### VerifyTransactionRequest

|Name|Description|Schema|
|---|---|---|
|**caseId**  <br>*required*|it is get from /initiateTransaction response  <br>**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf"`|string (byte)|
|**chap**  <br>*optional*|**Example** : `"[chap](#chap)"`|[Chap](#chap)|
|**code**  <br>*optional*|it is computed from /initiateTransaction response  <br>**Example** : `"kuxejDzuNbSh1z6VGzYqo7Bv90IpfRavzGfxBYN9yl6D549zaSawq6+Cb0RDQLUz+vpFCgPBMHs73AQO1TpkVCACO/XiDfAf6P2ad61pPlXN02+L6fARtxXcOqowuM5AdPQioV4Byo1/guSjsT/BGNL0MpIjw5NgMtpB5NNw24+2PYx+8lzZM25NPTNaylTJNXBiCL3kBV/p68hc2p4EDzSSRjgA0uTH1oNMIqyNXXPOFGCKU9RSylrBnwLpCUkq"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="verifytransactionresponse"></a>
### VerifyTransactionResponse

|Name|Description|Schema|
|---|---|---|
|**instanceInfo**  <br>*optional*|**Example** : `""`|string|





