//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bank_file_totals.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BankFileTotals {
  /// Returns a new [BankFileTotals] instance.
  BankFileTotals({required this.requests, required this.totalPaise});

  @JsonKey(name: r'requests', required: true, includeIfNull: false)
  final int requests;

  @JsonKey(name: r'totalPaise', required: true, includeIfNull: false)
  final int totalPaise;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BankFileTotals &&
          other.requests == requests &&
          other.totalPaise == totalPaise;

  @override
  int get hashCode => requests.hashCode + totalPaise.hashCode;

  factory BankFileTotals.fromJson(Map<String, dynamic> json) =>
      _$BankFileTotalsFromJson(json);

  Map<String, dynamic> toJson() => _$BankFileTotalsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
