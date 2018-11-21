# SMS activation and transaction

This flow describes how to activate SMS method and initiate and verify transaction.
1. [Activate method SMS](#activate-method-sms) **`IAPI/activateMethod`**
2. [Set instance property](#set-instance-property) **`IAPI/setInstanceProperty`**
3. [Initiate login with SMS](#initiate-login-with-sms) **`IAPI/initiateTransaction`**
4. [Wait for SMS](#wait-for-sms)
5. [Verify SMS transaction](#verify-sms-transaction) **`IAPI/verifyTransaction`**

### Activate method SMS
* the SMS method must be activated at first
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/activateMethod`**
```
POST http://${BASE_URL}/case-iapi/v1/activateMethod
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "SMS"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "SMS:cg2t1:d150a72e-7bc8-47a8-8d37-e1839e267987",
      "state": "ACTIVE"
    }
  }
}
```
### Set instance property
* optional step
* setting of instance parameters:
  * `name` - change default friendly name of instance
  * `validTo` - change default instance expiration date and time in UTC format
* used parameters:

| Parameter | Description | Optional | Value example |
| --- | --- | --- | --- |
| `instanceId` | instance identifier |  false |  PASSWORD:cg2t1:nL6ZlKzC06ecUQV9yQs7ghx37jgutgwa |
| `methodType` | type of used method |  false |  ["PASSWORD","ACTIVATION_CODE","SMS","CM"] |
| `muid` | user identifier |  false |  cg2t1 |
| `name` | instance friendly name |  true |  Swagger instance test name |
| `tenant` | organisation name, if not supplied, default value from configuration is taken |  true |  Monet+ |

* REST API callback:
**`IAPI/setInstanceProperty`**
```
POST http://${BASE_URL}/case-iapi/v1/setInstanceProperty
{
  "tenant": "Monet+",
  "muid": "cg2t1",
  "methodType": "SMS",
  "name": "JMTest - 2018/11/20 01:51:47.391",
  "instanceId": "SMS:cg2t1:d150a72e-7bc8-47a8-8d37-e1839e267987"
}
{
  "status": "success",
  "data": {}
}
```
### Initiate login with SMS
* initiate transaction for specified `muid` and `methodType = SMS`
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
  "methodType": "SMS",
  "operationType": "AUTHENTICATION",
  "transactionData": {
    "data": "PFdZU0lXWVMgeG1sbnM9Imh0dHA6Ly9tZXAubW9uZXRwbHVzLmN6IiB4bWxuczp4c2k9Imh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hLWluc3RhbmNlIiB2ZXJzaW9uPSIxLjIiIHhzaTpzY2hlbWFMb2NhdGlvbj0iaHR0cDovL21lcC5tb25ldHBsdXMuY3ogbWVwX3d5c2l3eXNfMV8yLnhzZCI+DQoJPHQ+DQoJCTxsdlNwZWMgbD0iTsOhemV2IHRyYW5zYWtjZSIgbHdzPSIiIHdzPSIiPlDFmWlobMOhxaFlbsOtIGRvIGFwbGlrYWNlPC9sdlNwZWM+DQoJCTxsdiBpZD0iQVBQX0lEIiBsPSJBcGxpa2FjZSI+QkxVRTwvbHY+DQoJCTxsdiBpZD0iVFJBTlNBQ1RJT05fSUQiIGw9IklEIG9wZXJhY2UiPjE2MDcyNjAwMDAwMDA1NzwvbHY+DQoJCTxsdiBpZD0iQVBQTElDQVRJT05fTkFNRSIgbD0iTsOhemV2IGFwbGlrYWNlIj5CTFVFPC9sdj4NCgkJPGx2IGlkPSJUSU1FU1RBTVAiIGw9IkRhdHVtIGEgxI1hcyB0cmFuc2FrY2UiPjI2LjA3LjIwMTYgMTU6MjQ6MjA8L2x2Pg0KCQk8bHYgaWQ9IkNBU0VfTkFNRSIgbD0iTsOhemV2IHRyYW5zYWtjZSI+UMWZaWhsw6HFoWVuw60gZG8gYXBsaWthY2U8L2x2Pg0KCTwvdD4NCjwvV1lTSVdZUz4=",
    "locale": "cs",
    "template": "IDPORT-SMS"
  },
  "type": "ACTIVATION",
  "processingOptions": {
    "authorizationFlow": "ONLINE_OFFLINE"
  }
}
{
  "status": "success",
  "data": {
    "caseId": "sTZixG5mPQC6JmgQUtaxbF5MjeKtZmMxi35QUqapRuM+PQJOmS3PgbOtg7zPy+ZEqnDAuEmbCi3LWFdRrU9I+Hm4TebdZMjkxR1BboaYyVhRfBAVw6HDlpyAr+tVOrqG"
  }
}
```
### Wait for SMS
* wait for SMS with verification code sent by IAM
### Verify SMS transaction
* transaction verification with `code` = SMS code from previous step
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
  "methodType": "SMS",
  "caseId": "sTZixG5mPQC6JmgQUtaxbF5MjeKtZmMxi35QUqapRuM+PQJOmS3PgbOtg7zPy+ZEqnDAuEmbCi3LWFdRrU9I+Hm4TebdZMjkxR1BboaYyVhRfBAVw6HDlpyAr+tVOrqG",
  "code": "68385109"
}
{
  "status": "success",
  "data": {
    "instanceInfo": {
      "instanceId": "SMS:cg2t1:d150a72e-7bc8-47a8-8d37-e1839e267987",
      "state": "ACTIVE",
      "instanceName": "JMTest - 2018/11/20 01:51:47.391",
      "lastAccess": "2018-11-20T00:51:47Z"
    }
  }
}
```
