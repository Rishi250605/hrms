// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_reject_body.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EmployeeRejectBodyCWProxy {
  EmployeeRejectBody reason(String reason);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `EmployeeRejectBody(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// EmployeeRejectBody(...).copyWith(id: 12, name: "My name")
  /// ````
  EmployeeRejectBody call({String reason});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfEmployeeRejectBody.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfEmployeeRejectBody.copyWith.fieldName(...)`
class _$EmployeeRejectBodyCWProxyImpl implements _$EmployeeRejectBodyCWProxy {
  const _$EmployeeRejectBodyCWProxyImpl(this._value);

  final EmployeeRejectBody _value;

  @override
  EmployeeRejectBody reason(String reason) => this(reason: reason);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `EmployeeRejectBody(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// EmployeeRejectBody(...).copyWith(id: 12, name: "My name")
  /// ````
  EmployeeRejectBody call({Object? reason = const $CopyWithPlaceholder()}) {
    return EmployeeRejectBody(
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as String,
    );
  }
}

extension $EmployeeRejectBodyCopyWith on EmployeeRejectBody {
  /// Returns a callable class that can be used as follows: `instanceOfEmployeeRejectBody.copyWith(...)` or like so:`instanceOfEmployeeRejectBody.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EmployeeRejectBodyCWProxy get copyWith =>
      _$EmployeeRejectBodyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeRejectBody _$EmployeeRejectBodyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EmployeeRejectBody', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason']);
      final val = EmployeeRejectBody(
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$EmployeeRejectBodyToJson(EmployeeRejectBody instance) =>
    <String, dynamic>{'reason': instance.reason};
