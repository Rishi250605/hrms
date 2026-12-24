// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allowance_bank_report.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AllowanceBankReportCWProxy {
  AllowanceBankReport from(String from);

  AllowanceBankReport to(String to);

  AllowanceBankReport apw(BankFileTotals apw);

  AllowanceBankReport apo(BankFileTotals apo);

  AllowanceBankReport warnings(List<AllowanceBankReportWarningsInner> warnings);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AllowanceBankReport(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AllowanceBankReport(...).copyWith(id: 12, name: "My name")
  /// ````
  AllowanceBankReport call({
    String from,
    String to,
    BankFileTotals apw,
    BankFileTotals apo,
    List<AllowanceBankReportWarningsInner> warnings,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAllowanceBankReport.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAllowanceBankReport.copyWith.fieldName(...)`
class _$AllowanceBankReportCWProxyImpl implements _$AllowanceBankReportCWProxy {
  const _$AllowanceBankReportCWProxyImpl(this._value);

  final AllowanceBankReport _value;

  @override
  AllowanceBankReport from(String from) => this(from: from);

  @override
  AllowanceBankReport to(String to) => this(to: to);

  @override
  AllowanceBankReport apw(BankFileTotals apw) => this(apw: apw);

  @override
  AllowanceBankReport apo(BankFileTotals apo) => this(apo: apo);

  @override
  AllowanceBankReport warnings(
    List<AllowanceBankReportWarningsInner> warnings,
  ) => this(warnings: warnings);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AllowanceBankReport(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AllowanceBankReport(...).copyWith(id: 12, name: "My name")
  /// ````
  AllowanceBankReport call({
    Object? from = const $CopyWithPlaceholder(),
    Object? to = const $CopyWithPlaceholder(),
    Object? apw = const $CopyWithPlaceholder(),
    Object? apo = const $CopyWithPlaceholder(),
    Object? warnings = const $CopyWithPlaceholder(),
  }) {
    return AllowanceBankReport(
      from: from == const $CopyWithPlaceholder()
          ? _value.from
          // ignore: cast_nullable_to_non_nullable
          : from as String,
      to: to == const $CopyWithPlaceholder()
          ? _value.to
          // ignore: cast_nullable_to_non_nullable
          : to as String,
      apw: apw == const $CopyWithPlaceholder()
          ? _value.apw
          // ignore: cast_nullable_to_non_nullable
          : apw as BankFileTotals,
      apo: apo == const $CopyWithPlaceholder()
          ? _value.apo
          // ignore: cast_nullable_to_non_nullable
          : apo as BankFileTotals,
      warnings: warnings == const $CopyWithPlaceholder()
          ? _value.warnings
          // ignore: cast_nullable_to_non_nullable
          : warnings as List<AllowanceBankReportWarningsInner>,
    );
  }
}

extension $AllowanceBankReportCopyWith on AllowanceBankReport {
  /// Returns a callable class that can be used as follows: `instanceOfAllowanceBankReport.copyWith(...)` or like so:`instanceOfAllowanceBankReport.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AllowanceBankReportCWProxy get copyWith =>
      _$AllowanceBankReportCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllowanceBankReport _$AllowanceBankReportFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AllowanceBankReport', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['from', 'to', 'apw', 'apo', 'warnings'],
      );
      final val = AllowanceBankReport(
        from: $checkedConvert('from', (v) => v as String),
        to: $checkedConvert('to', (v) => v as String),
        apw: $checkedConvert(
          'apw',
          (v) => BankFileTotals.fromJson(v as Map<String, dynamic>),
        ),
        apo: $checkedConvert(
          'apo',
          (v) => BankFileTotals.fromJson(v as Map<String, dynamic>),
        ),
        warnings: $checkedConvert(
          'warnings',
          (v) => (v as List<dynamic>)
              .map(
                (e) => AllowanceBankReportWarningsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AllowanceBankReportToJson(
  AllowanceBankReport instance,
) => <String, dynamic>{
  'from': instance.from,
  'to': instance.to,
  'apw': instance.apw.toJson(),
  'apo': instance.apo.toJson(),
  'warnings': instance.warnings.map((e) => e.toJson()).toList(),
};
