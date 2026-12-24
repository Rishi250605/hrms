//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum BankDetailIssue {
  @JsonValue(r'MISSING_ACCOUNT')
  MISSING_ACCOUNT(r'MISSING_ACCOUNT'),
  @JsonValue(r'INVALID_ACCOUNT')
  INVALID_ACCOUNT(r'INVALID_ACCOUNT'),
  @JsonValue(r'MISSING_IFSC')
  MISSING_IFSC(r'MISSING_IFSC'),
  @JsonValue(r'INVALID_IFSC')
  INVALID_IFSC(r'INVALID_IFSC');

  const BankDetailIssue(this.value);

  final String value;

  @override
  String toString() => value;
}
