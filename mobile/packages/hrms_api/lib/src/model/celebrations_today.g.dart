// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'celebrations_today.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CelebrationsTodayCWProxy {
  CelebrationsToday date(String date);

  CelebrationsToday mine(List<CelebrationsTodayMineInner> mine);

  CelebrationsToday people(List<CelebrationItem> people);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CelebrationsToday(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CelebrationsToday(...).copyWith(id: 12, name: "My name")
  /// ````
  CelebrationsToday call({
    String date,
    List<CelebrationsTodayMineInner> mine,
    List<CelebrationItem> people,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCelebrationsToday.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCelebrationsToday.copyWith.fieldName(...)`
class _$CelebrationsTodayCWProxyImpl implements _$CelebrationsTodayCWProxy {
  const _$CelebrationsTodayCWProxyImpl(this._value);

  final CelebrationsToday _value;

  @override
  CelebrationsToday date(String date) => this(date: date);

  @override
  CelebrationsToday mine(List<CelebrationsTodayMineInner> mine) =>
      this(mine: mine);

  @override
  CelebrationsToday people(List<CelebrationItem> people) =>
      this(people: people);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CelebrationsToday(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CelebrationsToday(...).copyWith(id: 12, name: "My name")
  /// ````
  CelebrationsToday call({
    Object? date = const $CopyWithPlaceholder(),
    Object? mine = const $CopyWithPlaceholder(),
    Object? people = const $CopyWithPlaceholder(),
  }) {
    return CelebrationsToday(
      date: date == const $CopyWithPlaceholder()
          ? _value.date
          // ignore: cast_nullable_to_non_nullable
          : date as String,
      mine: mine == const $CopyWithPlaceholder()
          ? _value.mine
          // ignore: cast_nullable_to_non_nullable
          : mine as List<CelebrationsTodayMineInner>,
      people: people == const $CopyWithPlaceholder()
          ? _value.people
          // ignore: cast_nullable_to_non_nullable
          : people as List<CelebrationItem>,
    );
  }
}

extension $CelebrationsTodayCopyWith on CelebrationsToday {
  /// Returns a callable class that can be used as follows: `instanceOfCelebrationsToday.copyWith(...)` or like so:`instanceOfCelebrationsToday.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CelebrationsTodayCWProxy get copyWith =>
      _$CelebrationsTodayCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CelebrationsToday _$CelebrationsTodayFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CelebrationsToday', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['date', 'mine', 'people']);
      final val = CelebrationsToday(
        date: $checkedConvert('date', (v) => v as String),
        mine: $checkedConvert(
          'mine',
          (v) => (v as List<dynamic>)
              .map(
                (e) => CelebrationsTodayMineInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
        people: $checkedConvert(
          'people',
          (v) => (v as List<dynamic>)
              .map((e) => CelebrationItem.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CelebrationsTodayToJson(CelebrationsToday instance) =>
    <String, dynamic>{
      'date': instance.date,
      'mine': instance.mine.map((e) => e.toJson()).toList(),
      'people': instance.people.map((e) => e.toJson()).toList(),
    };
