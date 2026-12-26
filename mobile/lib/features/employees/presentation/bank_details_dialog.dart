import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hrms_api/hrms_api.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/widgets/async_view.dart';
import '../data/employees_repository.dart';

/// HR / director: replaces an employee's bank account and IFSC (PUT /employees/{id}/bank-details).
/// The stored number only comes back masked, so the full number is typed again even when just the IFSC changes.
class BankDetailsDialog extends ConsumerStatefulWidget {
  const BankDetailsDialog({super.key, required this.employee});

  final EmployeeDetail employee;

  @override
  ConsumerState<BankDetailsDialog> createState() => _BankDetailsDialogState();
}

class _BankDetailsDialogState extends ConsumerState<BankDetailsDialog> {
  final _form = GlobalKey<FormState>();
  final _account = TextEditingController();
  final _ifsc = TextEditingController();
  String? _currentMasked;
  late bool _loading = widget.employee.hasBankDetails;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    // Every read of bank details is audited, so they are fetched only when someone opens this dialog.
    if (_loading) _load();
  }

  @override
  void dispose() {
    _account.dispose();
    _ifsc.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final current = await ref.read(employeesRepositoryProvider).bankDetails(widget.employee.id);
      if (!mounted) return;
      setState(() {
        _currentMasked = current.accountMasked;
        _ifsc.text = current.ifsc ?? '';
        _loading = false;
      });
    } catch (err) {
      if (!mounted) return;
      showFailure(context, err);
      Navigator.pop(context);
    }
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(employeesRepositoryProvider)
          .setBankDetails(widget.employee.id, BankDetailsBody(bankAccount: _account.text.trim(), ifsc: _ifsc.text.trim().toUpperCase()));
      if (mounted) Navigator.pop(context, true);
    } catch (err) {
      if (!mounted) return;
      setState(() => _saving = false);
      showFailure(context, err);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String? check(String? v, RegExp re) {
      final value = (v ?? '').trim().toUpperCase();
      if (value.isEmpty) return l10n.required;
      return re.hasMatch(value) ? null : l10n.invalidValue;
    }

    return AlertDialog(
      title: Text(l10n.bankDetailsTitle),
      content: _loading
          ? const SizedBox(height: 80, child: Center(child: CircularProgressIndicator()))
          : Form(
              key: _form,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('${widget.employee.fullName} · ${widget.employee.empCode}'),
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const Key('bank.account'),
                      controller: _account,
                      keyboardType: TextInputType.number,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(
                        labelText: l10n.bankAccount,
                        helperText: _currentMasked == null ? null : l10n.bankAccountCurrent(_currentMasked!),
                        helperMaxLines: 3,
                      ),
                      validator: (v) => check(v, RegExp(r'^\d{9,18}$')),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const Key('bank.ifsc'),
                      controller: _ifsc,
                      textCapitalization: TextCapitalization.characters,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(labelText: l10n.ifscCode),
                      validator: (v) => check(v, RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$')),
                    ),
                  ],
                ),
              ),
            ),
      actions: [
        TextButton(onPressed: _saving ? null : () => Navigator.pop(context), child: Text(l10n.cancel)),
        TextButton(key: const Key('bank.save'), onPressed: _loading || _saving ? null : _save, child: Text(l10n.save)),
      ],
    );
  }
}
