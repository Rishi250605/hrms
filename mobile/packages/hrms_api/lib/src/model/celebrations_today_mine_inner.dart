//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hrms_api/src/model/celebration_kind.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'celebrations_today_mine_inner.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CelebrationsTodayMineInner {
  /// Returns a new [CelebrationsTodayMineInner] instance.
  CelebrationsTodayMineInner({required this.kind, required this.years});

  @JsonKey(name: r'kind', required: true, includeIfNull: false)
  final CelebrationKind kind;

  @JsonKey(name: r'years', required: true, includeIfNull: true)
  final int? years;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CelebrationsTodayMineInner &&
          other.kind == kind &&
          other.years == years;

  @override
  int get hashCode => kind.hashCode + (years == null ? 0 : years.hashCode);

  factory CelebrationsTodayMineInner.fromJson(Map<String, dynamic> json) =>
      _$CelebrationsTodayMineInnerFromJson(json);

  Map<String, dynamic> toJson() => _$CelebrationsTodayMineInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
