1. [IAPI - methodInfo](#iapi---methodinfo) **`IAPI/methodInfo`**
2. [IAPI - blockInstance](#iapi---blockinstance) **`IAPI/blockInstance`**
3. [IAPI - unblockInstance](#iapi---unblockinstance) **`IAPI/unblockInstance`**
4. [IAPI - deactivateInstance](#iapi---deactivateinstance) **`IAPI/deactivateInstance`**
5. [IAPI - blockMethod](#iapi---blockmethod) **`IAPI/blockMethod`**
6. [IAPI - unblockMethod](#iapi---unblockmethod) **`IAPI/unblockMethod`**
7. [IAPI - deactivateMethod](#iapi---deactivatemethod) **`IAPI/deactivateMethod`**

### IAPI - methodInfo
* get information about state and blocking rules of specified method types
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodTypes` | array of types of used methods |  false |  ["PASSWORD"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/methodInfo`**
```
POST http://${BASE_URL}/case-iapi/v1/methodInfo
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodTypes": [
    "PASSWORD"
  ]
}
{
  "status": "success",
  "data": {
    "methodInfo": [
      {
        "methodType": "PASSWORD",
        "state": "ACTIVE",
        "activeInstances": 0,
        "instances": [],
        "failedAttempts": 0,
        "remainingAttempts": 3
      }
    ]
  }
}
```
### IAPI - blockInstance
* manually block specified instance
* method state remains unchanged
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `instanceId` | instance identifier |  false |  PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/blockInstance`**
```
POST http://${BASE_URL}/case-iapi/v1/blockInstance
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "instanceId": "PASSWORD:cg2t1:6fd32920-f27c-4a19-ad7d-5e0458d5fab5"
}
{
  "status": "success",
  "data": {}
}
```
### IAPI - unblockInstance
* unblock specified instance
* method state remains unchanged
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `instanceId` | instance identifier |  false |  PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/unblockInstance`**
```
POST http://${BASE_URL}/case-iapi/v1/unblockInstance
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "instanceId": "PASSWORD:cg2t1:6fd32920-f27c-4a19-ad7d-5e0458d5fab5"
}
{
  "status": "success",
  "data": {}
}
```
### IAPI - deactivateInstance
* deactivate specified instance
* deactivated instance cannot be re-activated
* method state remains unchanged
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `instanceId` | instance identifier |  false |  PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/deactivateInstance`**
```
POST http://${BASE_URL}/case-iapi/v1/deactivateInstance
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "instanceId": "PASSWORD:cg2t1:6fd32920-f27c-4a19-ad7d-5e0458d5fab5"
}
{
  "status": "success",
  "data": {}
}
```
### IAPI - blockMethod
* manually block method
* instances state remains unchanged but their usage is limited
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/blockMethod`**
```
POST http://${BASE_URL}/case-iapi/v1/blockMethod
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD"
}
{
  "status": "success",
  "data": {}
}
```
### IAPI - unblockMethod
* unblock method
* instances state remains unchanged
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/unblockMethod`**
```
POST http://${BASE_URL}/case-iapi/v1/unblockMethod
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD"
}
{
  "status": "success",
  "data": {}
}
```
### IAPI - deactivateMethod
* deactivate method
* all usable instances are deactivated
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/deactivateMethod`**
```
POST http://${BASE_URL}/case-iapi/v1/deactivateMethod
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD"
}
{
  "status": "success",
  "data": {}
}
```
