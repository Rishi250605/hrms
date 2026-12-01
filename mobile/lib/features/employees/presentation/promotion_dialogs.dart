import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hrms_api/hrms_api.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/format.dart';
import '../../../core/labels.dart';
import '../../../core/errors/api_failure.dart';
import '../../../core/errors/failure_message.dart';
import '../../../core/widgets/date_field.dart';
import '../../users/presentation/user_form_screen.dart' show reportsToRole;
import '../data/employees_repository.dart';

/// Role a person must report to: drivers / loadmen (no login role) → RM, otherwise one role up.
Role? managerRoleFor(Role? role) => role == null ? Role.REGIONAL_MANAGER : reportsToRole(role);

/// Director / HR: change a login's role with its new reporting line (POST /employees/{id}/promotion).
/// Returns the body to send, or null when cancelled.
class PromotionDialog extends ConsumerStatefulWidget {
  const PromotionDialog({super.key, required this.employee});

  final EmployeeDetail employee;

  @override
  ConsumerState<PromotionDialog> createState() => _PromotionDialogState();
}

class _PromotionDialogState extends ConsumerState<PromotionDialog> {
  final _form = GlobalKey<FormState>();
  late Role _role = _choices.first;
  String? _bossId;
  String _from = todayIso();
  final _designation = TextEditingController();
  final _reason = TextEditingController();
  bool _designationEdited = false;

  List<Role> get _choices => [Role.REGIONAL_MANAGER, Role.OPERATIONAL_MANAGER, Role.HR].where((r) => r != widget.employee.role).toList()
    // Promotion first: the role one step above the current one.
    ..sort((a, b) => (a == reportsToRole(widget.employee.role!) ? 0 : 1).compareTo(b == reportsToRole(widget.employee.role!) ? 0 : 1));

  String? get _bu => widget.employee.businessUnit?.id ?? (widget.employee.businessUnits.isEmpty ? null : widget.employee.businessUnits.first.id);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_designationEdited) _designation.text = AppLocalizations.of(context).apiRole(_role);
  }

  @override
  void dispose() {
    _designation.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bossRole = reportsToRole(_role)!;
    final bu = _bu;
    return AlertDialog(
      title: Text(l10n.promoteTitle),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('${widget.employee.fullName} · ${l10n.apiRole(widget.employee.role!)}', style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 12),
              DropdownButtonFormField<Role>(
                key: const Key('promote.role'),
                isExpanded: true,
                initialValue: _role,
                decoration: InputDecoration(labelText: l10n.newRole),
                items: [for (final r in _choices) DropdownMenuItem(value: r, child: Text(l10n.apiRole(r)))],
                onChanged: (r) => setState(() {
                  _role = r ?? _role;
                  _bossId = null;
                  if (!_designationEdited) _designation.text = l10n.apiRole(_role);
                }),
              ),
              const SizedBox(height: 12),
              if (bu == null)
                Text(l10n.noManagersOfRole)
              else
                _ManagerDropdown(
                  key: ValueKey(('boss', bossRole)),
                  fieldKey: const Key('promote.boss'),
                  role: bossRole,
                  businessUnitId: bu,
                  excludeEmployeeId: widget.employee.id,
                  label: '${l10n.newReportingManager} (${l10n.apiRole(bossRole)})',
                  value: _bossId,
                  onChanged: (v) => setState(() => _bossId = v),
                ),
              const SizedBox(height: 12),
              DateField(label: l10n.effectiveFrom, value: _from, onChanged: (v) => setState(() => _from = v)),
              const SizedBox(height: 12),
              TextFormField(
                controller: _designation,
                decoration: InputDecoration(labelText: l10n.designation),
                onChanged: (_) => _designationEdited = true,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const Key('promote.reason'),
                controller: _reason,
                decoration: InputDecoration(labelText: l10n.reason),
                validator: (v) => (v ?? '').trim().length < 2 ? l10n.required : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
        TextButton(
          key: const Key('promote.save'),
          onPressed: () {
            if (!_form.currentState!.validate() || _bossId == null) return;
            final designation = _designation.text.trim();
            Navigator.pop(
              context,
              PromotionBody(
                role: PromotionBodyRoleEnum.values.firstWhere((v) => v.value == _role.value),
                reportingToEmployeeId: _bossId!,
                effectiveFrom: _from,
                designation: designation.length < 2 ? null : designation,
                reason: _reason.text.trim(),
              ),
            );
          },
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

/// After a role change: move the people who reported to the promoted person to a new manager
/// (one pick per required role), each as an effective-dated job change.
class ReassignReportsDialog extends ConsumerStatefulWidget {
  const ReassignReportsDialog({super.key, required this.employee, required this.reports, required this.effectiveFrom});

  final EmployeeDetail employee;
  final List<PersonRef> reports;
  final String effectiveFrom;

  @override
  ConsumerState<ReassignReportsDialog> createState() => _ReassignReportsDialogState();
}

class _ReassignReportsDialogState extends ConsumerState<ReassignReportsDialog> {
  final Map<Role, String?> _picked = {};
  bool _saving = false;

  Map<Role, List<PersonRef>> get _groups {
    final groups = <Role, List<PersonRef>>{};
    for (final p in widget.reports) {
      final role = managerRoleFor(p.role);
      if (role != null) groups.putIfAbsent(role, () => []).add(p);
    }
    return groups;
  }

  Future<void> _move() async {
    final l10n = AppLocalizations.of(context);
    final repo = ref.read(employeesRepositoryProvider);
    setState(() => _saving = true);
    var moved = 0;
    var failed = 0;
    for (final entry in _groups.entries) {
      final bossId = _picked[entry.key];
      if (bossId == null) {
        failed += entry.value.length;
        continue;
      }
      for (final p in entry.value) {
        try {
          await repo.changeJob(
            p.employeeId,
            JobChangeBody(effectiveFrom: widget.effectiveFrom, reportingToEmployeeId: bossId, reason: l10n.reassignReason),
          );
          moved++;
        } catch (_) {
          failed++;
        }
      }
    }
    if (mounted) Navigator.pop(context, failed == 0 ? l10n.reassignAllDone : l10n.reassignDone(moved, failed));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bu = widget.employee.businessUnit?.id ?? (widget.employee.businessUnits.isEmpty ? null : widget.employee.businessUnits.first.id);
    final groups = _groups;
    return AlertDialog(
      title: Text(l10n.reassignTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.reassignIntro(widget.reports.length, widget.employee.fullName)),
            for (final entry in groups.entries) ...[
              const SizedBox(height: 12),
              if (bu != null)
                _ManagerDropdown(
                  key: ValueKey(('reassignGroup', entry.key)),
                  fieldKey: Key('reassign.${entry.key.value}'),
                  role: entry.key,
                  businessUnitId: bu,
                  excludeEmployeeId: widget.employee.id,
                  label: l10n.reassignNewManager(l10n.apiRole(entry.key), entry.value.map((p) => p.name).join(', ')),
                  value: _picked[entry.key],
                  onChanged: (v) => setState(() => _picked[entry.key] = v),
                ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _saving ? null : () => Navigator.pop(context), child: Text(l10n.reassignLater)),
        TextButton(
          key: const Key('reassign.move'),
          onPressed: _saving || groups.keys.any((r) => _picked[r] == null) ? null : _move,
          child: _saving ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l10n.reassignMove),
        ),
      ],
    );
  }
}

/// Active logins of [role] in a business unit, as a dropdown of employee ids.
class _ManagerDropdown extends ConsumerStatefulWidget {
  const _ManagerDropdown({
    super.key,
    required this.fieldKey,
    required this.role,
    required this.businessUnitId,
    required this.excludeEmployeeId,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final Key fieldKey;
  final Role role;
  final String businessUnitId;
  final String excludeEmployeeId;
  final String label;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  ConsumerState<_ManagerDropdown> createState() => _ManagerDropdownState();
}

class _ManagerDropdownState extends ConsumerState<_ManagerDropdown> {
  late final Future<List<UserItem>> _managers = ref.read(employeesRepositoryProvider).managersOf(widget.role, widget.businessUnitId);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FutureBuilder<List<UserItem>>(
      future: _managers,
      builder: (context, snap) {
        if (snap.hasError) return Text(failureMessage(context, ApiFailure.fromObject(snap.error!)));
        if (!snap.hasData) return const LinearProgressIndicator();
        final items = snap.data!.where((u) => u.isActive && u.employeeId != widget.excludeEmployeeId).toList();
        if (items.isEmpty) return Text(l10n.noManagersOfRole);
        return DropdownButtonFormField<String>(
          key: widget.fieldKey,
          isExpanded: true,
          initialValue: widget.value,
          decoration: InputDecoration(labelText: widget.label),
          items: [for (final u in items) DropdownMenuItem(value: u.employeeId, child: Text('${u.name} (${u.empCode})'))],
          onChanged: widget.onChanged,
          validator: (v) => v == null ? l10n.required : null,
        );
      },
    );
  }
}
