
# idport-case-iapi-docker


<a name="overview"></a>
## Overview

### Version information
[Swagger YAML](files/iapi.yaml)
*Version* : 1.4.0-SNAPSHOT


### Contact information
*Contact* : Monet+


### URI scheme
*Host* : ${BASE_URL}  
*BasePath* : /


### Tags

* case-iapi-rest-controller : IAPI Rest Controller for CASE




<a name="paths"></a>
## Paths

<a name="accesscaseusingget"></a>

<details>
<summary>accessCase</summary>

### accessCase
```
GET /v1/accessCase
```


#### Parameters

|Type|Name|Schema|
|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*|string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*|string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*|string|
|**Header**|**X-TRN-ID**  <br>*optional*|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[AccessCaseResponse](#accesscaseresponse)|


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/accessCase
```


##### Request header
```json
"13485792783"
```


#### Example HTTP response

##### Response 200
```json
{
  "status": "success",
  "data": {
    "tenant": "idport",
    "list": [
      {
        "id": "blockingRules",
        "type": "readwrite"
      },
      {
        "id": "blockMethod",
        "type": "onbehalfof"
      },
      {
        "id": "blockInstance",
        "type": "onbehalfof"
      },
      {
        "id": "deactivateMethod",
        "type": "onbehalfof"
      },
      {
        "id": "deactivateInstance",
        "type": "onbehalfof"
      },
      {
        "id": "initiateInstance",
        "type": "onbehalfof"
      },
      {
        "id": "setInstanceProperty",
        "type": "onbehalfof"
      },
      {
        "id": "getActivationCode",
        "type": "onbehalfof"
      },
      {
        "id": "activateInstance",
        "type": "onbehalfof"
      },
      {
        "id": "activateMethod",
        "type": "onbehalfof"
      },
      {
        "id": "unblockInstance",
        "type": "onbehalfof"
      },
      {
        "id": "unblockMethod",
        "type": "onbehalfof"
      },
      {
        "id": "getMethodInfo",
        "type": "onbehalfof"
      }
    ]
  }
}
```

</details>

<a name="activateinstanceusingpost"></a>

<details>
<summary>activateInstance</summary>

### activateInstance
```
POST /v1/activateInstance
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[ActivateInstanceRequest](#activateinstancerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[ActivateInstanceResponse](#activateinstanceresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/activateInstance
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "instanceId": "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
  "methodType": "PASSWORD",
  "muid": "64728948",
  "tenant": "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "data": {
    "instanceInfo": {
      "@type": "cz.monetplus.idport.component.model.InstanceInfo",
      "instanceId": "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
      "state": "ACTIVE",
      "instanceName": "LGE LG-H440n"
    }
  },
  "status": "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[ActivateMethodRequest](#activatemethodrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[ActivateMethodResponse](#activatemethodresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/activateMethod
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "methodSpecific" : {
    "algType" : 2
  },
  "methodType" : "PASSWORD",
  "muid" : "64728948",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json5
{
  "data": {
    "methodSpecific": {
      "@class": "cz.monetplus.idport.component.model.ActivationProperties$PwdMethodActivationProperties",
      "algType": 2,
      "salt": "ZyzptbmtG7VnA9621BbhcsWMAVFp6BKkHwK0FqxmB3U="
    }
  },
  "status": "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[GetActivationCodeRequest](#getactivationcoderequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[GetActivationCodeResponse](#getactivationcoderesponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/activationCode
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "muid" : "64728948",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "data" : {
    "code" : "240537",
    "qrData" : "UVI1fDF8QTAzNDk0QkV8Y2cydDFAbW9uZXRwbHVzLmN6fDIzNzQyMQ==",
    "userId" : "cg2t1@monetplus.cz"
  },
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[BlockInstanceRequest](#blockinstancerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[BlockInstanceResponse](#blockinstanceresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/blockInstance
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "instanceId" : "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
  "methodType" : "PASSWORD",
  "muid" : "64728948",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[BlockMethodRequest](#blockmethodrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[BlockMethodResponse](#blockmethodresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/blockMethod
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "methodType" : "PASSWORD",
  "muid" : "64728948",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[CancelTransactionRequest](#canceltransactionrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[CancelTransactionResponse](#canceltransactionresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/cancelTransaction
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "caseId" : "41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf",
  "muid" : "64728948",
  "reason" : "SWAGGER test",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[DeactivateInstanceRequest](#deactivateinstancerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[DeactivateInstanceResponse](#deactivateinstanceresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/deactivateInstance
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "instanceId" : "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
  "methodType" : "PASSWORD",
  "muid" : "64728948",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[DeactivateMethodRequest](#deactivatemethodrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[DeactivateMethodResponse](#deactivatemethodresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/deactivateMethod
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "methodType" : "PASSWORD",
  "muid" : "64728948",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[InitiateInstanceRequest](#initiateinstancerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[InitiateInstanceResponse](#initiateinstanceresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/initiateInstance
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "methodSpecific": {
    "value": "RDzNDcHmmvrE/qWKYQx0v494ZllOKwMaex+YNr1dpgs="
  },
  "methodType" : "PASSWORD",
  "muid" : "64728948",
  "name" : "Swagger instance test name",
  "tenant" : "Monet+",
  "validTo" : "2018-07-13T09:28:01Z"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "data": {
    "instanceInfo": {
      "@type": "cz.monetplus.idport.component.model.InstanceInfo",
      "instanceId": "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
      "state": "ACTIVE",
      "instanceName": "LGE LG-H440n"
    }
  },
  "status": "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[InitiateTransactionRequest](#initiatetransactionrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[InitiateTransactionResponse](#initiatetransactionresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/initiateTransaction
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "notificationDestination" : "IAM",
  "operationType" : "AUTHENTICATION",
  "processingOptions" : {
    "authorizationFlow" : "ONLINE_OFFLINE",
    "offlineChallenge" : "QR"
  },
  "tenant" : "Monet+",
  "transactionData" : {
    "data" : "U1RYMCVUUk5fSUQlJVRSTl9USU1FJVMwJENBU0VNb2JpbGUgdGVjaG5pY2FsIHRyYW5zYWN0aW9uJCo=",
    "locale" : "cs",
    "template" : "AUTHENTICATION"
  },
  "type" : "PIN",
  "validity" : "2018-07-17T12:44:10.173Z"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "data": {
    "caseId": "41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf",
    "encryptionHeader": {
      "alg": "ECDH-ES",
      "enc": "A256GCM",
      "epk": {
        "crv": "P-521",
        "kid": "e482445b-9276-4dcd-b602-d55fa3c03d05",
        "kty": "EC",
        "x": "AImgIrUIo4jouXSYc6KDkGFrbCoVYN0bB9m7UmSW_32rIeQvbyKd2tke2YagMePvNm50lQyb4JHWBQXPgXq6Cgzx",
        "y": "ALl3_-nmRaQIB8yNy09wP6WsbYJWsHRuJVOY40kXADjNDWzendO1E_gOR1gNr0J5W5aVMIbbWglRxt4XMl1t_PIT"
      }
    },
    "expiration": {
      "seconds": 600,
      "timestamp": "2018-07-17T12:44:10.173Z"
    },
    "methodSpecific": {
      "salt": "ZyzptbmtG7VnA9621BbhcsWMAVFp6BKkHwK0FqxmB3U=",
      "cipherPublicKey": "MIHfMA0GCSqGSIb3DQEBAQUAA4HNADCByQKBwQCbA+nA4Oyfe4OiFeYGRK8O02+q3ObJ3IZPhYw7SJ5ULhygpZNhIcL5X0c1c2/yHuVoD7PKmoguQUu5Jj5uRC2ovvC8+X+xPRfohrhw8IXQ/DJC8AqRifCCUWshL8qzA4NNzIDIcMG+gLstSHdcMt6+opQb7AemGPfKiWVYw8wsTI9omkfT5QeMWTGJjBD38DFTLzEua/E56lm4MKDM4rk2PxD0Va0h2aZG7T0F6RwqhM7YYLhbc9LVwr840U9/EfUCAwEAAQ==",
      "algType": 2,
      "nonce": "l9ned9tLn4hpytmcXjLS2hiYcs85iPDwM6Kx5QRxiPoNilzlAi8BoDxt7YJ/nQ1o"
    }
  },
  "status": "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[GetMethodInfoRequest](#getmethodinforequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[GetMethodInfoResponse](#getmethodinforesponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/methodInfo
```


##### Request header
```json
"13485792783"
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
  "data" : {
    "methodInfo" : [ {
      "methodType" : "PASSWORD",
      "state" : "ACTIVE",
      "activeInstances" : 1,
      "instances" : [ {
        "@type":  "cz.monetplus.idport.component.model.InstanceInfo",
        "instanceId" : "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
        "state" : "ACTIVE",
        "instanceName" : "LGE LG-H440n"
      }, {
        "instanceId" : "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3_2",
        "state" : "INITIATED",
        "instanceName" : "LGE LG-H440n_2"
      } ],
      "failedAttempts" : 0,
      "remainingAttempts" : 3
    } ]
  },
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[GetMethodParamsRequest](#getmethodparamsrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[GetMethodParamsResponse](#getmethodparamsresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/methodParams
```


##### Request header
```json
"13485792783"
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
```json5
{
  "data" : {
    "methodSpecific" : {                  // this example is PASSWORD method specific
      "algType" : 2,
      "salt" : "ZyzptbmtG7VnA9621BbhcsWMAVFp6BKkHwK0FqxmB3U="
      "complexity": {                     // optional, based on method configuration
        "minLength": 5,
        "maxLength": 8,
        "requiresDigits": true,
        "requiresUppercaseLetters": true,
        "requiresLowercaseLetters": true,
        "requiresOtherCharacters": true
      }
    }
  },
  "status" : "success"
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


#### Parameters

|Type|Name|Schema|
|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*|string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*|string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*|string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*|string|
|**Header**|**X-TRN-ID**  <br>*optional*|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[IdportCaseResponse](#idportcaseresponse)|


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/ping
```


##### Request header
```json
"13485792783"
```


#### Example HTTP response

##### Response 200
```json
{
  "status": "success",
  "data": {
    "details": [
      {
        "resource": "APP",
        "code": 0,
        "detail": {
          "version": "1.3.0",
          "module": "IDPORT - CASE IAPI Docker Module"
        }
      },
      {
        "resource": "DB",
        "code": 0
      },
      {
        "resource": "CASECore",
        "code": 0
      }
    ]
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[SetInstancePropertyRequest](#setinstancepropertyrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[SetInstancePropertyResponse](#setinstancepropertyresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/setInstanceProperty
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "instanceId" : "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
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
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[GetTransactionStateRequest](#gettransactionstaterequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[GetTransactionStateResponse](#gettransactionstateresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/transactionState
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "caseId" : "41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "data" : {
    "state" : "INITIATED"
  },
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[UnblockInstanceRequest](#unblockinstancerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[UnblockInstanceResponse](#unblockinstanceresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/unblockInstance
```


##### Request header
```json
"13485792783"
```


##### Request body
```json
{
  "instanceId" : "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
  "methodType" : "PASSWORD",
  "muid" : "cg2t1",
  "tenant" : "Monet+"
}
```


#### Example HTTP response

##### Response 200
```json
{
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[UnblockMethodRequest](#unblockmethodrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[UnblockMethodResponse](#unblockmethodresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/unblockMethod
```


##### Request header
```json
"13485792783"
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
  "status" : "success"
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

|Type|Name|Description|Schema|
|---|---|---|---|
|**Header**|**X-APP-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-CHANNEL-ID**  <br>*optional*||string|
|**Header**|**X-FORWARDED-FOR**  <br>*optional*||string|
|**Header**|**X-SSO-SESSION-ID**  <br>*optional*||string|
|**Header**|**X-TRN-ID**  <br>*optional*||string|
|**Body**|**req**  <br>*required*|req|[VerifyTransactionRequest](#verifytransactionrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[VerifyTransactionResponse](#verifytransactionresponse)|


#### Consumes

* `application/json`


#### Produces

* `application/json`


#### Tags

* case-iapi-rest-controller


#### Example HTTP request

##### Request path
```
/v1/verifyTransaction
```


##### Request header
```json
"13485792783"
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
  "data": {
    "instanceInfo": {
      "@type": "cz.monetplus.idport.component.model.InstanceInfo",
      "instanceId": "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",
      "state": "ACTIVE",
      "instanceName": "LGE LG-H440n",
      "lastAccess": "2021-06-07T09:13:47.123758Z"
    }
  },
  "status": "success"
}
```




</details>


<a name="definitions"></a>
## Definitions

<a name="accesscaseresponse"></a>
### AccessCaseResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[accesscaseresponse-data](#accesscaseresponse-data)"`|[AccessCaseResponse.Data](#accesscaseresponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="accesscaseresponse-data"></a>
### AccessCaseResponse.Data

|Name|Description|Schema|
|---|---|---|
|**list**  <br>*optional*|**Example** : `[ "[componentaccess](#componentaccess)" ]`|< [ComponentAccess](#componentaccess) > array|
|**tenant**  <br>*required*|**Example** : `"Monet+"`|string|


<a name="activateinstancerequest"></a>
### ActivateInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="activateinstanceresponse"></a>
### ActivateInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[activateinstanceresponse-data](#activateinstanceresponse-data)"`|[ActivateInstanceResponse.Data](#activateinstanceresponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="activateinstanceresponse-data"></a>
### ActivateInstanceResponse.Data

|Name|Description|Schema|
|---|---|---|
|**instanceInfo**  <br>*optional*|**Example** : `"[instanceinfo](#instanceinfo)"`|[InstanceInfo](#instanceinfo)|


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
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[activatemethodresponse-data](#activatemethodresponse-data)"`|[ActivateMethodResponse.Data](#activatemethodresponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="activatemethodresponse-data"></a>
### ActivateMethodResponse.Data

|Name|Description|Schema|
|---|---|---|
|**instanceInfo**  <br>*optional*|**Example** : `"[instanceinfo](#instanceinfo)"`|[InstanceInfo](#instanceinfo)|
|**methodSpecific**  <br>*optional*|**Example** : `"[activationproperties](#activationproperties)"`|[ActivationProperties](#activationproperties)|


<a name="activationproperties"></a>
### ActivationProperties

|Name|Description|Schema|
|---|---|---|
|**id**  <br>*optional*|**Example** : `"string"`|string|


<a name="blockinstancerequest"></a>
### BlockInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="blockinstanceresponse"></a>
### BlockInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="blockmethodrequest"></a>
### BlockMethodRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="blockmethodresponse"></a>
### BlockMethodResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="canceltransactionrequest"></a>
### CancelTransactionRequest

|Name|Description|Schema|
|---|---|---|
|**caseId**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf"`|string (byte)|
|**muid**  <br>*optional*|it is empty for the case of an anonymous transaction  <br>**Example** : `"cg2t1"`|string|
|**reason**  <br>*optional*|**Example** : `"SWAGGER test"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="canceltransactionresponse"></a>
### CancelTransactionResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="chap"></a>
### Chap

|Name|Description|Schema|
|---|---|---|
|**authProtocol**  <br>*required*|**Example** : `1`|integer (int64)|
|**challenge**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"MzM5MjA1"`|string (byte)|
|**response**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"MzM5MjA1"`|string (byte)|
|**username**  <br>*required*|**Example** : `"cg2t1"`|string|


<a name="character"></a>
### Character
*Type* : object


<a name="componentaccess"></a>
### ComponentAccess

|Name|Description|Schema|
|---|---|---|
|**id**  <br>*required*|**Example** : `"string"`|string|
|**type**  <br>*required*|**Example** : `"string"`|string|


<a name="deactivateinstancerequest"></a>
### DeactivateInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="deactivateinstanceresponse"></a>
### DeactivateInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="deactivatemethodrequest"></a>
### DeactivateMethodRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="deactivatemethodresponse"></a>
### DeactivateMethodResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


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
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[getactivationcoderesponse-data](#getactivationcoderesponse-data)"`|[GetActivationCodeResponse.Data](#getactivationcoderesponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="getactivationcoderesponse-data"></a>
### GetActivationCodeResponse.Data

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
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[getmethodinforesponse-data](#getmethodinforesponse-data)"`|[GetMethodInfoResponse.Data](#getmethodinforesponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="getmethodinforesponse-data"></a>
### GetMethodInfoResponse.Data

|Name|Description|Schema|
|---|---|---|
|**methodInfo**  <br>*optional*|**Example** : `[ {<br>  "methodType" : "PASSWORD",<br>  "state" : "ACTIVE",<br>  "activeInstances" : 1,<br>  "instances" : [ {<br>    "instanceId" : "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3",<br>    "state" : "ACTIVE",<br>    "instanceName" : "Swagger instance test name"<br>  }, {<br>    "instanceId" : "9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3_2",<br>    "state" : "INITIATED",<br>    "instanceName" : "Swagger instance test name_2"<br>  } ],<br>  "failedAttempts" : 0,<br>  "remainingAttempts" : 3<br>} ]`|< [MethodInfo](#methodinfo) > array|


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
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[getmethodparamsresponse-data](#getmethodparamsresponse-data)"`|[GetMethodParamsResponse.Data](#getmethodparamsresponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="getmethodparamsresponse-data"></a>
### GetMethodParamsResponse.Data

|Name|Description|Schema|
|---|---|---|
|**methodSpecific**  <br>*optional*|**Example** : `{<br>  "algType" : 2,<br>  "salt" : "ZyzptbmtG7VnA9621BbhcsWMAVFp6BKkHwK0FqxmB3U="<br>}`|object|


<a name="gettransactionstaterequest"></a>
### GetTransactionStateRequest

|Name|Description|Schema|
|---|---|---|
|**caseId**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf"`|string (byte)|
|**muid**  <br>*optional*|it is empty for the case of an anonymous transaction  <br>**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="gettransactionstateresponse"></a>
### GetTransactionStateResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[gettransactionstateresponse-data](#gettransactionstateresponse-data)"`|[GetTransactionStateResponse.Data](#gettransactionstateresponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="gettransactionstateresponse-data"></a>
### GetTransactionStateResponse.Data

|Name|Description|Schema|
|---|---|---|
|**muid**  <br>*optional*|**Example** : `"cg2t1"`|string|
|**state**  <br>*required*|**Example** : `"INITIATED"`|enum (INITIATED, LOADED, EXPIRED, AUTHORIZED, FAILED, CANCELED)|


<a name="idportcaseresponse"></a>
### IdportCaseResponse
*Type* : object


<a name="initiateinstancerequest"></a>
### InitiateInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**methodSpecific**  <br>*optional*|depends on MethodType  <br>**Example** : `"object"`|object|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**name**  <br>*optional*|**Example** : `"Swagger instance test name"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|
|**validTo**  <br>*optional*|**Example** : `"2018-07-13T09:28:01Z"`|string (date-time)|


<a name="initiateinstanceresponse"></a>
### InitiateInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[initiateinstanceresponse-data](#initiateinstanceresponse-data)"`|[InitiateInstanceResponse.Data](#initiateinstanceresponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="initiateinstanceresponse-data"></a>
### InitiateInstanceResponse.Data

|Name|Description|Schema|
|---|---|---|
|**instanceInfo**  <br>*required*|**Example** : `"[instanceinfo](#instanceinfo)"`|[InstanceInfo](#instanceinfo)|


<a name="initiatetransactionrequest"></a>
### InitiateTransactionRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, SMS, CM)|
|**muid**  <br>*optional*|it is empty for the case of an anonymous transaction  <br>**Example** : `"cg2t1"`|string|
|**notificationDestination**  <br>*optional*|**Example** : `"IAM"`|string|
|**operationType**  <br>*optional*|**Example** : `"AUTHENTICATION"`|enum (AUTHENTICATION, AUTHORIZATION)|
|**processingOptions**  <br>*optional*|**Example** : `"[processingoptions](#processingoptions)"`|[ProcessingOptions](#processingoptions)|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|
|**transactionData**  <br>*optional*|**Example** : `"[transactiondata](#transactiondata)"`|[TransactionData](#transactiondata)|
|**type**  <br>*optional*|**Example** : `"PIN"`|enum (PIN, NO_PIN, INFORMATION_MESSAGE, ALT_SECRET_ACTIVATION)|
|**validity**  <br>*optional*|use the appropriate timestamp  <br>**Example** : `"2018-07-17T12:44:10.173Z"`|string (date-time)|


<a name="initiatetransactionresponse"></a>
### InitiateTransactionResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[initiatetransactionresponse-data](#initiatetransactionresponse-data)"`|[InitiateTransactionResponse.Data](#initiatetransactionresponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="initiatetransactionresponse-data"></a>
### InitiateTransactionResponse.Data

|Name|Description|Schema|
|---|---|---|
|**caseId**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf"`|string (byte)|
|**methodSpecific**  <br>*optional*|**Example** : `{<br>  "salt" : "ZyzptbmtG7VnA9621BbhcsWMAVFp6BKkHwK0FqxmB3U=",<br>  "cipherPublicKey" : "MIHfMA0GCSqGSIb3DQEBAQUAA4HNADCByQKBwQCbA+nA4Oyfe4OiFeYGRK8O02+q3ObJ3IZPhYw7SJ5ULhygpZNhIcL5X0c1c2/yHuVoD7PKmoguQUu5Jj5uRC2ovvC8+X+xPRfohrhw8IXQ/DJC8AqRifCCUWshL8qzA4NNzIDIcMG+gLstSHdcMt6+opQb7AemGPfKiWVYw8wsTI9omkfT5QeMWTGJjBD38DFTLzEua/E56lm4MKDM4rk2PxD0Va0h2aZG7T0F6RwqhM7YYLhbc9LVwr840U9/EfUCAwEAAQ==",<br>  "algType" : 2,<br>  "nonce" : "l9ned9tLn4hpytmcXjLS2hiYcs85iPDwM6Kx5QRxiPoNilzlAi8BoDxt7YJ/nQ1o"<br>}`|object|


<a name="instanceinfo"></a>
### InstanceInfo

|Name|Description|Schema|
|---|---|---|
|**activated**  <br>*optional*|**Example** : `"string"`|string (date-time)|
|**blocked**  <br>*optional*|**Example** : `"string"`|string (date-time)|
|**deactivated**  <br>*optional*|**Example** : `"string"`|string (date-time)|
|**instanceId**  <br>*optional*|**Example** : `"string"`|string|
|**instanceName**  <br>*optional*|**Example** : `"string"`|string|
|**lastAccess**  <br>*optional*|**Example** : `"string"`|string (date-time)|
|**state**  <br>*optional*|**Example** : `"string"`|enum (ACTIVE, BLOCKED_MAN, DEACTIVATED, EXPIRED, INITIATED)|
|**validTo**  <br>*optional*|**Example** : `"string"`|string (date-time)|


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


<a name="setinstancepropertyrequest"></a>
### SetInstancePropertyRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**name**  <br>*optional*|**Example** : `"Swagger instance test name"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|
|**validTo**  <br>*optional*|**Example** : `"2018-07-13T09:28:01Z"`|string (date-time)|


<a name="setinstancepropertyresponse"></a>
### SetInstancePropertyResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="transactiondata"></a>
### TransactionData

|Name|Description|Schema|
|---|---|---|
|**data**  <br>*required*|**Pattern** : `"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==\|[A-Za-z0-9+/]{3}=)?$"`  <br>**Example** : `"U1RYMCVUUk5fSUQlJVRSTl9USU1FJVMwJENBU0VNb2JpbGUgdGVjaG5pY2FsIHRyYW5zYWN0aW9uJCo="`|string (byte)|
|**locale**  <br>*required*|ISO 639-1  <br>**Example** : `"[locale](#locale)"`|[Locale](#locale)|
|**template**  <br>*required*|**Example** : `"AUTHENTICATION"`|string|


<a name="unblockinstancerequest"></a>
### UnblockInstanceRequest

|Name|Description|Schema|
|---|---|---|
|**instanceId**  <br>*required*|**Example** : `"9e67b9e786c8a156b6135107841ed44c12e93420be366a02ba91f6fd0efc84c3"`|string|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="unblockinstanceresponse"></a>
### UnblockInstanceResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="unblockmethodrequest"></a>
### UnblockMethodRequest

|Name|Description|Schema|
|---|---|---|
|**methodType**  <br>*required*|**Example** : `"PASSWORD"`|enum (PASSWORD, ACTIVATION_CODE, SMS, CM, SPNEGO, TLS_CLIENT)|
|**muid**  <br>*required*|**Example** : `"cg2t1"`|string|
|**tenant**  <br>*optional*|**Example** : `"Monet+"`|string|


<a name="unblockmethodresponse"></a>
### UnblockMethodResponse

|Name|Description|Schema|
|---|---|---|
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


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
|**code**  <br>*optional*|**Example** : `0`|integer (int32)|
|**data**  <br>*optional*|**Example** : `"[verifytransactionresponse-data](#verifytransactionresponse-data)"`|[VerifyTransactionResponse.Data](#verifytransactionresponse-data)|
|**message**  <br>*optional*|**Example** : `"string"`|string|
|**status**  <br>*optional*|**Example** : `"string"`|enum (success, fail, error)|


<a name="verifytransactionresponse-data"></a>
### VerifyTransactionResponse.Data

|Name|Description|Schema|
|---|---|---|
|**instanceInfo**  <br>*optional*|**Example** : `"[instanceinfo](#instanceinfo)"`|[InstanceInfo](#instanceinfo)|
|**method**  <br>*optional*|**Example** : `"[methodinfo](#methodinfo)"`|[MethodInfo](#methodinfo)|





