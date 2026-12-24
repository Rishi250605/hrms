# hrms_api.model.AttendanceReportSummary

## Load the model package
```dart
import 'package:hrms_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**present** | **int** | Days with one full shift (P) | 
**oneAndHalfShift** | **int** | Days marked 1.5P | 
**doubleShift** | **int** | Days marked 2P | 
**absent** | **int** |  | 
**halfDay** | **int** |  | 
**leave** | **int** |  | 
**onDuty** | **int** |  | 
**weeklyOff** | **int** |  | 
**holiday** | **int** |  | 
**totalShifts** | **num** | P×1 + 1.5P×1.5 + 2P×2 + HD×0.5 + OD×1 (approved days) | 
**pending** | **int** | Self-marks waiting for approval | 
**rejected** | **int** |  | 
**notMarked** | **int** | Past days (from joining) with no mark | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


