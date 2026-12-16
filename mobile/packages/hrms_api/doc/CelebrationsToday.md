# hrms_api.model.CelebrationsToday

## Load the model package
```dart
import 'package:hrms_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**date** | **String** | Calendar date (IST business date) | 
**mine** | [**List&lt;CelebrationsTodayMineInner&gt;**](CelebrationsTodayMineInner.md) | The caller's own birthday / work anniversary today | 
**people** | [**List&lt;CelebrationItem&gt;**](CelebrationItem.md) | Birthdays and work anniversaries today of the people the caller sees (not the caller) | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


