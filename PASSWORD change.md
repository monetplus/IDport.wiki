# PASSWORD change

This flow describes how to change password with already active PASSWORD method.
1. [Get method parameters](#get-method-parameters) **`IAPI/methodParams`**
2. [Calculate password hash](#calculate-password-hash)
3. [Initiate instance of PASSWORD method](#initiate-instance-of-password-method) **`IAPI/initiateInstance`**
4. [Activate instance of PASSWORD method](#activate-instance-of-password-method) **`IAPI/activateInstance`**

### Get method parameters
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
      "salt": "8A8+J6yWXZj8kWFuMvibzbkVNUiLUg/Rj/89sXgRddA="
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
    "value": "oO623umSfmVtTs/hfkSy6e4HezB24Uokjq26OxeH9SM="
  },
  "name": "JMTest - 2018/12/04 12:01:07.337"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "PASSWORD:cg2t1:3c8fa7a3-b2d9-4b2d-857a-73b8354ad43c",
      "state": "INITIATED",
      "instanceName": "JMTest - 2018/12/04 12:01:07.337"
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
  "instanceId": "PASSWORD:cg2t1:3c8fa7a3-b2d9-4b2d-857a-73b8354ad43c"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "PASSWORD:cg2t1:3c8fa7a3-b2d9-4b2d-857a-73b8354ad43c",
      "state": "ACTIVE",
      "instanceName": "JMTest - 2018/12/04 12:01:07.337"
    }
  }
}
```
