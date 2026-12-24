// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joining_date_history.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$JoiningDateHistoryCWProxy {
  JoiningDateHistory items(List<JoiningDateHistoryItemsInner> items);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JoiningDateHistory(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JoiningDateHistory(...).copyWith(id: 12, name: "My name")
  /// ````
  JoiningDateHistory call({List<JoiningDateHistoryItemsInner> items});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfJoiningDateHistory.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfJoiningDateHistory.copyWith.fieldName(...)`
class _$JoiningDateHistoryCWProxyImpl implements _$JoiningDateHistoryCWProxy {
  const _$JoiningDateHistoryCWProxyImpl(this._value);

  final JoiningDateHistory _value;

  @override
  JoiningDateHistory items(List<JoiningDateHistoryItemsInner> items) =>
      this(items: items);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JoiningDateHistory(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JoiningDateHistory(...).copyWith(id: 12, name: "My name")
  /// ````
  JoiningDateHistory call({Object? items = const $CopyWithPlaceholder()}) {
    return JoiningDateHistory(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<JoiningDateHistoryItemsInner>,
    );
  }
}

extension $JoiningDateHistoryCopyWith on JoiningDateHistory {
  /// Returns a callable class that can be used as follows: `instanceOfJoiningDateHistory.copyWith(...)` or like so:`instanceOfJoiningDateHistory.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$JoiningDateHistoryCWProxy get copyWith =>
      _$JoiningDateHistoryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoiningDateHistory _$JoiningDateHistoryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('JoiningDateHistory', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = JoiningDateHistory(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map(
                (e) => JoiningDateHistoryItemsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$JoiningDateHistoryToJson(JoiningDateHistory instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
