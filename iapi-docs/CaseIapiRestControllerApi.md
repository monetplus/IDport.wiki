# CaseIapiRestControllerApi

All URIs are relative to */case-iapi*

Method | HTTP request | Description
------------- | ------------- | -------------
[**activateInstanceUsingPOST**](CaseIapiRestControllerApi.md#activateInstanceUsingPOST) | **POST** /v1/activateInstance | activateInstance
[**activateMethodUsingPOST**](CaseIapiRestControllerApi.md#activateMethodUsingPOST) | **POST** /v1/activateMethod | activateMethod
[**blockInstanceUsingPOST**](CaseIapiRestControllerApi.md#blockInstanceUsingPOST) | **POST** /v1/blockInstance | blockInstance
[**blockMethodUsingPOST**](CaseIapiRestControllerApi.md#blockMethodUsingPOST) | **POST** /v1/blockMethod | blockMethod
[**cancelTransactionUsingPOST**](CaseIapiRestControllerApi.md#cancelTransactionUsingPOST) | **POST** /v1/cancelTransaction | cancelTransaction
[**deactivateInstanceUsingPOST**](CaseIapiRestControllerApi.md#deactivateInstanceUsingPOST) | **POST** /v1/deactivateInstance | deactivateInstance
[**deactivateMethodUsingPOST**](CaseIapiRestControllerApi.md#deactivateMethodUsingPOST) | **POST** /v1/deactivateMethod | deactivateMethod
[**getActivationCodeUsingPOST**](CaseIapiRestControllerApi.md#getActivationCodeUsingPOST) | **POST** /v1/activationCode | getActivationCode
[**getMethodInfoUsingPOST**](CaseIapiRestControllerApi.md#getMethodInfoUsingPOST) | **POST** /v1/methodInfo | getMethodInfo
[**getMethodParamsUsingPOST**](CaseIapiRestControllerApi.md#getMethodParamsUsingPOST) | **POST** /v1/methodParams | getMethodParams
[**getTransactionStateUsingPOST**](CaseIapiRestControllerApi.md#getTransactionStateUsingPOST) | **POST** /v1/transactionState | getTransactionState
[**initiateInstanceUsingPOST**](CaseIapiRestControllerApi.md#initiateInstanceUsingPOST) | **POST** /v1/initiateInstance | initiateInstance
[**initiateTransactionUsingPOST**](CaseIapiRestControllerApi.md#initiateTransactionUsingPOST) | **POST** /v1/initiateTransaction | initiateTransaction
[**setInstanceNameUsingPOST**](CaseIapiRestControllerApi.md#setInstanceNameUsingPOST) | **POST** /v1/setInstanceName | setInstanceName
[**unblockInstanceUsingPOST**](CaseIapiRestControllerApi.md#unblockInstanceUsingPOST) | **POST** /v1/unblockInstance | unblockInstance
[**unblockMethodUsingPOST**](CaseIapiRestControllerApi.md#unblockMethodUsingPOST) | **POST** /v1/unblockMethod | unblockMethod
[**verifyTransactionUsingPOST**](CaseIapiRestControllerApi.md#verifyTransactionUsingPOST) | **POST** /v1/verifyTransaction | verifyTransaction


## **activateInstanceUsingPOST**

activateInstance

### Example
```bash
 activateInstanceUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**ActivateInstanceRequest**](ActivateInstanceRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**ActivateInstanceResponse**](ActivateInstanceResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **activateMethodUsingPOST**

activateMethod

### Example
```bash
 activateMethodUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**ActivateMethodRequest**](ActivateMethodRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**ActivateMethodResponse**](ActivateMethodResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **blockInstanceUsingPOST**

blockInstance

### Example
```bash
 blockInstanceUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**BlockInstanceRequest**](BlockInstanceRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**BlockInstanceResponse**](BlockInstanceResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **blockMethodUsingPOST**

blockMethod

### Example
```bash
 blockMethodUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**BlockMethodRequest**](BlockMethodRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**BlockMethodResponse**](BlockMethodResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **cancelTransactionUsingPOST**

cancelTransaction

### Example
```bash
 cancelTransactionUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**CancelTransactionRequest**](CancelTransactionRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**CancelTransactionResponse**](CancelTransactionResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **deactivateInstanceUsingPOST**

deactivateInstance

### Example
```bash
 deactivateInstanceUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**DeactivateInstanceRequest**](DeactivateInstanceRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**DeactivateInstanceResponse**](DeactivateInstanceResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **deactivateMethodUsingPOST**

deactivateMethod

### Example
```bash
 deactivateMethodUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**DeactivateMethodRequest**](DeactivateMethodRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**DeactivateMethodResponse**](DeactivateMethodResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **getActivationCodeUsingPOST**

getActivationCode

### Example
```bash
 getActivationCodeUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**GetActivationCodeRequest**](GetActivationCodeRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**GetActivationCodeResponse**](GetActivationCodeResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **getMethodInfoUsingPOST**

getMethodInfo

### Example
```bash
 getMethodInfoUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**GetMethodInfoRequest**](GetMethodInfoRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**GetMethodInfoResponse**](GetMethodInfoResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **getMethodParamsUsingPOST**

getMethodParams

### Example
```bash
 getMethodParamsUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**GetMethodParamsRequest**](GetMethodParamsRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**GetMethodParamsResponse**](GetMethodParamsResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **getTransactionStateUsingPOST**

getTransactionState

### Example
```bash
 getTransactionStateUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**GetTransactionStateRequest**](GetTransactionStateRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**GetTransactionStateResponse**](GetTransactionStateResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **initiateInstanceUsingPOST**

initiateInstance

### Example
```bash
 initiateInstanceUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**InitiateInstanceRequest**](InitiateInstanceRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**InitiateInstanceResponse**](InitiateInstanceResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **initiateTransactionUsingPOST**

initiateTransaction

### Example
```bash
 initiateTransactionUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**InitiateTransactionRequest**](InitiateTransactionRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**InitiateTransactionResponse**](InitiateTransactionResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **setInstanceNameUsingPOST**

setInstanceName

### Example
```bash
 setInstanceNameUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**SetInstanceNameRequest**](SetInstanceNameRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**SetInstanceNameResponse**](SetInstanceNameResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **unblockInstanceUsingPOST**

unblockInstance

### Example
```bash
 unblockInstanceUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**UnblockInstanceRequest**](UnblockInstanceRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**UnblockInstanceResponse**](UnblockInstanceResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **unblockMethodUsingPOST**

unblockMethod

### Example
```bash
 unblockMethodUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**UnblockMethodRequest**](UnblockMethodRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**UnblockMethodResponse**](UnblockMethodResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

## **verifyTransactionUsingPOST**

verifyTransaction

### Example
```bash
 verifyTransactionUsingPOST X-TRN-ID:value X-CHANNEL-ID:value
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **xTRNID** | **string** | X-TRN-ID | [default to 2]
 **req** | [**VerifyTransactionRequest**](VerifyTransactionRequest.md) | req |
 **xCHANNELID** | **string** | X-CHANNEL-ID | [optional] [default to 1]

### Return type

[**VerifyTransactionResponse**](VerifyTransactionResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=UTF-8
 - **Accept**: application/json;charset=UTF-8

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

