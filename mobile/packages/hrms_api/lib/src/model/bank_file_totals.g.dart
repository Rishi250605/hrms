// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_file_totals.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BankFileTotalsCWProxy {
  BankFileTotals requests(int requests);

  BankFileTotals totalPaise(int totalPaise);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BankFileTotals(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BankFileTotals(...).copyWith(id: 12, name: "My name")
  /// ````
  BankFileTotals call({int requests, int totalPaise});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfBankFileTotals.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfBankFileTotals.copyWith.fieldName(...)`
class _$BankFileTotalsCWProxyImpl implements _$BankFileTotalsCWProxy {
  const _$BankFileTotalsCWProxyImpl(this._value);

  final BankFileTotals _value;

  @override
  BankFileTotals requests(int requests) => this(requests: requests);

  @override
  BankFileTotals totalPaise(int totalPaise) => this(totalPaise: totalPaise);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BankFileTotals(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BankFileTotals(...).copyWith(id: 12, name: "My name")
  /// ````
  BankFileTotals call({
    Object? requests = const $CopyWithPlaceholder(),
    Object? totalPaise = const $CopyWithPlaceholder(),
  }) {
    return BankFileTotals(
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

extension $BankFileTotalsCopyWith on BankFileTotals {
  /// Returns a callable class that can be used as follows: `instanceOfBankFileTotals.copyWith(...)` or like so:`instanceOfBankFileTotals.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BankFileTotalsCWProxy get copyWith => _$BankFileTotalsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankFileTotals _$BankFileTotalsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BankFileTotals', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['requests', 'totalPaise']);
      final val = BankFileTotals(
        requests: $checkedConvert('requests', (v) => (v as num).toInt()),
        totalPaise: $checkedConvert('totalPaise', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$BankFileTotalsToJson(BankFileTotals instance) =>
    <String, dynamic>{
      'requests': instance.requests,
      'totalPaise': instance.totalPaise,
    };
