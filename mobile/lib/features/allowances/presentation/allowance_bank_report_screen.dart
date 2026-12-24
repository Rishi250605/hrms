import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hrms_api/hrms_api.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/format.dart';
import '../../../core/labels.dart';
import '../../../core/session.dart';
import '../../../core/widgets/async_view.dart';
import '../../../core/widgets/bu_switcher.dart';
import '../../../core/widgets/date_field.dart';
import '../data/allowances_repository.dart';
import 'providers/allowances_providers.dart';

part 'allowance_bank_report_screen.g.dart';

@riverpod
Future<AllowanceBankReport> allowanceBankReport(Ref ref, BankReportFilter filter) => ref.watch(allowancesRepositoryProvider).bankReport(filter);

/// HR / director: Excel payment files of approved allowances, split by the beneficiary's IFSC into
/// APW (IOB accounts) and APO (other banks). People with incomplete bank details are listed and left out.
class AllowanceBankReportScreen extends ConsumerStatefulWidget {
  const AllowanceBankReportScreen({super.key});

  @override
  ConsumerState<AllowanceBankReportScreen> createState() => _AllowanceBankReportScreenState();
}

class _AllowanceBankReportScreenState extends ConsumerState<AllowanceBankReportScreen> {
  late String _from = '${todayIso().substring(0, 7)}-01';
  String _to = todayIso();
  String? _typeId;
  String? _exporting;

  Future<void> _export(BankReportFilter f, String format) async {
    setState(() => _exporting = format);
    try {
      final file = await ref.read(allowancesRepositoryProvider).exportBankReport(f, format);
      await launchUrl(Uri.parse(file.url), mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) showFailure(context, e);
    } finally {
      if (mounted) setState(() => _exporting = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final filter = BankReportFilter(from: _from, to: _to, businessUnitId: ref.watch(selectedBusinessUnitProvider), allowanceTypeId: _typeId);
    final report = ref.watch(allowanceBankReportProvider(filter));
    final types = (ref.watch(allowanceTypesProvider).value ?? const <AllowanceTypeItem>[]).where((t) => t.isActive);

    String issue(BankDetailIssue i) => switch (i) {
      BankDetailIssue.MISSING_ACCOUNT => l10n.bankMissingAccount,
      BankDetailIssue.INVALID_ACCOUNT => l10n.bankInvalidAccount,
      BankDetailIssue.MISSING_IFSC => l10n.bankMissingIfsc,
      BankDetailIssue.INVALID_IFSC => l10n.bankInvalidIfsc,
    };

    Widget file(String format, String title, BankFileTotals t) => Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(l10n.bankFileTotals(t.requests, formatRupees(t.totalPaise)), key: Key('bankReport.$format.totals')),
            const SizedBox(height: 12),
            FilledButton.icon(
              key: Key('bankReport.$format.download'),
              onPressed: t.requests == 0 || _exporting != null ? null : () => _export(filter, format),
              icon: _exporting == format ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.download),
              label: Text(l10n.bankDownload(format)),
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.allowanceReport), actions: const [BusinessUnitSwitcher()]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: DateField(
                  key: const Key('bankReport.from'),
                  label: l10n.fromDate,
                  value: _from,
                  onChanged: (v) => setState(() {
                    _from = v;
                    if (_to.compareTo(v) < 0) _to = v;
                  }),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DateField(
                  key: const Key('bankReport.to'),
                  label: l10n.toDate,
                  value: _to,
                  firstDate: parseIsoDate(_from),
                  onChanged: (v) => setState(() => _to = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String?>(
            key: const Key('bankReport.type'),
            isExpanded: true,
            initialValue: _typeId,
            decoration: InputDecoration(labelText: l10n.allowanceType),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.filterAll)),
              for (final t in types) DropdownMenuItem(value: t.id, child: Text(t.name)),
            ],
            onChanged: (v) => setState(() => _typeId = v),
          ),
          const SizedBox(height: 8),
          Text(l10n.bankReportHelp, style: theme.textTheme.bodySmall),
          const SizedBox(height: 12),
          AsyncView(
            value: report,
            onRetry: () => ref.invalidate(allowanceBankReportProvider(filter)),
            data: (r) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (r.warnings.isNotEmpty)
                  Card(
                    key: const Key('bankReport.warnings'),
                    color: theme.colorScheme.errorContainer,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                          child: Text(l10n.bankWarningsTitle(r.warnings.length), style: theme.textTheme.titleSmall),
                        ),
                        for (final w in r.warnings)
                          ListTile(
                            dense: true,
                            leading: Icon(Icons.warning_amber, color: theme.colorScheme.error),
                            title: Text('${w.name} (${w.empCode})'),
                            subtitle: Text(w.issues.map(issue).join(', ')),
                            trailing: Text(formatRupees(w.totalPaise)),
                          ),
                      ],
                    ),
                  ),
                file('APW', l10n.bankApwTitle, r.apw),
                file('APO', l10n.bankApoTitle, r.apo),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
