// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allowance_bank_report_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(allowanceBankReport)
final allowanceBankReportProvider = AllowanceBankReportFamily._();

final class AllowanceBankReportProvider
    extends
        $FunctionalProvider<
          AsyncValue<AllowanceBankReport>,
          AllowanceBankReport,
          FutureOr<AllowanceBankReport>
        >
    with
        $FutureModifier<AllowanceBankReport>,
        $FutureProvider<AllowanceBankReport> {
  AllowanceBankReportProvider._({
    required AllowanceBankReportFamily super.from,
    required BankReportFilter super.argument,
  }) : super(
         retry: null,
         name: r'allowanceBankReportProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$allowanceBankReportHash();

  @override
  String toString() {
    return r'allowanceBankReportProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AllowanceBankReport> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AllowanceBankReport> create(Ref ref) {
    final argument = this.argument as BankReportFilter;
    return allowanceBankReport(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AllowanceBankReportProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$allowanceBankReportHash() =>
    r'bc939bb493209269f982ca13875a7830131df93c';

final class AllowanceBankReportFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<AllowanceBankReport>,
          BankReportFilter
        > {
  AllowanceBankReportFamily._()
    : super(
        retry: null,
        name: r'allowanceBankReportProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AllowanceBankReportProvider call(BankReportFilter filter) =>
      AllowanceBankReportProvider._(argument: filter, from: this);

  @override
  String toString() => r'allowanceBankReportProvider';
}
