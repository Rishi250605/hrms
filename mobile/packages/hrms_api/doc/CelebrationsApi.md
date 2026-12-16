# hrms_api.api.CelebrationsApi

## Load the API package
```dart
import 'package:hrms_api/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getCelebrationsToday**](CelebrationsApi.md#getcelebrationstoday) | **GET** /celebrations/today | Today&#39;s birthdays and work anniversaries: my own, and those of the people I see


# **getCelebrationsToday**
> CelebrationsToday getCelebrationsToday(businessUnitId)

Today's birthdays and work anniversaries: my own, and those of the people I see

Any authenticated manager.

### Example
```dart
import 'package:hrms_api/api.dart';

final api = HrmsApi().getCelebrationsApi();
final String businessUnitId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getCelebrationsToday(businessUnitId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CelebrationsApi->getCelebrationsToday: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **businessUnitId** | **String**|  | [optional] 

### Return type

[**CelebrationsToday**](CelebrationsToday.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

