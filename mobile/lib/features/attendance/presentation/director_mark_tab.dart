import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hrms_api/hrms_api.dart';
import 'package:uuid/uuid.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/format.dart';
import '../../../core/labels.dart';
import '../../../core/session.dart';
import '../../../core/widgets/async_view.dart';
import '../../../core/widgets/depot_selector.dart';
import '../../../core/widgets/status_chip.dart';
import '../../home/presentation/providers/dashboard_provider.dart';
import '../data/attendance_repository.dart';
import 'attendance_screen.dart';
import 'team_tab.dart' show kMarkable;

enum _Filter { all, notMarked, staff, managers }

/// Director: fill in attendance anyone missed (drivers / loadmen an RM did not mark, or managers who did not
/// self-mark), for any past date. Online only; marks are final and replace what is there (except leave days).
class DirectorMarkTab extends ConsumerStatefulWidget {
  const DirectorMarkTab({super.key});

  @override
  ConsumerState<DirectorMarkTab> createState() => _DirectorMarkTabState();
}

class _DirectorMarkTabState extends ConsumerState<DirectorMarkTab> {
  static const _uuid = Uuid();
  final Map<String, AttendanceStatus> _edits = {};
  final _search = TextEditingController();
  _Filter _filter = _Filter.notMarked;
  String? _key;
  bool _saving = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _submit(String date, List<TeamAttendanceRow> rows) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      final result = await ref.read(attendanceRepositoryProvider).directorBulk([
        for (final r in rows) BulkMark(clientMutationId: _uuid.v4(), employeeId: r.employee.id, date: date, status: _edits[r.employee.id]!),
      ]);
      if (!mounted) return;
      setState(_edits.clear);
      ref.invalidate(directorAttendanceProvider(date));
      ref.invalidate(dashboardProvider);
      final rejected = result.results.where((r) => r.outcome == BulkResultItemOutcomeEnum.REJECTED).toList();
      showMessage(
        context,
        rejected.isEmpty ? l10n.attendanceSaved(result.applied + result.duplicates) : l10n.directorMarksPartly(result.applied, rejected.length, rejected.first.error?.message ?? ''),
        error: rejected.isNotEmpty,
      );
    } catch (e) {
      if (mounted) showFailure(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final date = ref.watch(directorAttendanceDateProvider);
    final bu = ref.watch(selectedBusinessUnitProvider);
    final key = '$bu|$date';
    if (_key != key) {
      _key = key;
      _edits.clear();
    }
    final day = ref.watch(directorAttendanceProvider(date));
    final now = DateTime.now();

    return Column(
      children: [
        DateStepper(
          date: parseIsoDate(date),
          label: formatDate(date),
          firstDate: DateTime(now.year - 1, now.month, now.day),
          lastDate: now,
          onChanged: (d) => ref.read(directorAttendanceDateProvider.notifier).set(isoDate(d)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
          child: TextField(
            key: const Key('directorMark.search'),
            controller: _search,
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l10n.searchNameOrCode, isDense: true),
            onChanged: (_) => setState(() {}),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              for (final f in _Filter.values)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    key: Key('directorMark.filter.${f.name}'),
                    label: Text(switch (f) {
                      _Filter.all => l10n.filterAll,
                      _Filter.notMarked => l10n.notMarked,
                      _Filter.staff => l10n.filterDriversLoadmen,
                      _Filter.managers => l10n.filterManagers,
                    }),
                    selected: _filter == f,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: AsyncView(
            value: day,
            onRetry: () => ref.invalidate(directorAttendanceProvider(date)),
            data: (d) {
              bool fromLeave(TeamAttendanceRow r) => r.mark?.source_ == AttendanceSource.SYSTEM && r.leave != null;
              AttendanceStatus? current(TeamAttendanceRow r) => _edits[r.employee.id] ?? r.mark?.status;
              final q = _search.text.trim().toLowerCase();
              final rows = d.rows.where((r) {
                if (q.isNotEmpty && !r.employee.fullName.toLowerCase().contains(q) && !r.employee.empCode.toLowerCase().contains(q)) return false;
                return switch (_filter) {
                  _Filter.all => true,
                  _Filter.notMarked => r.mark == null || _edits.containsKey(r.employee.id),
                  _Filter.staff => r.employee.role == null,
                  _Filter.managers => r.employee.role != null,
                };
              }).toList();
              final toSubmit = d.rows.where((r) => _edits.containsKey(r.employee.id) && _edits[r.employee.id] != r.mark?.status).toList();

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
                    child: Row(
                      children: [
                        Expanded(child: Text(l10n.teamAttendanceSummary(d.summary.marked, d.summary.employees))),
                        TextButton.icon(
                          key: const Key('directorMark.allPresent'),
                          onPressed: () => setState(() {
                            for (final r in rows) {
                              if (r.mark == null && !_edits.containsKey(r.employee.id)) _edits[r.employee.id] = r.suggestedStatus;
                            }
                          }),
                          icon: const Icon(Icons.done_all),
                          label: Text(l10n.allPresent),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () => ref.refreshFuture(directorAttendanceProvider(date).future),
                      child: rows.isEmpty
                          ? ListView(children: [EmptyState(icon: Icons.groups_outlined, message: l10n.directorNobodyToMark)])
                          : ListView.separated(
                              key: const Key('directorMark.list'),
                              padding: const EdgeInsets.only(bottom: 96),
                              itemCount: rows.length,
                              separatorBuilder: (_, _) => const Divider(height: 1),
                              itemBuilder: (context, i) {
                                final r = rows[i];
                                final value = current(r);
                                final kind = r.employee.role != null ? l10n.apiRole(r.employee.role!) : l10n.category(r.employee.category);
                                return Padding(
                                  key: Key('dm.${r.employee.id}'),
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(r.employee.fullName, style: Theme.of(context).textTheme.titleSmall),
                                                Text(
                                                  [r.employee.empCode, kind, if (r.depot != null) r.depot!.name].join(' · '),
                                                  style: Theme.of(context).textTheme.bodySmall,
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (r.mark == null)
                                            StatusChip(label: l10n.notMarked, tone: Tone.warn)
                                          else if (r.mark!.approvalState == ApprovalState.PENDING_APPROVAL)
                                            StatusChip(label: l10n.approvalState(r.mark!.approvalState), tone: Tone.info),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      if (fromLeave(r))
                                        Text('${l10n.attendanceStatus(r.mark!.status)} · ${l10n.directorLeaveDay}', style: Theme.of(context).textTheme.bodySmall)
                                      else
                                        Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          children: [
                                            for (final s in kMarkable)
                                              ChoiceChip(
                                                key: Key('dm.${r.employee.id}.${s.value}'),
                                                visualDensity: VisualDensity.compact,
                                                label: Text(l10n.attendanceShort(s)),
                                                tooltip: l10n.attendanceStatus(s),
                                                selected: value == s,
                                                onSelected: (_) => setState(() => _edits[r.employee.id] = s),
                                              ),
                                          ],
                                        ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: FilledButton.icon(
                        key: const Key('directorMark.submit'),
                        onPressed: toSubmit.isEmpty || _saving ? null : () => _submit(date, toSubmit),
                        icon: _saving
                            ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.save_outlined),
                        label: Text(l10n.submitMarks(toSubmit.length)),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
