// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allowance_bank_report_warnings_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AllowanceBankReportWarningsInnerCWProxy {
  AllowanceBankReportWarningsInner employeeId(String employeeId);

  AllowanceBankReportWarningsInner empCode(String empCode);

  AllowanceBankReportWarningsInner name(String name);

  AllowanceBankReportWarningsInner issues(List<BankDetailIssue> issues);

  AllowanceBankReportWarningsInner requests(int requests);

  AllowanceBankReportWarningsInner totalPaise(int totalPaise);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AllowanceBankReportWarningsInner(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AllowanceBankReportWarningsInner(...).copyWith(id: 12, name: "My name")
  /// ````
  AllowanceBankReportWarningsInner call({
    String employeeId,
    String empCode,
    String name,
    List<BankDetailIssue> issues,
    int requests,
    int totalPaise,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAllowanceBankReportWarningsInner.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAllowanceBankReportWarningsInner.copyWith.fieldName(...)`
class _$AllowanceBankReportWarningsInnerCWProxyImpl
    implements _$AllowanceBankReportWarningsInnerCWProxy {
  const _$AllowanceBankReportWarningsInnerCWProxyImpl(this._value);

  final AllowanceBankReportWarningsInner _value;

  @override
  AllowanceBankReportWarningsInner employeeId(String employeeId) =>
      this(employeeId: employeeId);

  @override
  AllowanceBankReportWarningsInner empCode(String empCode) =>
      this(empCode: empCode);

  @override
  AllowanceBankReportWarningsInner name(String name) => this(name: name);

  @override
  AllowanceBankReportWarningsInner issues(List<BankDetailIssue> issues) =>
      this(issues: issues);

  @override
  AllowanceBankReportWarningsInner requests(int requests) =>
      this(requests: requests);

  @override
  AllowanceBankReportWarningsInner totalPaise(int totalPaise) =>
      this(totalPaise: totalPaise);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AllowanceBankReportWarningsInner(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AllowanceBankReportWarningsInner(...).copyWith(id: 12, name: "My name")
  /// ````
  AllowanceBankReportWarningsInner call({
    Object? employeeId = const $CopyWithPlaceholder(),
    Object? empCode = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? issues = const $CopyWithPlaceholder(),
    Object? requests = const $CopyWithPlaceholder(),
    Object? totalPaise = const $CopyWithPlaceholder(),
  }) {
    return AllowanceBankReportWarningsInner(
      employeeId: employeeId == const $CopyWithPlaceholder()
          ? _value.employeeId
          // ignore: cast_nullable_to_non_nullable
          : employeeId as String,
      empCode: empCode == const $CopyWithPlaceholder()
          ? _value.empCode
          // ignore: cast_nullable_to_non_nullable
          : empCode as String,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      issues: issues == const $CopyWithPlaceholder()
          ? _value.issues
          // ignore: cast_nullable_to_non_nullable
          : issues as List<BankDetailIssue>,
      requests: requests == const $CopyWithPlaceholder()
          ? _value.requests
          // ignore: cast_nullable_to_non_nullable
          : requests as int,
      totalPaise: totalPaise == const $CopyWithPlaceholder()
          ? _value.totalPaise
          // ignore: cast_nullable_to_non_nullable
          : totalPaise as int,
    );
  }
}

extension $AllowanceBankReportWarningsInnerCopyWith
    on AllowanceBankReportWarningsInner {
  /// Returns a callable class that can be used as follows: `instanceOfAllowanceBankReportWarningsInner.copyWith(...)` or like so:`instanceOfAllowanceBankReportWarningsInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AllowanceBankReportWarningsInnerCWProxy get copyWith =>
      _$AllowanceBankReportWarningsInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllowanceBankReportWarningsInner _$AllowanceBankReportWarningsInnerFromJson(
  Map<String, dynamic> json,
) =>
    $checkedCreate('AllowanceBankReportWarningsInner', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'employeeId',
          'empCode',
          'name',
          'issues',
          'requests',
          'totalPaise',
        ],
      );
      final val = AllowanceBankReportWarningsInner(
        employeeId: $checkedConvert('employeeId', (v) => v as String),
        empCode: $checkedConvert('empCode', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        issues: $checkedConvert(
          'issues',
          (v) => (v as List<dynamic>)
              .map((e) => $enumDecode(_$BankDetailIssueEnumMap, e))
              .toList(),
        ),
        requests: $checkedConvert('requests', (v) => (v as num).toInt()),
        totalPaise: $checkedConvert('totalPaise', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AllowanceBankReportWarningsInnerToJson(
  AllowanceBankReportWarningsInner instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'empCode': instance.empCode,
  'name': instance.name,
  'issues': instance.issues.map((e) => _$BankDetailIssueEnumMap[e]!).toList(),
  'requests': instance.requests,
  'totalPaise': instance.totalPaise,
};

const _$BankDetailIssueEnumMap = {
  BankDetailIssue.MISSING_ACCOUNT: 'MISSING_ACCOUNT',
  BankDetailIssue.INVALID_ACCOUNT: 'INVALID_ACCOUNT',
  BankDetailIssue.MISSING_IFSC: 'MISSING_IFSC',
  BankDetailIssue.INVALID_IFSC: 'INVALID_IFSC',
};
