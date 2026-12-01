//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'employee_reject_body.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EmployeeRejectBody {
  /// Returns a new [EmployeeRejectBody] instance.
  EmployeeRejectBody({required this.reason});

  @JsonKey(name: r'reason', required: true, includeIfNull: false)
  final String reason;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EmployeeRejectBody && other.reason == reason;

  @override
  int get hashCode => reason.hashCode;

  factory EmployeeRejectBody.fromJson(Map<String, dynamic> json) =>
      _$EmployeeRejectBodyFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeRejectBodyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
