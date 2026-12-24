//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hrms_api/src/model/joining_date_history_items_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'joining_date_history.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JoiningDateHistory {
  /// Returns a new [JoiningDateHistory] instance.
  JoiningDateHistory({required this.items});

  /// Newest first
  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<JoiningDateHistoryItemsInner> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is JoiningDateHistory && other.items == items;

  @override
  int get hashCode => items.hashCode;

  factory JoiningDateHistory.fromJson(Map<String, dynamic> json) =>
      _$JoiningDateHistoryFromJson(json);

  Map<String, dynamic> toJson() => _$JoiningDateHistoryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
