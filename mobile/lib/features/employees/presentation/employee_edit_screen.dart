import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hrms_api/hrms_api.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/format.dart';
import '../../../core/labels.dart';
import '../../../core/widgets/async_view.dart';
import '../../../core/widgets/date_field.dart';
import '../../auth/domain/phone.dart';
import '../data/employees_repository.dart';

/// Edits an employee's personal and statutory details (PATCH /employees/{id}); only changed fields are sent.
/// Regional managers edit their own drivers / loadmen (no PAN); a rejected record is resubmitted to HR on save.
/// The director may also change the Employee ID and the joining date.
/// Job changes (division, designation, reporting line) stay an effective-dated HR action on the profile.
class EmployeeEditScreen extends ConsumerStatefulWidget {
  const EmployeeEditScreen({super.key, required this.employee, required this.canSetPan, this.isDirector = false});

  final EmployeeDetail employee;
  final bool canSetPan;

  /// Only the director may change an Employee ID or a joining date (the API enforces it).
  final bool isDirector;

  @override
  ConsumerState<EmployeeEditScreen> createState() => _EmployeeEditScreenState();
}

class _EmployeeEditScreenState extends ConsumerState<EmployeeEditScreen> {
  final _form = GlobalKey<FormState>();
  bool _saving = false;

  EmployeeDetail get e => widget.employee;

  late final _empCode = TextEditingController(text: e.empCode);
  late final _name = TextEditingController(text: e.fullName);
  late final _phone = TextEditingController(text: _local(e.phone));
  late final _altPhone = TextEditingController(text: e.altPhone == null ? '' : _local(e.altPhone!));
  late String _joiningDate = e.joiningDate;
  late String? _dob = e.dob;
  late Gender? _gender = e.gender;
  late EmployeeCategory _category = e.category;
  late EmploymentType _employmentType = e.employmentType;
  late final _contractor = TextEditingController(text: e.contractorName ?? '');
  late PreferredChannel _channel = e.preferredChannel;
  late final _uan = TextEditingController(text: e.uan ?? '');
  late final _esic = TextEditingController(text: e.esicNo ?? '');
  late final _aadhaar = TextEditingController(text: e.aadhaarLast4 ?? '');
  final _pan = TextEditingController();

  static String _local(String e164) => e164.startsWith('+91') ? e164.substring(3) : e164;

  @override
  void dispose() {
    for (final c in [_empCode, _name, _phone, _altPhone, _contractor, _uan, _esic, _aadhaar, _pan]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _opt(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  EmployeeUpdateBody _body() {
    final phone = normalizeIndianMobile(_phone.text);
    final alt = _opt(_altPhone) == null ? null : normalizeIndianMobile(_altPhone.text);
    final contractor = _employmentType == EmploymentType.CONTRACT ? _opt(_contractor) : null;
    final pan = _opt(_pan)?.toUpperCase();
    final empCode = _empCode.text.trim().toUpperCase();
    return EmployeeUpdateBody(
      empCode: widget.isDirector && empCode != e.empCode.toUpperCase() ? empCode : null,
      joiningDate: widget.isDirector && _joiningDate != e.joiningDate ? _joiningDate : null,
      fullName: _name.text.trim() == e.fullName ? null : _name.text.trim(),
      phone: phone == e.phone ? null : phone,
      altPhone: alt == e.altPhone ? null : alt,
      dob: _dob == e.dob ? null : _dob,
      gender: _gender == e.gender ? null : _gender,
      category: _category == e.category ? null : _category,
      employmentType: _employmentType == e.employmentType ? null : _employmentType,
      contractorName: contractor == e.contractorName ? null : contractor,
      preferredChannel: _channel == e.preferredChannel ? null : _channel,
      uan: _opt(_uan) == e.uan ? null : _opt(_uan),
      esicNo: _opt(_esic) == e.esicNo ? null : _opt(_esic),
      aadhaarLast4: _opt(_aadhaar) == e.aadhaarLast4 ? null : _opt(_aadhaar),
      pan: widget.canSetPan ? pan : null,
    );
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref.read(employeesRepositoryProvider).update(e.id, _body());
      if (mounted) Navigator.pop(context, true);
    } catch (err) {
      if (mounted) {
        setState(() => _saving = false);
        showFailure(context, err);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String? required(String? v) => (v ?? '').trim().isEmpty ? l10n.required : null;
    String? pattern(String? v, RegExp re) => (v ?? '').trim().isEmpty || re.hasMatch(v!.trim().toUpperCase()) ? null : l10n.invalidValue;
    const gap = SizedBox(height: 12);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.editEmployeeTitle),
        actions: [
          TextButton(
            key: const Key('editEmployee.save'),
            onPressed: _saving ? null : _save,
            child: _saving ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l10n.save),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (widget.isDirector) ...[
              Text(l10n.employeeStatus(e.status), style: Theme.of(context).textTheme.bodySmall),
              gap,
              TextFormField(
                key: const Key('editEmployee.empCode'),
                controller: _empCode,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(labelText: l10n.empCode, helperText: l10n.empCodeEditHelper, helperMaxLines: 2),
                validator: (v) => RegExp(r'^[A-Z]{2,8}\d{3,}$').hasMatch((v ?? '').trim().toUpperCase()) ? null : l10n.invalidValue,
              ),
            ] else
              Text('${e.empCode} · ${l10n.employeeStatus(e.status)}', style: Theme.of(context).textTheme.bodySmall),
            gap,
            TextFormField(
              key: const Key('editEmployee.name'),
              controller: _name,
              decoration: InputDecoration(labelText: l10n.fullName),
              validator: (v) => (v ?? '').trim().length < 2 ? l10n.required : null,
            ),
            gap,
            TextFormField(
              key: const Key('editEmployee.phone'),
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l10n.phoneLabel, prefixText: '+91 '),
              validator: (v) => normalizeIndianMobile(v ?? '') == null ? l10n.phoneInvalid : null,
            ),
            gap,
            TextFormField(
              controller: _altPhone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l10n.altPhoneLabel, prefixText: '+91 '),
              validator: (v) => (v ?? '').trim().isEmpty || normalizeIndianMobile(v!) != null ? null : l10n.phoneInvalid,
            ),
            gap,
            DropdownButtonFormField<EmployeeCategory>(
              isExpanded: true,
              initialValue: _category,
              decoration: InputDecoration(labelText: l10n.categoryLabel),
              items: [for (final c in EmployeeCategory.values) DropdownMenuItem(value: c, child: Text(l10n.category(c)))],
              onChanged: (c) => setState(() => _category = c ?? _category),
            ),
            gap,
            DropdownButtonFormField<EmploymentType>(
              isExpanded: true,
              initialValue: _employmentType,
              decoration: InputDecoration(labelText: l10n.employmentTypeLabel),
              items: [for (final t in EmploymentType.values) DropdownMenuItem(value: t, child: Text(l10n.employmentType(t)))],
              onChanged: (t) => setState(() => _employmentType = t ?? _employmentType),
            ),
            if (_employmentType == EmploymentType.CONTRACT) ...[
              gap,
              TextFormField(controller: _contractor, decoration: InputDecoration(labelText: l10n.contractor), validator: required),
            ],
            gap,
            if (widget.isDirector) ...[
              DateField(
                key: const Key('editEmployee.joiningDate'),
                label: l10n.joiningDate,
                value: _joiningDate,
                lastDate: e.exitDate == null ? null : parseIsoDate(e.exitDate!),
                onChanged: (v) => setState(() => _joiningDate = v),
              ),
              gap,
            ],
            DateField(label: l10n.dob, value: _dob, lastDate: DateTime.now(), onChanged: (v) => setState(() => _dob = v)),
            gap,
            DropdownButtonFormField<Gender>(
              isExpanded: true,
              initialValue: _gender,
              decoration: InputDecoration(labelText: l10n.gender),
              items: [
                DropdownMenuItem(value: Gender.MALE, child: Text(l10n.genderMale)),
                DropdownMenuItem(value: Gender.FEMALE, child: Text(l10n.genderFemale)),
                DropdownMenuItem(value: Gender.OTHER, child: Text(l10n.genderOther)),
              ],
              onChanged: (g) => setState(() => _gender = g),
            ),
            gap,
            SegmentedButton<PreferredChannel>(
              segments: [
                ButtonSegment(value: PreferredChannel.WHATSAPP, label: Text(l10n.channelWhatsapp)),
                ButtonSegment(value: PreferredChannel.SMS, label: Text(l10n.channelSms)),
              ],
              selected: {_channel},
              onSelectionChanged: (s) => setState(() => _channel = s.first),
            ),
            gap,
            TextFormField(
              controller: _uan,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'UAN'),
              validator: (v) => pattern(v, RegExp(r'^\d{12}$')),
            ),
            gap,
            TextFormField(
              controller: _esic,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'ESIC'),
              validator: (v) => pattern(v, RegExp(r'^\d{10,17}$')),
            ),
            gap,
            TextFormField(
              controller: _aadhaar,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: InputDecoration(labelText: l10n.aadhaarLast4, helperText: l10n.aadhaarHelper),
              validator: (v) => pattern(v, RegExp(r'^\d{4}$')),
            ),
            if (widget.canSetPan) ...[
              gap,
              TextFormField(
                controller: _pan,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(labelText: 'PAN', helperText: e.panMasked),
                validator: (v) => pattern(v, RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$')),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
