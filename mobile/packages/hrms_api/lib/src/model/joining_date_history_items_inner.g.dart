// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joining_date_history_items_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$JoiningDateHistoryItemsInnerCWProxy {
  JoiningDateHistoryItemsInner from(String from);

  JoiningDateHistoryItemsInner to(String to);

  JoiningDateHistoryItemsInner changedByName(String changedByName);

  JoiningDateHistoryItemsInner changedAt(DateTime changedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JoiningDateHistoryItemsInner(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JoiningDateHistoryItemsInner(...).copyWith(id: 12, name: "My name")
  /// ````
  JoiningDateHistoryItemsInner call({
    String from,
    String to,
    String changedByName,
    DateTime changedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfJoiningDateHistoryItemsInner.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfJoiningDateHistoryItemsInner.copyWith.fieldName(...)`
class _$JoiningDateHistoryItemsInnerCWProxyImpl
    implements _$JoiningDateHistoryItemsInnerCWProxy {
  const _$JoiningDateHistoryItemsInnerCWProxyImpl(this._value);

  final JoiningDateHistoryItemsInner _value;

  @override
  JoiningDateHistoryItemsInner from(String from) => this(from: from);

  @override
  JoiningDateHistoryItemsInner to(String to) => this(to: to);

  @override
  JoiningDateHistoryItemsInner changedByName(String changedByName) =>
      this(changedByName: changedByName);

  @override
  JoiningDateHistoryItemsInner changedAt(DateTime changedAt) =>
      this(changedAt: changedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JoiningDateHistoryItemsInner(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JoiningDateHistoryItemsInner(...).copyWith(id: 12, name: "My name")
  /// ````
  JoiningDateHistoryItemsInner call({
    Object? from = const $CopyWithPlaceholder(),
    Object? to = const $CopyWithPlaceholder(),
    Object? changedByName = const $CopyWithPlaceholder(),
    Object? changedAt = const $CopyWithPlaceholder(),
  }) {
    return JoiningDateHistoryItemsInner(
      from: from == const $CopyWithPlaceholder()
          ? _value.from
          // ignore: cast_nullable_to_non_nullable
          : from as String,
      to: to == const $CopyWithPlaceholder()
          ? _value.to
          // ignore: cast_nullable_to_non_nullable
          : to as String,
      changedByName: changedByName == const $CopyWithPlaceholder()
          ? _value.changedByName
          // ignore: cast_nullable_to_non_nullable
          : changedByName as String,
      changedAt: changedAt == const $CopyWithPlaceholder()
          ? _value.changedAt
          // ignore: cast_nullable_to_non_nullable
          : changedAt as DateTime,
    );
  }
}

extension $JoiningDateHistoryItemsInnerCopyWith
    on JoiningDateHistoryItemsInner {
  /// Returns a callable class that can be used as follows: `instanceOfJoiningDateHistoryItemsInner.copyWith(...)` or like so:`instanceOfJoiningDateHistoryItemsInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$JoiningDateHistoryItemsInnerCWProxy get copyWith =>
      _$JoiningDateHistoryItemsInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoiningDateHistoryItemsInner _$JoiningDateHistoryItemsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('JoiningDateHistoryItemsInner', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['from', 'to', 'changedByName', 'changedAt'],
  );
  final val = JoiningDateHistoryItemsInner(
    from: $checkedConvert('from', (v) => v as String),
    to: $checkedConvert('to', (v) => v as String),
    changedByName: $checkedConvert('changedByName', (v) => v as String),
    changedAt: $checkedConvert('changedAt', (v) => DateTime.parse(v as String)),
  );
  return val;
});

Map<String, dynamic> _$JoiningDateHistoryItemsInnerToJson(
  JoiningDateHistoryItemsInner instance,
) => <String, dynamic>{
  'from': instance.from,
  'to': instance.to,
  'changedByName': instance.changedByName,
  'changedAt': instance.changedAt.toIso8601String(),
};
