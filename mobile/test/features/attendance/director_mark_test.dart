import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrms_api/hrms_api.dart';
import 'package:hrms_app/core/format.dart';

import '../../support/fakes.dart';

void main() {
  testWidgets('director marks yesterday\'s missed attendance: all present, 2P and 1.5P, submit', (tester) async {
    final fakes = Fakes(
      user: directorUser,
      teamDay: emptyTeamDay(rows: [teamRowJson('e1', 'Ramesh Pawar'), teamRowJson('e2', 'Raju Gaikwad', category: 'LOADMAN')]),
    );
    await pumpApp(tester, fakes);
    await tester.tap(find.text('Attendance').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('attendance.tab.directorMark')));
    await tester.pumpAndSettle();

    expect(find.text('Ramesh Pawar'), findsOneWidget);
    await tester.tap(find.byKey(const Key('directorMark.allPresent')));
    await tester.pump();
    expect(find.text('1.5P'), findsNWidgets(2));
    await tester.tap(find.byKey(const Key('dm.e1.DOUBLE_SHIFT')));
    await tester.tap(find.byKey(const Key('dm.e2.ONE_AND_HALF_SHIFT')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('directorMark.submit')));
    await tester.pumpAndSettle();

    final sent = fakes.attendance.directorSent.single;
    expect({for (final m in sent) m.employeeId: m.status}, {'e1': AttendanceStatus.DOUBLE_SHIFT, 'e2': AttendanceStatus.ONE_AND_HALF_SHIFT});
    expect(sent.first.date, addDaysIso(todayIso(), -1));
  });
}
