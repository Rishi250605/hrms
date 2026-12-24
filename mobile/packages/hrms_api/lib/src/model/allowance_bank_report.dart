//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hrms_api/src/model/allowance_bank_report_warnings_inner.dart';
import 'package:hrms_api/src/model/bank_file_totals.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'allowance_bank_report.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AllowanceBankReport {
  /// Returns a new [AllowanceBankReport] instance.
  AllowanceBankReport({
    required this.from,

    required this.to,

    required this.apw,

    required this.apo,

    required this.warnings,
  });

  /// Calendar date (IST business date)
  @JsonKey(name: r'from', required: true, includeIfNull: false)
  final String from;

  /// Calendar date (IST business date)
  @JsonKey(name: r'to', required: true, includeIfNull: false)
  final String to;

  @JsonKey(name: r'apw', required: true, includeIfNull: false)
  final BankFileTotals apw;

  @JsonKey(name: r'apo', required: true, includeIfNull: false)
  final BankFileTotals apo;

  /// People with approved allowances who are left out of both files because their bank details are incomplete
  @JsonKey(name: r'warnings', required: true, includeIfNull: false)
  final List<AllowanceBankReportWarningsInner> warnings;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AllowanceBankReport &&
          other.from == from &&
          other.to == to &&
          other.apw == apw &&
          other.apo == apo &&
          other.warnings == warnings;

  @override
  int get hashCode =>
      from.hashCode +
      to.hashCode +
      apw.hashCode +
      apo.hashCode +
      warnings.hashCode;

  factory AllowanceBankReport.fromJson(Map<String, dynamic> json) =>
      _$AllowanceBankReportFromJson(json);

  Map<String, dynamic> toJson() => _$AllowanceBankReportToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
