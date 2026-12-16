//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hrms_api/src/model/celebration_item.dart';
import 'package:hrms_api/src/model/celebrations_today_mine_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'celebrations_today.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CelebrationsToday {
  /// Returns a new [CelebrationsToday] instance.
  CelebrationsToday({
    required this.date,

    required this.mine,

    required this.people,
  });

  /// Calendar date (IST business date)
  @JsonKey(name: r'date', required: true, includeIfNull: false)
  final String date;

  /// The caller's own birthday / work anniversary today
  @JsonKey(name: r'mine', required: true, includeIfNull: false)
  final List<CelebrationsTodayMineInner> mine;

  /// Birthdays and work anniversaries today of the people the caller sees (not the caller)
  @JsonKey(name: r'people', required: true, includeIfNull: false)
  final List<CelebrationItem> people;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CelebrationsToday &&
          other.date == date &&
          other.mine == mine &&
          other.people == people;

  @override
  int get hashCode => date.hashCode + mine.hashCode + people.hashCode;

  factory CelebrationsToday.fromJson(Map<String, dynamic> json) =>
      _$CelebrationsTodayFromJson(json);

  Map<String, dynamic> toJson() => _$CelebrationsTodayToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
