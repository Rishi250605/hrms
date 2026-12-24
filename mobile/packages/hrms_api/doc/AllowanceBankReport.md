# hrms_api.model.AllowanceBankReport

## Load the model package
```dart
import 'package:hrms_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**from** | **String** | Calendar date (IST business date) | 
**to** | **String** | Calendar date (IST business date) | 
**apw** | [**BankFileTotals**](BankFileTotals.md) |  | 
**apo** | [**BankFileTotals**](BankFileTotals.md) |  | 
**warnings** | [**List&lt;AllowanceBankReportWarningsInner&gt;**](AllowanceBankReportWarningsInner.md) | People with approved allowances who are left out of both files because their bank details are incomplete | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


