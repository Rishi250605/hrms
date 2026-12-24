//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'joining_date_history_items_inner.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JoiningDateHistoryItemsInner {
  /// Returns a new [JoiningDateHistoryItemsInner] instance.
  JoiningDateHistoryItemsInner({
    required this.from,

    required this.to,

    required this.changedByName,

    required this.changedAt,
  });

  /// Calendar date (IST business date)
  @JsonKey(name: r'from', required: true, includeIfNull: false)
  final String from;

  /// Calendar date (IST business date)
  @JsonKey(name: r'to', required: true, includeIfNull: false)
  final String to;

  @JsonKey(name: r'changedByName', required: true, includeIfNull: false)
  final String changedByName;

  @JsonKey(name: r'changedAt', required: true, includeIfNull: false)
  final DateTime changedAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is JoiningDateHistoryItemsInner &&
          other.from == from &&
          other.to == to &&
          other.changedByName == changedByName &&
          other.changedAt == changedAt;

  @override
  int get hashCode =>
      from.hashCode + to.hashCode + changedByName.hashCode + changedAt.hashCode;

  factory JoiningDateHistoryItemsInner.fromJson(Map<String, dynamic> json) =>
      _$JoiningDateHistoryItemsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$JoiningDateHistoryItemsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
