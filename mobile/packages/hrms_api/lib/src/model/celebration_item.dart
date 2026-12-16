//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hrms_api/src/model/celebration_kind.dart';
import 'package:hrms_api/src/model/business_unit_ref.dart';
import 'package:hrms_api/src/model/attendance_employee.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'celebration_item.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CelebrationItem {
  /// Returns a new [CelebrationItem] instance.
  CelebrationItem({
    required this.employee,

    required this.businessUnit,

    required this.kind,

    required this.years,
  });

  @JsonKey(name: r'employee', required: true, includeIfNull: false)
  final AttendanceEmployee employee;

  @JsonKey(name: r'businessUnit', required: true, includeIfNull: true)
  final BusinessUnitRef? businessUnit;

  @JsonKey(name: r'kind', required: true, includeIfNull: false)
  final CelebrationKind kind;

  /// Completed years of service (work anniversaries only; ages are never returned)
  @JsonKey(name: r'years', required: true, includeIfNull: true)
  final int? years;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CelebrationItem &&
          other.employee == employee &&
          other.businessUnit == businessUnit &&
          other.kind == kind &&
          other.years == years;

  @override
  int get hashCode =>
      employee.hashCode +
      (businessUnit == null ? 0 : businessUnit.hashCode) +
      kind.hashCode +
      (years == null ? 0 : years.hashCode);

  factory CelebrationItem.fromJson(Map<String, dynamic> json) =>
      _$CelebrationItemFromJson(json);

  Map<String, dynamic> toJson() => _$CelebrationItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
