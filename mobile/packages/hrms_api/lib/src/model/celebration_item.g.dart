// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'celebration_item.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CelebrationItemCWProxy {
  CelebrationItem employee(AttendanceEmployee employee);

  CelebrationItem businessUnit(BusinessUnitRef? businessUnit);

  CelebrationItem kind(CelebrationKind kind);

  CelebrationItem years(int? years);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CelebrationItem(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CelebrationItem(...).copyWith(id: 12, name: "My name")
  /// ````
  CelebrationItem call({
    AttendanceEmployee employee,
    BusinessUnitRef? businessUnit,
    CelebrationKind kind,
    int? years,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCelebrationItem.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCelebrationItem.copyWith.fieldName(...)`
class _$CelebrationItemCWProxyImpl implements _$CelebrationItemCWProxy {
  const _$CelebrationItemCWProxyImpl(this._value);

  final CelebrationItem _value;

  @override
  CelebrationItem employee(AttendanceEmployee employee) =>
      this(employee: employee);

  @override
  CelebrationItem businessUnit(BusinessUnitRef? businessUnit) =>
      this(businessUnit: businessUnit);

  @override
  CelebrationItem kind(CelebrationKind kind) => this(kind: kind);

  @override
  CelebrationItem years(int? years) => this(years: years);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CelebrationItem(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CelebrationItem(...).copyWith(id: 12, name: "My name")
  /// ````
  CelebrationItem call({
    Object? employee = const $CopyWithPlaceholder(),
    Object? businessUnit = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? years = const $CopyWithPlaceholder(),
  }) {
    return CelebrationItem(
      employee: employee == const $CopyWithPlaceholder()
          ? _value.employee
          // ignore: cast_nullable_to_non_nullable
          : employee as AttendanceEmployee,
      businessUnit: businessUnit == const $CopyWithPlaceholder()
          ? _value.businessUnit
          // ignore: cast_nullable_to_non_nullable
          : businessUnit as BusinessUnitRef?,
      kind: kind == const $CopyWithPlaceholder()
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as CelebrationKind,
      years: years == const $CopyWithPlaceholder()
          ? _value.years
          // ignore: cast_nullable_to_non_nullable
          : years as int?,
    );
  }
}

extension $CelebrationItemCopyWith on CelebrationItem {
  /// Returns a callable class that can be used as follows: `instanceOfCelebrationItem.copyWith(...)` or like so:`instanceOfCelebrationItem.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CelebrationItemCWProxy get copyWith => _$CelebrationItemCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CelebrationItem _$CelebrationItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CelebrationItem', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['employee', 'businessUnit', 'kind', 'years'],
      );
      final val = CelebrationItem(
        employee: $checkedConvert(
          'employee',
          (v) => AttendanceEmployee.fromJson(v as Map<String, dynamic>),
        ),
        businessUnit: $checkedConvert(
          'businessUnit',
          (v) => v == null
              ? null
              : BusinessUnitRef.fromJson(v as Map<String, dynamic>),
        ),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$CelebrationKindEnumMap, v),
        ),
        years: $checkedConvert('years', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$CelebrationItemToJson(CelebrationItem instance) =>
    <String, dynamic>{
      'employee': instance.employee.toJson(),
      'businessUnit': instance.businessUnit?.toJson(),
      'kind': _$CelebrationKindEnumMap[instance.kind]!,
      'years': instance.years,
    };

const _$CelebrationKindEnumMap = {
  CelebrationKind.BIRTHDAY: 'BIRTHDAY',
  CelebrationKind.WORK_ANNIVERSARY: 'WORK_ANNIVERSARY',
};
