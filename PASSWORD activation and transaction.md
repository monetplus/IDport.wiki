# PASSWORD activation and transaction

This flow describes how to activate PASSWORD method and initiate and verify transaction.
1. [Activate method PASSWORD](#activate-method-password) **`IAPI/activateMethod`**
2. [Get method parameters](#get-method-parameters) **`IAPI/methodParams`**
3. [Calculate password hash](#calculate-password-hash)
4. [Initiate instance of PASSWORD method](#initiate-instance-of-password-method) **`IAPI/initiateInstance`**
5. [Activate instance of PASSWORD method](#activate-instance-of-password-method) **`IAPI/activateInstance`**
6. [Initiate login with password](#initiate-login-with-password) **`IAPI/initiateTransaction`**
7. [Calculate crypto with password](#calculate-crypto-with-password)
8. [Verify PASSWORD transaction](#verify-password-transaction) **`IAPI/verifyTransaction`**

### Activate method PASSWORD
* the PASSWORD method must be activated at first
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |
| `methodSpecific.algType` | algorithm type for calculation of password hash and transaction verification code |  false |  2 |

* REST API callback:
**`IAPI/activateMethod`**
```
POST http://${BASE_URL}/case-iapi/v1/activateMethod
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "methodSpecific": {
    "algType": 2
  }
}
{
  "status": "success",
  "data": {
    "methodSpecific": {
      "algType": 2,
      "salt": "i8dRMzSTe4mZOqxnLn0yXbmLNd5WXibN0SPJ8FowTns="
    }
  }
}
```
### Get method parameters
* optional step
* obtaining method specific parameters
  * eg. `salt` for `algType = 2`
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/methodParams`**
```
POST http://${BASE_URL}/case-iapi/v1/methodParams
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD"
}
{
  "status": "success",
  "data": {
    "methodSpecific": {
      "algType": 2,
      "salt": "i8dRMzSTe4mZOqxnLn0yXbmLNd5WXibN0SPJ8FowTns="
    }
  }
}
```
### Calculate password hash
* for `algType = 2`
  * calculation of `password hash = sha256(salt||password)` where `password` is password supplied by user and `salt` is parameter `.data.methodSpecific.salt` from **`IAPI/activateMethod`** response.
### Initiate instance of PASSWORD method
* creating instance in INITIATED state and saving the password hash
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `name` | instance friendly name |  true |  Swagger instance test name |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |
| `methodSpecific.value` | base64-encoded password hash (according to algorithm type) |  true |  BRS2IIsHA/vX+burYewoRgi+DMXvOb+wabBiUMtNNPM= |

* REST API callback:
**`IAPI/initiateInstance`**
```
POST http://${BASE_URL}/case-iapi/v1/initiateInstance
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "methodSpecific": {
    "value": "kFP+K5R4aNn6CSneNUOn2UQX5nYn+IN8/eu/ZlPP3hw="
  },
  "name": "JMTest - 2018/11/20 01:51:46.968"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "PASSWORD:cg2t1:d169bf7b-d51a-48db-ad59-9bb85bd233a0",
      "state": "INITIATED",
      "instanceName": "JMTest - 2018/11/20 01:51:46.968"
    }
  }
}
```
### Activate instance of PASSWORD method
* confirmation of activation and transition of instance state to ACTIVE
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `instanceId` | instance identifier |  false |  PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/activateInstance`**
```
POST http://${BASE_URL}/case-iapi/v1/activateInstance
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "instanceId": "PASSWORD:cg2t1:d169bf7b-d51a-48db-ad59-9bb85bd233a0"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "PASSWORD:cg2t1:d169bf7b-d51a-48db-ad59-9bb85bd233a0",
      "state": "ACTIVE",
      "instanceName": "JMTest - 2018/11/20 01:51:46.968"
    }
  }
}
```
### Initiate login with password
* initiate transaction for specified `muid` and `methodType = PASSWORD`
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodType` | type of used method |  false |  ["PASSWORD","SMS","CM"] |
| `muid` | user identifier |  true |  cg2t1 |
| `operationType` | type of initiated transaction, deafault value is AUTHORIZATION |  true |  ["AUTHENTICATION","AUTHORIZATION"] |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |
| `type` | secret that can be used for transaction verification, secrets hierarchy: PIN > ALT_SECRET > NO_PIN, stronger secret can be used always, default value is PIN |  true |  ["PIN","NO_PIN","ALT_SECRET"] |
| `processingOptions.authorizationFlow` | distinguishes how the transaction can be verified, default value is ONLINE_OFFLINE |  true |  ["ONLINE","OFFLINE","ONLINE_OFFLINE"] |
| `transactionData.data` | WYSIWYS transaction data (base64-encoded) |  false |  PFdZU0lXWVMgeG1sbnM9Imh0dHA6Ly9tZXAubW9uZXRwbHVzLmN6IiB4bWxuczp4c2k9Imh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hLWluc3RhbmNlIiB2ZXJzaW9uPSIxLjIiIHhzaTpzY2hlbWFMb2NhdGlvbj0iaHR0cDovL21lcC5tb25ldHBsdXMuY3ogbWVwX3d5c2l3eXNfMV8yLnhzZCI+DQoJPHQ+DQoJCTxsdlNwZWMgbD0iTsOhemV2IHRyYW5zYWtjZSIgbHdzPSIiIHdzPSIiPlDFmWlobMOhxaFlbsOtIGRvIGFwbGlrYWNlPC9sdlNwZWM+DQoJCTxsdiBpZD0iQVBQX0lEIiBsPSJBcGxpa2FjZSI+QkxVRTwvbHY+DQoJCTxsdiBpZD0iVFJBTlNBQ1RJT05fSUQiIGw9IklEIG9wZXJhY2UiPjE2MDcyNjAwMDAwMDA1NzwvbHY+DQoJCTxsdiBpZD0iQVBQTElDQVRJT05fTkFNRSIgbD0iTsOhemV2IGFwbGlrYWNlIj5CTFVFPC9sdj4NCgkJPGx2IGlkPSJUSU1FU1RBTVAiIGw9IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiPjI2LjA3LjIwMTYgMTU6MjQ6MjA8L2x2Pg0KCQk8bHYgaWQ9IkNBU0VfTkFNRSIgbD0iTsOhemV2IHRyYW5zYWtjZSI+UMWZaWhsw6HFoWVuw60gZG8gYXBsaWthY2U8L2x2Pg0KCTwvdD4NCjwvV1lTSVdZUz4= |
| `transactionData.locale` | language code according to ISO 639-1 |  false |  cs |
| `transactionData.template` | transformation template |  false |  AUTHENTICATION |

* REST API callback:
**`IAPI/initiateTransaction`**
```
POST http://${BASE_URL}/case-iapi/v1/initiateTransaction
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "operationType": "AUTHENTICATION",
  "transactionData": {
    "data": "PFdZU0lXWVMgeG1sbnM9Imh0dHA6Ly9tZXAubW9uZXRwbHVzLmN6IiB4bWxuczp4c2k9Imh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hLWluc3RhbmNlIiB2ZXJzaW9uPSIxLjIiIHhzaTpzY2hlbWFMb2NhdGlvbj0iaHR0cDovL21lcC5tb25ldHBsdXMuY3ogbWVwX3d5c2l3eXNfMV8yLnhzZCI+DQoJPHQ+DQoJCTxsdlNwZWMgbD0iTsOhemV2IHRyYW5zYWtjZSIgbHdzPSIiIHdzPSIiPlDFmWlobMOhxaFlbsOtIGRvIGFwbGlrYWNlPC9sdlNwZWM+DQoJCTxsdiBpZD0iQVBQX0lEIiBsPSJBcGxpa2FjZSI+QkxVRTwvbHY+DQoJCTxsdiBpZD0iVFJBTlNBQ1RJT05fSUQiIGw9IklEIG9wZXJhY2UiPjE2MDcyNjAwMDAwMDA1NzwvbHY+DQoJCTxsdiBpZD0iQVBQTElDQVRJT05fTkFNRSIgbD0iTsOhemV2IGFwbGlrYWNlIj5CTFVFPC9sdj4NCgkJPGx2IGlkPSJUSU1FU1RBTVAiIGw9IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiPjI2LjA3LjIwMTYgMTU6MjQ6MjA8L2x2Pg0KCQk8bHYgaWQ9IkNBU0VfTkFNRSIgbD0iTsOhemV2IHRyYW5zYWtjZSI+UMWZaWhsw6HFoWVuw60gZG8gYXBsaWthY2U8L2x2Pg0KCTwvdD4NCjwvV1lTSVdZUz4=",
    "locale": "cs",
    "template": "AUTHENTICATION"
  },
  "type": "ACTIVATION",
  "processingOptions": {
    "authorizationFlow": "ONLINE_OFFLINE"
  }
}
{
  "status": "success",
  "data": {
    "caseId": "ioJMdiOlv8ladOa25XBc4eENvNJXeHOIn8BJQDkirVaMObZRRYESLXWeBgwJhHscNRPIwvLvKlDgysMdhSN8GQBRHL9g6a/IPfunB3BLc/vxzp6nqR3dAT0KnFUPCzfo",
    "methodSpecific": {
      "salt": "i8dRMzSTe4mZOqxnLn0yXbmLNd5WXibN0SPJ8FowTns=",
      "cipherPublicKey": "MIHfMA0GCSqGSIb3DQEBAQUAA4HNADCByQKBwQCbA+nA4Oyfe4OiFeYGRK8O02+q3ObJ3IZPhYw7SJ5ULhygpZNhIcL5X0c1c2/yHuVoD7PKmoguQUu5Jj5uRC2ovvC8+X+xPRfohrhw8IXQ/DJC8AqRifCCUWshL8qzA4NNzIDIcMG+gLstSHdcMt6+opQb7AemGPfKiWVYw8wsTI9omkfT5QeMWTGJjBD38DFTLzEua/E56lm4MKDM4rk2PxD0Va0h2aZG7T0F6RwqhM7YYLhbc9LVwr840U9/EfUCAwEAAQ==",
      "algType": 2,
      "nonce": "XukU21fN4T4XeyCtLbZBSa2vlfwzhXgYetdV+oHO1bykNLIGgtNo9yfvHiqQzYc4"
    }
  }
}
```
### Calculate crypto with password
* for `algType = 2`
  * calculation of `transaction verification code = sha256(sha256(salt||password)||nonce)` where `password` is password supplied by user, `salt` is parameter `.data.methodSpecific.salt` from **`IAPI/activateMethod`** response and `nonce` is parameter `.data.methodSpecific.nonce` from **`IAPI/intiateTransaction`** response.
### Verify PASSWORD transaction
* transaction verification with `code` = transaction verification code calculated with cryptography in previous step
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `caseId` | transaction identifier |  false |  41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf |
| `code` | transaction verification code |  false |  kuxejDzuNbSh1z6VGzYqo7Bv90IpfRavzGfxBYN9yl6D549zaSawq6+Cb0RDQLUz+vpFCgPBMHs73AQO1TpkVCACO/XiDfAf6P2ad61pPlXN02+L6fARtxXcOqowuM5AdPQioV4Byo1/guSjsT/BGNL0MpIjw5NgMtpB5NNw24+2PYx+8lzZM25NPTNaylTJNXBiCL3kBV/p68hc2p4EDzSSRjgA0uTH1oNMIqyNXXPOFGCKU9RSylrBnwLpCUkq |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/verifyTransaction`**
```
POST http://${BASE_URL}/case-iapi/v1/verifyTransaction
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "caseId": "ioJMdiOlv8ladOa25XBc4eENvNJXeHOIn8BJQDkirVaMObZRRYESLXWeBgwJhHscNRPIwvLvKlDgysMdhSN8GQBRHL9g6a/IPfunB3BLc/vxzp6nqR3dAT0KnFUPCzfo",
  "code": "XDjFToB9QQxyRoxsg+LVqgrZ2ECJmknjcJtpkS5/2vnrIz3kp9pOwTzOYMsCYA9vuK53T7oTgCvdnsGHSW1NGDYrhT3BVDKpxIVtPrT9myjgxODFaVzGBICrHwnj5ORiVd/yq7OFK43tLT9gPXcsSohvHQ2X9JYj/6XC8k08gxGpCahIuMM94K6n6EDk/orQAb/KwVwnty7VMMO/Y6dqECPoSbfnRtIhSmBgYXr5RxWHA4/w9C/hLLQl5f57h7ja"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "PASSWORD:cg2t1:d169bf7b-d51a-48db-ad59-9bb85bd233a0",
      "state": "ACTIVE",
      "instanceName": "JMTest - 2018/11/20 01:51:46.968",
      "lastAccess": "2018-11-20T00:51:47Z"
    }
  }
}
```
