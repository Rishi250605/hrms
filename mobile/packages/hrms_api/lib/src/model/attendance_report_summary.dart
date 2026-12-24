//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attendance_report_summary.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AttendanceReportSummary {
  /// Returns a new [AttendanceReportSummary] instance.
  AttendanceReportSummary({
    required this.present,

    required this.oneAndHalfShift,

    required this.doubleShift,

    required this.absent,

    required this.halfDay,

    required this.leave,

    required this.onDuty,

    required this.weeklyOff,

    required this.holiday,

    required this.totalShifts,

    required this.pending,

    required this.rejected,

    required this.notMarked,
  });

  /// Days with one full shift (P)
  @JsonKey(name: r'present', required: true, includeIfNull: false)
  final int present;

  /// Days marked 1.5P
  @JsonKey(name: r'oneAndHalfShift', required: true, includeIfNull: false)
  final int oneAndHalfShift;

  /// Days marked 2P
  @JsonKey(name: r'doubleShift', required: true, includeIfNull: false)
  final int doubleShift;

  @JsonKey(name: r'absent', required: true, includeIfNull: false)
  final int absent;

  @JsonKey(name: r'halfDay', required: true, includeIfNull: false)
  final int halfDay;

  @JsonKey(name: r'leave', required: true, includeIfNull: false)
  final int leave;

  @JsonKey(name: r'onDuty', required: true, includeIfNull: false)
  final int onDuty;

  @JsonKey(name: r'weeklyOff', required: true, includeIfNull: false)
  final int weeklyOff;

  @JsonKey(name: r'holiday', required: true, includeIfNull: false)
  final int holiday;

  /// P×1 + 1.5P×1.5 + 2P×2 + HD×0.5 + OD×1 (approved days)
  @JsonKey(name: r'totalShifts', required: true, includeIfNull: false)
  final num totalShifts;

  /// Self-marks waiting for approval
  @JsonKey(name: r'pending', required: true, includeIfNull: false)
  final int pending;

  @JsonKey(name: r'rejected', required: true, includeIfNull: false)
  final int rejected;

  /// Past days (from joining) with no mark
  @JsonKey(name: r'notMarked', required: true, includeIfNull: false)
  final int notMarked;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AttendanceReportSummary &&
          other.present == present &&
          other.oneAndHalfShift == oneAndHalfShift &&
          other.doubleShift == doubleShift &&
          other.absent == absent &&
          other.halfDay == halfDay &&
          other.leave == leave &&
          other.onDuty == onDuty &&
          other.weeklyOff == weeklyOff &&
          other.holiday == holiday &&
          other.totalShifts == totalShifts &&
          other.pending == pending &&
          other.rejected == rejected &&
          other.notMarked == notMarked;

  @override
  int get hashCode =>
      present.hashCode +
      oneAndHalfShift.hashCode +
      doubleShift.hashCode +
      absent.hashCode +
      halfDay.hashCode +
      leave.hashCode +
      onDuty.hashCode +
      weeklyOff.hashCode +
      holiday.hashCode +
      totalShifts.hashCode +
      pending.hashCode +
      rejected.hashCode +
      notMarked.hashCode;

  factory AttendanceReportSummary.fromJson(Map<String, dynamic> json) =>
      _$AttendanceReportSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceReportSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
