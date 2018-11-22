# PASSWORD activation

This flow describes how to activate PASSWORD method.
1. [Activate method PASSWORD](#activate-method-password) **`IAPI/activateMethod`**
2. [Get method parameters](#get-method-parameters) **`IAPI/methodParams`**
3. [Calculate password hash](#calculate-password-hash)
4. [Initiate instance of PASSWORD method](#initiate-instance-of-password-method) **`IAPI/initiateInstance`**
5. [Activate instance of PASSWORD method](#activate-instance-of-password-method) **`IAPI/activateInstance`**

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
