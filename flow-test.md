1. [activateMethod](#activatemethod) **`IAPI/activateMethod`**
2. [passwordCode](#passwordcode) **`CRYPTO/passwordCode`**
3. [initiateInstance](#initiateinstance) **`IAPI/initiateInstance`**
4. [activateInstance](#activateinstance) **`IAPI/activateInstance`**
5. [initiateTransaction](#initiatetransaction) **`IAPI/initiateTransaction`**
6. [verifyTransactionPwdCode](#verifytransactionpwdcode) **`CRYPTO/verifyTransactionPwdCode`**
7. [verifyTransaction](#verifytransaction) **`IAPI/verifyTransaction`**

### activateMethod
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  null |
| ` tenant` | XXX TODO XXX |  true |  null |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  null |
| ` tenant` | XXX TODO XXX |  true |  null |
| ` methodSpecific.algType` | XXX TODO XXX |  false |  null |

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
      "salt": "tBf/3HSXnu81wlj59WDq0XLiOlMhJaFFXuXOAUMXlzw="
    }
  }
}
```
### passwordCode
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`CRYPTO/passwordCode`**
```
POST http://${BASE_URL}/crypto-case/passwordCode
{
  "password": "Mail12",
  "salt": "tBf/3HSXnu81wlj59WDq0XLiOlMhJaFFXuXOAUMXlzw="
}
{
  "code": "+FXBc3pzHhppA2vrFxo8egSyOZr0iiAnpge38M84ASU="
}
```
### initiateInstance
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  null |
| ` name` | XXX TODO XXX |  true |  null |
| ` tenant` | XXX TODO XXX |  true |  null |
| ` validTo` | XXX TODO XXX |  true |  null |
| ` methodSpecific.value` | XXX TODO XXX |  true |  null |

* REST API callback:
**`IAPI/initiateInstance`**
```
POST http://${BASE_URL}/case-iapi/v1/initiateInstance
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "methodSpecific": {
    "value": "+FXBc3pzHhppA2vrFxo8egSyOZr0iiAnpge38M84ASU="
  },
  "name": "JMTest - 2018/11/15 01:51:31.203"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "PASSWORD:cg2t1:f48af89a-1de2-4644-bcd6-a92238118637",
      "state": "INITIATED",
      "instanceName": "JMTest - 2018/11/15 01:51:31.203"
    }
  }
}
```
### activateInstance
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` instanceId` | XXX TODO XXX |  false |  null |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  null |
| ` tenant` | XXX TODO XXX |  true |  null |
| ` instanceId` | XXX TODO XXX |  false |  null |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  null |
| ` tenant` | XXX TODO XXX |  true |  null |

* REST API callback:
**`IAPI/activateInstance`**
```
POST http://${BASE_URL}/case-iapi/v1/activateInstance
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "instanceId": "PASSWORD:cg2t1:f48af89a-1de2-4644-bcd6-a92238118637"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "PASSWORD:cg2t1:f48af89a-1de2-4644-bcd6-a92238118637",
      "state": "ACTIVE",
      "instanceName": "JMTest - 2018/11/15 01:51:31.203"
    }
  }
}
```
### initiateTransaction
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","SMS","CM"] |
| ` muid` | XXX TODO XXX |  true |  null |
| ` notificationDestination` | XXX TODO XXX |  true |  null |
| ` operationType` | XXX TODO XXX |  true |  ["AUTHENTICATION","AUTHORIZATION"] |
| ` tenant` | XXX TODO XXX |  true |  null |
| ` type` | XXX TODO XXX |  true |  ["PIN","NO_PIN","ALT_SECRET"] |
| ` validity` | XXX TODO XXX |  true |  null |
| ` processingOptions.authorizationFlow` | XXX TODO XXX |  true |  ["ONLINE","OFFLINE","ONLINE_OFFLINE"] |
| ` processingOptions.offlineChallenge` | XXX TODO XXX |  true |  ["QR","NONE","QR_NONE"] |
| ` transactionData.data` | XXX TODO XXX |  false |  null |
| ` transactionData.locale` | XXX TODO XXX |  false |  null |
| ` transactionData.template` | XXX TODO XXX |  false |  null |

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
    "caseId": "AK+pLZbKGtP67b/I8Wx9Dn/y5+oF7kHEoQ7uWQKA2BlHgacUBP9GWeLIWXHRTdfrF6X599Xt2ayjrCKMojPNom7JimZ2rg1iH+Vsiby00p/hfC28Ws+J5tgBOGDjcS7z",
    "methodSpecific": {
      "salt": "tBf/3HSXnu81wlj59WDq0XLiOlMhJaFFXuXOAUMXlzw=",
      "cipherPublicKey": "MIHfMA0GCSqGSIb3DQEBAQUAA4HNADCByQKBwQCbA+nA4Oyfe4OiFeYGRK8O02+q3ObJ3IZPhYw7SJ5ULhygpZNhIcL5X0c1c2/yHuVoD7PKmoguQUu5Jj5uRC2ovvC8+X+xPRfohrhw8IXQ/DJC8AqRifCCUWshL8qzA4NNzIDIcMG+gLstSHdcMt6+opQb7AemGPfKiWVYw8wsTI9omkfT5QeMWTGJjBD38DFTLzEua/E56lm4MKDM4rk2PxD0Va0h2aZG7T0F6RwqhM7YYLhbc9LVwr840U9/EfUCAwEAAQ==",
      "algType": 2,
      "nonce": "WltBm2drC/nLRzmAP1O+/Qoejg4Gl6pEd1EEVUwOQflO8BcB7g2+yEr+yaRcwcus"
    }
  }
}
```
### verifyTransactionPwdCode
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`CRYPTO/verifyTransactionPwdCode`**
```
POST http://${BASE_URL}/crypto-case/verifyTransactionPwdCode
{
  "password": "Mail12",
  "salt": "tBf/3HSXnu81wlj59WDq0XLiOlMhJaFFXuXOAUMXlzw=",
  "nonce": "WltBm2drC/nLRzmAP1O+/Qoejg4Gl6pEd1EEVUwOQflO8BcB7g2+yEr+yaRcwcus"
}
{
  "code": "PG3Lt1mbbuv82rHEwfiAsmofVCAVMcJC83FtthWXF+1MuNoOFMJ8omRmabvfVDtk2IQcVX7wsfiav60ZYTrameBu2JSuJ5c5ZTILmAxGEfrAiUfC/pEVqbqgTKNKVn10XI7h2ibqvWbE3tkoVsXjSx0qFHSy81ccT7wtol+2/p+wvFhMi0kAhopALIJmGSvacWsBZ73xr1w0yWnQY4MNWKPD3rmGyCyCWXSQwtmYWrfyM4R/rd2zVdeLel5/XoKr"
}
```
### verifyTransaction
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` caseId` | XXX TODO XXX |  false |  null |
| ` code` | XXX TODO XXX |  false |  null |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  null |
| ` tenant` | XXX TODO XXX |  true |  null |
| ` chap.authProtocol` | XXX TODO XXX |  false |  null |
| ` chap.challenge` | XXX TODO XXX |  false |  null |
| ` chap.response` | XXX TODO XXX |  false |  null |
| ` chap.username` | XXX TODO XXX |  false |  null |

* REST API callback:
**`IAPI/verifyTransaction`**
```
POST http://${BASE_URL}/case-iapi/v1/verifyTransaction
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "PASSWORD",
  "caseId": "AK+pLZbKGtP67b/I8Wx9Dn/y5+oF7kHEoQ7uWQKA2BlHgacUBP9GWeLIWXHRTdfrF6X599Xt2ayjrCKMojPNom7JimZ2rg1iH+Vsiby00p/hfC28Ws+J5tgBOGDjcS7z",
  "code": "PG3Lt1mbbuv82rHEwfiAsmofVCAVMcJC83FtthWXF+1MuNoOFMJ8omRmabvfVDtk2IQcVX7wsfiav60ZYTrameBu2JSuJ5c5ZTILmAxGEfrAiUfC/pEVqbqgTKNKVn10XI7h2ibqvWbE3tkoVsXjSx0qFHSy81ccT7wtol+2/p+wvFhMi0kAhopALIJmGSvacWsBZ73xr1w0yWnQY4MNWKPD3rmGyCyCWXSQwtmYWrfyM4R/rd2zVdeLel5/XoKr"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "PASSWORD:cg2t1:f48af89a-1de2-4644-bcd6-a92238118637",
      "state": "ACTIVE",
      "instanceName": "JMTest - 2018/11/15 01:51:31.203",
      "lastAccess": "2018-11-15T00:51:31Z"
    }
  }
}
```
