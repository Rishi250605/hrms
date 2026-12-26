import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrms_app/app/l10n/app_localizations.dart';
import 'package:hrms_app/features/auth/domain/current_user.dart';
import 'package:hrms_app/features/employees/presentation/employee_profile_screen.dart';

import '../../support/fakes.dart';

void main() {
  Future<Fakes> open(WidgetTester tester, CurrentUser user, {bool onFile = false}) async {
    final fakes = Fakes(user: user);
    if (onFile) fakes.employees.bank['e1'] = (account: '123456789012', ifsc: 'SBIN0001234');
    tester.view.physicalSize = const Size(420, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: fakes.overrides,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: EmployeeProfileScreen(employeeId: 'e1'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return fakes;
  }

  for (final (name, user) in [('HR', hrUser), ('the director', directorUser)]) {
    testWidgets('$name replaces the account number and IFSC', (tester) async {
      final fakes = await open(tester, user, onFile: true);
      expect(fakes.employees.bankReads, 0, reason: 'reads are audited: only on demand');
      await tester.tap(find.byKey(const Key('profile.editBank')));
      await tester.pumpAndSettle();
      expect(find.textContaining('XXXXXXXX9012'), findsOneWidget);
      expect(find.text('SBIN0001234'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('bank.account')), '998877665544');
      await tester.enterText(find.byKey(const Key('bank.ifsc')), 'ioba0004321');
      await tester.tap(find.byKey(const Key('bank.save')));
      await tester.pumpAndSettle();
      expect(fakes.employees.bank['e1'], (account: '998877665544', ifsc: 'IOBA0004321'));
      expect(find.byKey(const Key('bank.account')), findsNothing);
    });
  }

  testWidgets('missing details can be added; invalid values are not sent', (tester) async {
    final fakes = await open(tester, hrUser);
    expect(find.text('Not added yet'), findsOneWidget);
    await tester.tap(find.byKey(const Key('profile.editBank')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('bank.account')), '12');
    await tester.enterText(find.byKey(const Key('bank.ifsc')), 'SBIN1234');
    await tester.tap(find.byKey(const Key('bank.save')));
    await tester.pumpAndSettle();
    expect(find.text('Invalid value'), findsNWidgets(2));
    expect(fakes.employees.bank, isEmpty);

    await tester.enterText(find.byKey(const Key('bank.account')), '123456789012');
    await tester.enterText(find.byKey(const Key('bank.ifsc')), 'SBIN0001234');
    await tester.tap(find.byKey(const Key('bank.save')));
    await tester.pumpAndSettle();
    expect(find.text('Account number and IFSC added'), findsOneWidget);
  });

  testWidgets('a regional manager does not see bank details', (tester) async {
    await open(tester, rmUser);
    expect(find.byKey(const Key('employee.profile')), findsOneWidget);
    expect(find.byKey(const Key('profile.editBank')), findsNothing);
  });
}
