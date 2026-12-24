//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hrms_api/src/model/bank_detail_issue.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'allowance_bank_report_warnings_inner.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AllowanceBankReportWarningsInner {
  /// Returns a new [AllowanceBankReportWarningsInner] instance.
  AllowanceBankReportWarningsInner({
    required this.employeeId,

    required this.empCode,

    required this.name,

    required this.issues,

    required this.requests,

    required this.totalPaise,
  });

  @JsonKey(name: r'employeeId', required: true, includeIfNull: false)
  final String employeeId;

  @JsonKey(name: r'empCode', required: true, includeIfNull: false)
  final String empCode;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'issues', required: true, includeIfNull: false)
  final List<BankDetailIssue> issues;

  @JsonKey(name: r'requests', required: true, includeIfNull: false)
  final int requests;

  @JsonKey(name: r'totalPaise', required: true, includeIfNull: false)
  final int totalPaise;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AllowanceBankReportWarningsInner &&
          other.employeeId == employeeId &&
          other.empCode == empCode &&
          other.name == name &&
          other.issues == issues &&
          other.requests == requests &&
          other.totalPaise == totalPaise;

  @override
  int get hashCode =>
      employeeId.hashCode +
      empCode.hashCode +
      name.hashCode +
      issues.hashCode +
      requests.hashCode +
      totalPaise.hashCode;

  factory AllowanceBankReportWarningsInner.fromJson(
    Map<String, dynamic> json,
  ) => _$AllowanceBankReportWarningsInnerFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AllowanceBankReportWarningsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
