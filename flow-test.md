1. [IAPI - activateMethod (PWD)](#iapi---activatemethod-(pwd)) **`IAPI/activateMethod`**
2. [CRYPTO - passwordCode (PWD)](#crypto---passwordcode-(pwd)) **`CRYPTO/passwordCode`**
3. [IAPI - initiateInstance (PWD)](#iapi---initiateinstance-(pwd)) **`IAPI/initiateInstance`**
4. [IAPI - activateInstance (PWD)](#iapi---activateinstance-(pwd)) **`IAPI/activateInstance`**
5. [IAPI - initiateTransaction (PWD)](#iapi---initiatetransaction-(pwd)) **`IAPI/initiateTransaction`**
6. [CRYPTO - verifyTransactionPwdCode (PWD)](#crypto---verifytransactionpwdcode-(pwd)) **`CRYPTO/verifyTransactionPwdCode`**
7. [IAPI - verifyTransaction (PWD)](#iapi---verifytransaction-(pwd)) **`IAPI/verifyTransaction`**

### IAPI - activateMethod (PWD)
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  cg2t1 |
| ` tenant` | XXX TODO XXX |  true |  Monet+ |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  cg2t1 |
| ` tenant` | XXX TODO XXX |  true |  Monet+ |
| ` methodSpecific.algType` | XXX TODO XXX |  false |  2 |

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
### CRYPTO - passwordCode (PWD)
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
### IAPI - initiateInstance (PWD)
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  cg2t1 |
| ` name` | XXX TODO XXX |  true |  Swagger instance test name |
| ` tenant` | XXX TODO XXX |  true |  Monet+ |
| ` validTo` | XXX TODO XXX |  true |  2018-07-13T09:28:01Z |
| ` methodSpecific.value` | XXX TODO XXX |  true |  BRS2IIsHA/vX+burYewoRgi+DMXvOb+wabBiUMtNNPM= |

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
### IAPI - activateInstance (PWD)
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` instanceId` | XXX TODO XXX |  false |  PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  cg2t1 |
| ` tenant` | XXX TODO XXX |  true |  Monet+ |
| ` instanceId` | XXX TODO XXX |  false |  PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  cg2t1 |
| ` tenant` | XXX TODO XXX |  true |  Monet+ |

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
### IAPI - initiateTransaction (PWD)
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","SMS","CM"] |
| ` muid` | XXX TODO XXX |  true |  cg2t1 |
| ` notificationDestination` | XXX TODO XXX |  true |  test destination |
| ` operationType` | XXX TODO XXX |  true |  ["AUTHENTICATION","AUTHORIZATION"] |
| ` tenant` | XXX TODO XXX |  true |  Monet+ |
| ` type` | XXX TODO XXX |  true |  ["PIN","NO_PIN","ALT_SECRET"] |
| ` validity` | XXX TODO XXX |  true |  2020-10-10T05:05:05.235Z |
| ` processingOptions.authorizationFlow` | XXX TODO XXX |  true |  ["ONLINE","OFFLINE","ONLINE_OFFLINE"] |
| ` processingOptions.offlineChallenge` | XXX TODO XXX |  true |  ["QR","NONE","QR_NONE"] |
| ` transactionData.data` | XXX TODO XXX |  false |  PFdZU0lXWVMgeG1sbnM9Imh0dHA6Ly9tZXAubW9uZXRwbHVzLmN6IiB4bWxuczp4c2k9Imh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hLWluc3RhbmNlIiB2ZXJzaW9uPSIxLjIiIHhzaTpzY2hlbWFMb2NhdGlvbj0iaHR0cDovL21lcC5tb25ldHBsdXMuY3ogbWVwX3d5c2l3eXNfMV8yLnhzZCI+DQoJPHQ+DQoJCTxsdlNwZWMgbD0iTsOhemV2IHRyYW5zYWtjZSIgbHdzPSIiIHdzPSIiPlDFmWlobMOhxaFlbsOtIGRvIGFwbGlrYWNlPC9sdlNwZWM+DQoJCTxsdiBpZD0iQVBQX0lEIiBsPSJBcGxpa2FjZSI+QkxVRTwvbHY+DQoJCTxsdiBpZD0iVFJBTlNBQ1RJT05fSUQiIGw9IklEIG9wZXJhY2UiPjE2MDcyNjAwMDAwMDA1NzwvbHY+DQoJCTxsdiBpZD0iQVBQTElDQVRJT05fTkFNRSIgbD0iTsOhemV2IGFwbGlrYWNlIj5CTFVFPC9sdj4NCgkJPGx2IGlkPSJUSU1FU1RBTVAiIGw9IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiPjI2LjA3LjIwMTYgMTU6MjQ6MjA8L2x2Pg0KCQk8bHYgaWQ9IkNBU0VfTkFNRSIgbD0iTsOhemV2IHRyYW5zYWtjZSI+UMWZaWhsw6HFoWVuw60gZG8gYXBsaWthY2U8L2x2Pg0KCTwvdD4NCjwvV1lTSVdZUz4= |
| ` transactionData.locale` | XXX TODO XXX |  false |  cs |
| ` transactionData.template` | XXX TODO XXX |  false |  AUTHENTICATION |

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
### CRYPTO - verifyTransactionPwdCode (PWD)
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
### IAPI - verifyTransaction (PWD)
XXX TODO XXX endpoint description

* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` caseId` | XXX TODO XXX |  false |  41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf |
| ` code` | XXX TODO XXX |  false |  kuxejDzuNbSh1z6VGzYqo7Bv90IpfRavzGfxBYN9yl6D549zaSawq6+Cb0RDQLUz+vpFCgPBMHs73AQO1TpkVCACO/XiDfAf6P2ad61pPlXN02+L6fARtxXcOqowuM5AdPQioV4Byo1/guSjsT/BGNL0MpIjw5NgMtpB5NNw24+2PYx+8lzZM25NPTNaylTJNXBiCL3kBV/p68hc2p4EDzSSRjgA0uTH1oNMIqyNXXPOFGCKU9RSylrBnwLpCUkq |
| ` methodType` | XXX TODO XXX |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| ` muid` | XXX TODO XXX |  false |  cg2t1 |
| ` tenant` | XXX TODO XXX |  true |  Monet+ |
| ` chap.authProtocol` | XXX TODO XXX |  false |  1 |
| ` chap.challenge` | XXX TODO XXX |  false |  MzM5MjA1 |
| ` chap.response` | XXX TODO XXX |  false |  MzM5MjA1 |
| ` chap.username` | XXX TODO XXX |  false |  cg2t1 |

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
