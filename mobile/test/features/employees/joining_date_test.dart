import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrms_api/hrms_api.dart';
import 'package:hrms_app/app/l10n/app_localizations.dart';
import 'package:hrms_app/features/employees/presentation/employee_edit_screen.dart';

import '../../support/fakes.dart';

void main() {
  Future<Fakes> open(WidgetTester tester, {required bool director}) async {
    final fakes = Fakes(user: director ? directorUser : hrUser);
    final detail = EmployeeDetail.fromJson({...employeeDetailJson('e1', 'Ramesh Pawar'), 'joiningDate': '2025-03-10'});
    tester.view.physicalSize = const Size(420, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: fakes.overrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: EmployeeEditScreen(employee: detail, canSetPan: true, isDirector: director),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return fakes;
  }

  testWidgets('the director changes the joining date; only that field is sent', (tester) async {
    final fakes = await open(tester, director: true);
    await tester.enterText(find.byKey(const Key('editEmployee.empCode')), 'NLS001');
    await tester.enterText(find.byKey(const Key('editEmployee.phone')), '9876543210');
    await tester.tap(find.byKey(const Key('editEmployee.joiningDate')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('15'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('editEmployee.save')));
    await tester.pumpAndSettle();
    expect(fakes.employees.updates.values.single.joiningDate, '2025-03-15');
    expect(fakes.employees.updates.values.single.fullName, isNull);
  });

  testWidgets('HR does not get the joining date field', (tester) async {
    await open(tester, director: false);
    expect(find.byKey(const Key('editEmployee.joiningDate')), findsNothing);
  });
}
