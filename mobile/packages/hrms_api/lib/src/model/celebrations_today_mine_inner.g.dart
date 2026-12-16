// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'celebrations_today_mine_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CelebrationsTodayMineInnerCWProxy {
  CelebrationsTodayMineInner kind(CelebrationKind kind);

  CelebrationsTodayMineInner years(int? years);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CelebrationsTodayMineInner(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CelebrationsTodayMineInner(...).copyWith(id: 12, name: "My name")
  /// ````
  CelebrationsTodayMineInner call({CelebrationKind kind, int? years});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCelebrationsTodayMineInner.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCelebrationsTodayMineInner.copyWith.fieldName(...)`
class _$CelebrationsTodayMineInnerCWProxyImpl
    implements _$CelebrationsTodayMineInnerCWProxy {
  const _$CelebrationsTodayMineInnerCWProxyImpl(this._value);

  final CelebrationsTodayMineInner _value;

  @override
  CelebrationsTodayMineInner kind(CelebrationKind kind) => this(kind: kind);

  @override
  CelebrationsTodayMineInner years(int? years) => this(years: years);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CelebrationsTodayMineInner(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CelebrationsTodayMineInner(...).copyWith(id: 12, name: "My name")
  /// ````
  CelebrationsTodayMineInner call({
    Object? kind = const $CopyWithPlaceholder(),
    Object? years = const $CopyWithPlaceholder(),
  }) {
    return CelebrationsTodayMineInner(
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

extension $CelebrationsTodayMineInnerCopyWith on CelebrationsTodayMineInner {
  /// Returns a callable class that can be used as follows: `instanceOfCelebrationsTodayMineInner.copyWith(...)` or like so:`instanceOfCelebrationsTodayMineInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CelebrationsTodayMineInnerCWProxy get copyWith =>
      _$CelebrationsTodayMineInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CelebrationsTodayMineInner _$CelebrationsTodayMineInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CelebrationsTodayMineInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['kind', 'years']);
  final val = CelebrationsTodayMineInner(
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(_$CelebrationKindEnumMap, v),
    ),
    years: $checkedConvert('years', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$CelebrationsTodayMineInnerToJson(
  CelebrationsTodayMineInner instance,
) => <String, dynamic>{
  'kind': _$CelebrationKindEnumMap[instance.kind]!,
  'years': instance.years,
};

const _$CelebrationKindEnumMap = {
  CelebrationKind.BIRTHDAY: 'BIRTHDAY',
  CelebrationKind.WORK_ANNIVERSARY: 'WORK_ANNIVERSARY',
};
