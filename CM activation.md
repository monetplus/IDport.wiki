# CM activation

This flow describes steps need to be done prior activation of the first instance of mobile application.
1. [Activate method CM](#activate-method-cm) **`IAPI/activateMethod`**
2. [Activate method ACTIVATION_CODE](#activate-method-activation_code) **`IAPI/activateMethod`**
3. [Get activation code](#get-activation-code) **`IAPI/activationCode`**
4. [Activation flow in mobile app](#activation-flow-in-mobile-app)

### Activate method CM
* the CM method must be activated at first to be allowed to activate mobile instances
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
  "methodType": "CM",
  "methodSpecific": {
    "algType": 2
  }
}
{
  "status": "success",
  "data": {
    "methodSpecific": {
      "salt": "1VEb7Rlsi8N8TFLBqAaDgp9uVfuWQgKDtawZK1/whVU="
    }
  }
}
```
### Activate method ACTIVATION_CODE
* the ACTIVATION_CODE method must at first to be allowed to generate activation codes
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
  "methodType": "ACTIVATION_CODE",
  "methodSpecific": {
    "algType": 2
  }
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "ACTIVATION_CODE:cg2t1:06164422-0d8c-4615-946e-abe781206eea",
      "state": "ACTIVE"
    }
  }
}
```
### Get activation code
* generate activation code for specified `muid` and `methodType = CM`
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `activationType` | distinguishes whether the activation needs to be confirmed at BE or not |  true |  ["FULL","CONFIRM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/activationCode`**
```
POST http://${BASE_URL}/case-iapi/v1/activationCode
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "CM",
  "activationType": "FULL"
}
{
  "status": "success",
  "data": {
    "code": "938906",
    "userId": "cg2t1@monetplus.cz",
    "qrData": "UVI1fDF8NTU3RTVBMkZ8Y2cydDFAbW9uZXRwbHVzLmN6fDkzODkwNg=="
  }
}
```
### Activation flow in mobile app
* continue through activation flow in mobile application
