1. [activateMethod](#activatemethod) **`IAPI/activateMethod`**
2. [activateMethod](#activatemethod) **`IAPI/activateMethod`**
3. [activationCode](#activationcode) **`IAPI/activationCode`**
4. [encode](#encode) **`CRYPTO/encode`**
5. [encode](#encode) **`CRYPTO/encode`**
6. [initiateActivation](#initiateactivation) **`MS/initiateActivation`**
7. [certificateRequest](#certificaterequest) **`CRYPTO/certificateRequest`**
8. [publicKey](#publickey) **`CRYPTO/publicKey`**
9. [activateInstance](#activateinstance) **`MS/activateInstance`**
10. [signData](#signdata) **`CRYPTO/signData`**
11. [authorizeTransaction](#authorizetransaction) **`MS/authorizeTransaction`**
12. [initiateTransaction](#initiatetransaction) **`IAPI/initiateTransaction`**
13. [transactionState](#transactionstate) **`IAPI/transactionState`**
14. [getTransaction](#gettransaction) **`MS/getTransaction`**
15. [signDataWithStoredSecret](#signdatawithstoredsecret) **`CRYPTO/signDataWithStoredSecret`**
16. [authorizeTransaction](#authorizetransaction) **`MS/authorizeTransaction`**
17. [transactionState](#transactionstate) **`IAPI/transactionState`**

### activateMethod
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
  "methodType": "CM",
  "methodSpecific": {
    "algType": 2
  }
}
{
  "status": "success",
  "data": {
    "methodSpecific": {
      "salt": "xnwQj992H5pRRn9g/uS31LC1ETsZvlzbPbsw6vAPEZo="
    }
  }
}
```
### activateMethod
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
  "methodType": "ACTIVATION_CODE",
  "methodSpecific": {
    "algType": 2
  }
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "ACTIVATION_CODE:cg2t1:c59b1739-defe-41d9-95bf-78d6d16c8e68",
      "state": "ACTIVE"
    }
  }
}
```
### activationCode
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` activationType` | XXX TODO XXX |  true |  ["FULL","CONFIRM"] |
| ` muid` | XXX TODO XXX |  false |  cg2t1 |
| ` tenant` | XXX TODO XXX |  true |  Monet+ |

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
    "code": "632421",
    "userId": "cg2t1@monetplus.cz",
    "qrData": "UVI1fDF8NzQ2RUNGRTd8Y2cydDFAbW9uZXRwbHVzLmN6fDYzMjQyMQ=="
  }
}
```
### encode
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`CRYPTO/encode`**
```
POST http://${BASE_URL}/crypto-case/encode
{
  "text": "632421"
}
{
  "encoded": "d7BSLqqvbbolQ/ItWW3Fr9C53n7E2RSr3XByOQcQHyw="
}
```
### encode
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`CRYPTO/encode`**
```
POST http://${BASE_URL}/crypto-case/encode
{
  "text": "cg2t1@monetplus.cz"
}
{
  "encoded": "d7BSLqqvbbolQ/ItWW3Fr9b7/LRVAffUfeFM1WWPqRyz53yLUQE97CplHutrub50"
}
```
### initiateActivation
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`MS/initiateActivation`**
```
POST http://${BASE_URL}/casems/v4/initiateActivation
{
  "tenant": "Monet+",
  "nickname": "d7BSLqqvbbolQ/ItWW3Fr9b7/LRVAffUfeFM1WWPqRyz53yLUQE97CplHutrub50",
  "deviceInfo": {
    "hwId": "eeb0dba54e565f99-1486128428103--121527461765273515",
    "deviceModel": "LG-H440n",
    "deviceManufacturer": "LG",
    "platform": "1",
    "osVersion": "6.0",
    "appVersion": "1.3.9",
    "flags": "AAAAAAAAAAA=",
    "geoLocation": ""
  }
}
{
  "result": {
    "code": 0
  },
  "instanceId": "e6859625d40a93dbc03472980a9b6e69787560e8a1491db0ceba33df42ec3446",
  "configuration": {
    "algType": "2",
    "algParams": {
      "pinOcraSuite": "OCRA-1:HOTP-SHA256-6:QH64-PSHA256-T30S",
      "confirmOcraSuite": "OCRA-1:HOTP-SHA256-6:QH64-T30S",
      "externalPin": false
    }
  }
}
```
### certificateRequest
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`CRYPTO/certificateRequest`**
```
POST http://${BASE_URL}/crypto-case/certificateRequest
{
  "instanceId": "e6859625d40a93dbc03472980a9b6e69787560e8a1491db0ceba33df42ec3446"
}
{
  "pkcs10": "MIICkDCCAXgCAQAwSzFJMEcGA1UEAwxAZTY4NTk2MjVkNDBhOTNkYmMwMzQ3Mjk4MGE5YjZlNjk3ODc1NjBlOGExNDkxZGIwY2ViYTMzZGY0MmVjMzQ0NjCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBALEGyNCj/aFGt9lsWoUlWQG6V+/ya2jlhDnN3OBbxMPh/z083oRnCPag4Yh1fOG8Gl7NwCoLT7OThK6LPD++gxqwTg7VknB/DMrCCA0XDgknvEzYuXPmmoFCIHfZ9FuTnwKFSWlliD5dl16yaI8E0gKUzw+KAScddQiSbpG7pHnbE5QHVtr+TPDMl04rlMbEslX3txAxIMArz5Ae/VtWRVvDJDE8QqHEGomlJlbCDviRSncFDv9p04G+J2Ysj3fuT1f4kQSIDjAiJsRgKALaqpVtsQVTtMAOaFBESHiI0/vnP/RHHO5Q5pfXt39choi0qVlx0zPHD9nnImv7i2nu9m0CAwEAAaAAMA0GCSqGSIb3DQEBCwUAA4IBAQBP1mXveaSVFJYO+m2TTtW/k1Ich9+l9D9qn6wXwQHkL2+m90L3rbjsPmfc2OqxtItjvuWPet1o7a5djABF1mzHIZn2wqvAHqM0HZ5wo74MFYeoXm2cPQQPh5DvkjtFjqNbfWXeVyc3xNuK8HuGSQSnjtDjaDEmxbKWCBGHc4UDMK8Hq3FCQyHVbca4HSkDKh/Cg+NJed3nGfeDcYFqeQjMQrw7KFPD7D2R8jKGBRI3CWtW3PaKcWAcjXzRbwmo/B/PfOlQhNMsj/6q0O9uxo0PnBbo7TYkJaX8mjSkeDahvgVu/XOgXgS7meM/x/piuzy//ms/FgiZyB9zpCGN233y"
}
```
### publicKey
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`CRYPTO/publicKey`**
```
POST http://${BASE_URL}/crypto-case/publicKey
{
  "publicKey": "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAsQbI0KP9oUa32WxahSVZAbpX7/JraOWEOc3c4FvEw+H/PTzehGcI9qDhiHV84bwaXs3AKgtPs5OEros8P76DGrBODtWScH8MysIIDRcOCSe8TNi5c+aagUIgd9n0W5OfAoVJaWWIPl2XXrJojwTSApTPD4oBJx11CJJukbukedsTlAdW2v5M8MyXTiuUxsSyVfe3EDEgwCvPkB79W1ZFW8MkMTxCocQaiaUmVsIO+JFKdwUO/2nTgb4nZiyPd+5PV/iRBIgOMCImxGAoAtqqlW2xBVO0wA5oUERIeIjT++c/9Ecc7lDml9e3f1yGiLSpWXHTM8cP2ecia/uLae72bQIDAQAB"
}
```
### activateInstance
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`MS/activateInstance`**
```
POST http://${BASE_URL}/casems/v4/activateInstance
{
  "deviceInfo": {
    "hwId": "eeb0dba54e565f99-1486128428103--121527461765273515",
    "deviceModel": "LG-H440n",
    "deviceManufacturer": "LG",
    "platform": "1",
    "osVersion": "6.0",
    "appVersion": "1.3.9",
    "flags": "AAAAAAAAAAA=",
    "geoLocation": ""
  },
  "instanceId": "e6859625d40a93dbc03472980a9b6e69787560e8a1491db0ceba33df42ec3446",
  "activationCode": "d7BSLqqvbbolQ/ItWW3Fr9C53n7E2RSr3XByOQcQHyw=",
  "friendlyName": "LGE LG-H440n",
  "certificateRequest": "MIICkDCCAXgCAQAwSzFJMEcGA1UEAwxAZTY4NTk2MjVkNDBhOTNkYmMwMzQ3Mjk4MGE5YjZlNjk3ODc1NjBlOGExNDkxZGIwY2ViYTMzZGY0MmVjMzQ0NjCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBALEGyNCj/aFGt9lsWoUlWQG6V+/ya2jlhDnN3OBbxMPh/z083oRnCPag4Yh1fOG8Gl7NwCoLT7OThK6LPD++gxqwTg7VknB/DMrCCA0XDgknvEzYuXPmmoFCIHfZ9FuTnwKFSWlliD5dl16yaI8E0gKUzw+KAScddQiSbpG7pHnbE5QHVtr+TPDMl04rlMbEslX3txAxIMArz5Ae/VtWRVvDJDE8QqHEGomlJlbCDviRSncFDv9p04G+J2Ysj3fuT1f4kQSIDjAiJsRgKALaqpVtsQVTtMAOaFBESHiI0/vnP/RHHO5Q5pfXt39choi0qVlx0zPHD9nnImv7i2nu9m0CAwEAAaAAMA0GCSqGSIb3DQEBCwUAA4IBAQBP1mXveaSVFJYO+m2TTtW/k1Ich9+l9D9qn6wXwQHkL2+m90L3rbjsPmfc2OqxtItjvuWPet1o7a5djABF1mzHIZn2wqvAHqM0HZ5wo74MFYeoXm2cPQQPh5DvkjtFjqNbfWXeVyc3xNuK8HuGSQSnjtDjaDEmxbKWCBGHc4UDMK8Hq3FCQyHVbca4HSkDKh/Cg+NJed3nGfeDcYFqeQjMQrw7KFPD7D2R8jKGBRI3CWtW3PaKcWAcjXzRbwmo/B/PfOlQhNMsj/6q0O9uxo0PnBbo7TYkJaX8mjSkeDahvgVu/XOgXgS7meM/x/piuzy//ms/FgiZyB9zpCGN233y",
  "secPublicKey": "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAsQbI0KP9oUa32WxahSVZAbpX7/JraOWEOc3c4FvEw+H/PTzehGcI9qDhiHV84bwaXs3AKgtPs5OEros8P76DGrBODtWScH8MysIIDRcOCSe8TNi5c+aagUIgd9n0W5OfAoVJaWWIPl2XXrJojwTSApTPD4oBJx11CJJukbukedsTlAdW2v5M8MyXTiuUxsSyVfe3EDEgwCvPkB79W1ZFW8MkMTxCocQaiaUmVsIO+JFKdwUO/2nTgb4nZiyPd+5PV/iRBIgOMCImxGAoAtqqlW2xBVO0wA5oUERIeIjT++c/9Ecc7lDml9e3f1yGiLSpWXHTM8cP2ecia/uLae72bQIDAQAB"
}
{
  "result": {
    "code": 0
  },
  "deviceCertificate": "MIIDSDCCAjCgAwIBAgIJAQAAAAAAAAVtMA0GCSqGSIb3DQEBCwUAMEIxIzAhBgNVBAMMGkNBU0UgbW9iaWxlIERldmljZSBDZXJ0IENBMQ4wDAYDVQQKDAVNT05FVDELMAkGA1UEBhMCQ1owHhcNMTgwOTEzMDkzOTM5WhcNMjEwOTEyMDkzOTM5WjBLMUkwRwYDVQQDDEBlNjg1OTYyNWQ0MGE5M2RiYzAzNDcyOTgwYTliNmU2OTc4NzU2MGU4YTE0OTFkYjBjZWJhMzNkZjQyZWMzNDQ2MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAsQbI0KP9oUa32WxahSVZAbpX7/JraOWEOc3c4FvEw+H/PTzehGcI9qDhiHV84bwaXs3AKgtPs5OEros8P76DGrBODtWScH8MysIIDRcOCSe8TNi5c+aagUIgd9n0W5OfAoVJaWWIPl2XXrJojwTSApTPD4oBJx11CJJukbukedsTlAdW2v5M8MyXTiuUxsSyVfe3EDEgwCvPkB79W1ZFW8MkMTxCocQaiaUmVsIO+JFKdwUO/2nTgb4nZiyPd+5PV/iRBIgOMCImxGAoAtqqlW2xBVO0wA5oUERIeIjT++c/9Ecc7lDml9e3f1yGiLSpWXHTM8cP2ecia/uLae72bQIDAQABozgwNjAOBgNVHQ8BAf8EBAMCBPAwFgYDVR0lAQH/BAwwCgYIKwYBBQUHAwIwDAYDVR0TAQH/BAIwADANBgkqhkiG9w0BAQsFAAOCAQEAu2P1GtfTqI1H4rb9yU5RDNexY9S07i0hTEoVNfmkvmdskjdWiYO00bhO6VFj/iqaTwsMF5iGpIkko0w5uCXPMMMAynqu11U5RVtvuULc+14TQYO+/mQnYxO1+wyq0Hzmgw+Rxi3sJxAI4TvYMevotvbi0faqWlyruBZ+kLz4jhC+D6IQDKPl7XF6WAZNeMNfqMJyDnXvZcvmL3EcCT25MXnJyndDXlXTu9PhvTE1acf4FtjoUiTrm1XkNiFSGk9I7k7GVmo8lVeBQErB3Ae+QbSWjAGpS5YvkFiLogFNfHGgwbOBCbeIRQISSb5H5zDs5wr+nI5/lNjrWFpSaEj8Hw==",
  "encSecretData": "ZMQ2cFBnf5ctE5qDOebiX0AXntx1HtfTPkQhidzJ5d+hG4nsDgKrcKbineDZ1jFokyBMXx7YltytPPxtbofpGTMMUrRTxmycp1ts0RYQiOH/Y2nAsn8gnbpwdI6mcLeeGKQeog/Pwh916vhhVescalECA/5Njm4Swj0Cef4SMO3arJDFsXipu0NaiFeBWSSL4GN9XUd2J8M1qwZ7BNWzbLOUkM9TQQMmFV84VCkejR+qziiqXl0t+T8lJ+V/w2enxCYPPga6Y9Cso2iVs3TAP0SF4mdVHCxEqheEvGp6kk34uTH1pNDY8gcPLkjkVY3lODiSCgWhPFIXHBYbuHV4MA==",
  "salt": "xnwQj992H5pRRn9g/uS31LC1ETsZvlzbPbsw6vAPEZo=",
  "transaction": {
    "data": "U1RYMCVUUk5fSUQlJVRSTl9USU1FJVMwJENBU0VNb2JpbGUgdGVjaG5pY2FsIHRyYW5zYWN0aW9uJCo=",
    "transactionData": "eyJtZXRob2REYXRhIjp7InZhbHVlIjoiU1RYMEUzNTY2N0JGOEVaNEw5UzAkQ0FTRU1vYmlsZSB0ZWNobmljYWwgdHJhbnNhY3Rpb24kKiJ9LCJ3ZWJEYXRhIjp7fX0=",
    "created": 1536832223,
    "expiration": 1536832523,
    "type": 0,
    "id": "tOjFJw1Ihr9GaVe800tVqyw7gaUx6l8uxN5RAKZ9YEkLKPTww5YsJ+DIWooUBw4nJqDT7jxIgKL1xrF6uxw3n0n6cQQyvgpq+V1k5ckkboJwsi3QyYqqWJzCOFMsaTKj"
  },
  "contextSpecificData": {
    "appContextData": {
      "choosePersonalPinRequired": true
    }
  }
}
```
### signData
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`CRYPTO/signData`**
```
POST http://${BASE_URL}/crypto-case/signData
{
  "encActivationCode": "d7BSLqqvbbolQ/ItWW3Fr9C53n7E2RSr3XByOQcQHyw=",
  "created": 1536832223,
  "encSecretData": "ZMQ2cFBnf5ctE5qDOebiX0AXntx1HtfTPkQhidzJ5d+hG4nsDgKrcKbineDZ1jFokyBMXx7YltytPPxtbofpGTMMUrRTxmycp1ts0RYQiOH/Y2nAsn8gnbpwdI6mcLeeGKQeog/Pwh916vhhVescalECA/5Njm4Swj0Cef4SMO3arJDFsXipu0NaiFeBWSSL4GN9XUd2J8M1qwZ7BNWzbLOUkM9TQQMmFV84VCkejR+qziiqXl0t+T8lJ+V/w2enxCYPPga6Y9Cso2iVs3TAP0SF4mdVHCxEqheEvGp6kk34uTH1pNDY8gcPLkjkVY3lODiSCgWhPFIXHBYbuHV4MA==",
  "instanceId": "e6859625d40a93dbc03472980a9b6e69787560e8a1491db0ceba33df42ec3446",
  "salt": "xnwQj992H5pRRn9g/uS31LC1ETsZvlzbPbsw6vAPEZo=",
  "transactionData": "U1RYMCVUUk5fSUQlJVRSTl9USU1FJVMwJENBU0VNb2JpbGUgdGVjaG5pY2FsIHRyYW5zYWN0aW9uJCo=",
  "transactionId": "tOjFJw1Ihr9GaVe800tVqyw7gaUx6l8uxN5RAKZ9YEkLKPTww5YsJ+DIWooUBw4nJqDT7jxIgKL1xrF6uxw3n0n6cQQyvgpq+V1k5ckkboJwsi3QyYqqWJzCOFMsaTKj",
  "pin": "123456"
}
{
  "digest": "iv8znN9zx/2UBWlJUQGuxkE/b/iV+G/NOS71CygLCE0=",
  "signature": "cV1BOiGch2RYR58vKE1j/lg0OPRtFYrwoaPQqnYKqdg=",
  "type": 1,
  "pinHash": "9ts2RAGkNr/q3xfRwrPYDuxskkI91Ecihc2byhgs+rY="
}
```
### authorizeTransaction
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`MS/authorizeTransaction`**
```
POST http://${BASE_URL}/casems/v4/authorizeTransaction
{
  "deviceInfo": {
    "hwId": "eeb0dba54e565f99-1486128428103--121527461765273515",
    "deviceModel": "LG-H440n",
    "deviceManufacturer": "LG",
    "platform": "1",
    "osVersion": "6.0",
    "appVersion": "1.3.9",
    "flags": "AAAAAAAAAAA=",
    "geoLocation": ""
  },
  "contextSpecificData": {
    "encPinHashData": "9ts2RAGkNr/q3xfRwrPYDuxskkI91Ecihc2byhgs+rY="
  },
  "instanceId": "e6859625d40a93dbc03472980a9b6e69787560e8a1491db0ceba33df42ec3446",
  "transactionId": "tOjFJw1Ihr9GaVe800tVqyw7gaUx6l8uxN5RAKZ9YEkLKPTww5YsJ+DIWooUBw4nJqDT7jxIgKL1xrF6uxw3n0n6cQQyvgpq+V1k5ckkboJwsi3QyYqqWJzCOFMsaTKj",
  "userAction": "setPin",
  "transactionDigest": "iv8znN9zx/2UBWlJUQGuxkE/b/iV+G/NOS71CygLCE0=",
  "transactionSignature": "cV1BOiGch2RYR58vKE1j/lg0OPRtFYrwoaPQqnYKqdg="
}
{
  "result": {
    "code": 0
  },
  "contextSpecificData": {
    "appContextData": {
      "activationType": 0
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
  "methodType": "CM",
  "operationType": "AUTHENTICATION",
  "transactionData": {
    "data": "PFdZU0lXWVMgeG1sbnM9Imh0dHA6Ly9tZXAubW9uZXRwbHVzLmN6IiB4bWxuczp4c2k9Imh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hLWluc3RhbmNlIiB2ZXJzaW9uPSIxLjIiIHhzaTpzY2hlbWFMb2NhdGlvbj0iaHR0cDovL21lcC5tb25ldHBsdXMuY3ogbWVwX3d5c2l3eXNfMV8yLnhzZCI+DQoJPHQ+DQoJCTxsdlNwZWMgbD0iTsOhemV2IHRyYW5zYWtjZSIgbHdzPSIiIHdzPSIiPlDFmWlobMOhxaFlbsOtIGRvIGFwbGlrYWNlPC9sdlNwZWM+DQoJCTxsdiBpZD0iQVBQX0lEIiBsPSJBcGxpa2FjZSI+QkxVRTwvbHY+DQoJCTxsdiBpZD0iVFJBTlNBQ1RJT05fSUQiIGw9IklEIG9wZXJhY2UiPjE2MDcyNjAwMDAwMDA1NzwvbHY+DQoJCTxsdiBpZD0iQVBQTElDQVRJT05fTkFNRSIgbD0iTsOhemV2IGFwbGlrYWNlIj5CTFVFPC9sdj4NCgkJPGx2IGlkPSJUSU1FU1RBTVAiIGw9IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiPjI2LjA3LjIwMTYgMTU6MjQ6MjA8L2x2Pg0KCQk8bHYgaWQ9IkNBU0VfTkFNRSIgbD0iTsOhemV2IHRyYW5zYWtjZSI+UMWZaWhsw6HFoWVuw60gZG8gYXBsaWthY2U8L2x2Pg0KCTwvdD4NCjwvV1lTSVdZUz4=",
    "locale": "cs",
    "template": "AUTHENTICATION"
  },
  "processingOptions": {
    "authorizationFlow": "ONLINE"
  }
}
{
  "status": "success",
  "data": {
    "caseId": "AcoEEa4/0+ydOZvzqGIXlpjN+BPh/mFEJLaa5K8d//YZ124HeGaOvOLkzNWTGbgE+Vd/xIUx/WXKdEKmZVGf9S3UBZjLKMkwpJd1YlRCAWeieVJ9T1vWRq5YK8lhp2bX"
  }
}
```
### transactionState
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` caseId` | XXX TODO XXX |  false |  41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf |
| ` muid` | XXX TODO XXX |  true |  cg2t1 |

* REST API callback:
**`IAPI/transactionState`**
```
POST http://${BASE_URL}/case-iapi/v1/transactionState
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "caseId": "AcoEEa4/0+ydOZvzqGIXlpjN+BPh/mFEJLaa5K8d//YZ124HeGaOvOLkzNWTGbgE+Vd/xIUx/WXKdEKmZVGf9S3UBZjLKMkwpJd1YlRCAWeieVJ9T1vWRq5YK8lhp2bX"
}
{
  "status": "success",
  "data": {
    "state": "INITIATED"
  }
}
```
### getTransaction
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`MS/getTransaction`**
```
POST http://${BASE_URL}/casems/v4/getTransaction
{
  "deviceInfo": {
    "hwId": "eeb0dba54e565f99-1486128428103--121527461765273515",
    "deviceModel": "LG-H440n",
    "deviceManufacturer": "LG",
    "platform": "1",
    "osVersion": "6.0",
    "appVersion": "1.3.9",
    "flags": "AAAAAAAAAAA=",
    "geoLocation": ""
  },
  "instanceId": "e6859625d40a93dbc03472980a9b6e69787560e8a1491db0ceba33df42ec3446",
  "transactionId": "AcoEEa4/0+ydOZvzqGIXlpjN+BPh/mFEJLaa5K8d//YZ124HeGaOvOLkzNWTGbgE+Vd/xIUx/WXKdEKmZVGf9S3UBZjLKMkwpJd1YlRCAWeieVJ9T1vWRq5YK8lhp2bX"
}
{
  "result": {
    "code": 0
  },
  "transaction": {
    "data": "eyJ2ZXJzaW9uIjoxLCJicmFuZCI6MCwiY2hhbm5lbCI6IHsidHBwIjpmYWxzZSwiaWQiOiJCTFVFIiwibmFtZSI6IiIsImFwcCI6IiJ9LCJzaG93S2V5Ym9hcmQiOjAsImhlYWRlciI6IHsidGl0bGUiOiJQxZlpaGzDocWhZW7DrSBkbyBhcGxpa2FjZSIsImRlc2MiOiIiLCJzdW1tYXJ5MSI6IkJMVUUiLCJzdW1tYXJ5MiI6IG51bGx9LCJkZXRhaWwiOiBbeyJ0eXBlIjoic3RhbmRhcmQiLCJsYWJlbCI6IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiLCJ2YWx1ZSI6IjI2LjA3LjIwMTYgMTU6MjQ6MjAifSx7InR5cGUiOiJzdGFuZGFyZCIsImxhYmVsIjoiSUQgdHJhbnNha2NlIiwidmFsdWUiOiIxNjA3MjYwMDAwMDAwNTcifV19",
    "created": 1536832224,
    "expiration": 1536832824,
    "type": 1,
    "id": "AcoEEa4/0+ydOZvzqGIXlpjN+BPh/mFEJLaa5K8d//YZ124HeGaOvOLkzNWTGbgE+Vd/xIUx/WXKdEKmZVGf9S3UBZjLKMkwpJd1YlRCAWeieVJ9T1vWRq5YK8lhp2bX"
  }
}
```
### signDataWithStoredSecret
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`CRYPTO/signDataWithStoredSecret`**
```
POST http://${BASE_URL}/crypto-case/signDataWithStoredSecret
{
  "instanceId": "e6859625d40a93dbc03472980a9b6e69787560e8a1491db0ceba33df42ec3446",
  "transactionCreated": 1536832224,
  "transactionData": "eyJ2ZXJzaW9uIjoxLCJicmFuZCI6MCwiY2hhbm5lbCI6IHsidHBwIjpmYWxzZSwiaWQiOiJCTFVFIiwibmFtZSI6IiIsImFwcCI6IiJ9LCJzaG93S2V5Ym9hcmQiOjAsImhlYWRlciI6IHsidGl0bGUiOiJQxZlpaGzDocWhZW7DrSBkbyBhcGxpa2FjZSIsImRlc2MiOiIiLCJzdW1tYXJ5MSI6IkJMVUUiLCJzdW1tYXJ5MiI6IG51bGx9LCJkZXRhaWwiOiBbeyJ0eXBlIjoic3RhbmRhcmQiLCJsYWJlbCI6IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiLCJ2YWx1ZSI6IjI2LjA3LjIwMTYgMTU6MjQ6MjAifSx7InR5cGUiOiJzdGFuZGFyZCIsImxhYmVsIjoiSUQgdHJhbnNha2NlIiwidmFsdWUiOiIxNjA3MjYwMDAwMDAwNTcifV19",
  "transactionExpiration": 1536832824,
  "transactionId": "AcoEEa4/0+ydOZvzqGIXlpjN+BPh/mFEJLaa5K8d//YZ124HeGaOvOLkzNWTGbgE+Vd/xIUx/WXKdEKmZVGf9S3UBZjLKMkwpJd1YlRCAWeieVJ9T1vWRq5YK8lhp2bX",
  "transactionType": "1"
}
{
  "digest": "zhIvq2AVdtlFMmN0T1ZgN+8NxVhk3tBecfLFycm4XNs=",
  "signature": "TJgUY6NM+yto/nznQX4iDkw5WiTQxYySdLlyK38O0BQ=",
  "type": 1
}
```
### authorizeTransaction
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |

* REST API callback:
**`MS/authorizeTransaction`**
```
POST http://${BASE_URL}/casems/v4/authorizeTransaction
{
  "deviceInfo": {
    "hwId": "eeb0dba54e565f99-1486128428103--121527461765273515",
    "deviceModel": "LG-H440n",
    "deviceManufacturer": "LG",
    "platform": "1",
    "osVersion": "6.0",
    "appVersion": "1.3.9",
    "flags": "AAAAAAAAAAA=",
    "geoLocation": ""
  },
  "instanceId": "e6859625d40a93dbc03472980a9b6e69787560e8a1491db0ceba33df42ec3446",
  "transactionId": "AcoEEa4/0+ydOZvzqGIXlpjN+BPh/mFEJLaa5K8d//YZ124HeGaOvOLkzNWTGbgE+Vd/xIUx/WXKdEKmZVGf9S3UBZjLKMkwpJd1YlRCAWeieVJ9T1vWRq5YK8lhp2bX",
  "userAction": "authorize",
  "transactionDigest": "zhIvq2AVdtlFMmN0T1ZgN+8NxVhk3tBecfLFycm4XNs=",
  "transactionSignature": "TJgUY6NM+yto/nznQX4iDkw5WiTQxYySdLlyK38O0BQ="
}
{
  "result": {
    "code": 0
  },
  "contextSpecificData": {}
}
```
### transactionState
XXX TODO XXX endpoint description

* used parameters:
| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| ` caseId` | XXX TODO XXX |  false |  41QHE14SDOdId+d+g9isQVRgpkPKRRAoYWcaLVt//BdW4VjjSf0QfEmMMPzRGo6wl1TCcx5GUtGFr8sfh315Tuj4AT/ea4sSyv9z7Tgklo2RhV9zMhDOh7bBI5vp+uPf |
| ` muid` | XXX TODO XXX |  true |  cg2t1 |

* REST API callback:
**`IAPI/transactionState`**
```
POST http://${BASE_URL}/case-iapi/v1/transactionState
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "caseId": "AcoEEa4/0+ydOZvzqGIXlpjN+BPh/mFEJLaa5K8d//YZ124HeGaOvOLkzNWTGbgE+Vd/xIUx/WXKdEKmZVGf9S3UBZjLKMkwpJd1YlRCAWeieVJ9T1vWRq5YK8lhp2bX"
}
{
  "status": "success",
  "data": {
    "state": "AUTHORIZED"
  }
}
```
