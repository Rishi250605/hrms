import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  testWidgets('home wishes me on my birthday and lists today\'s celebrations of my team', (tester) async {
    final fakes = Fakes(user: rmUser);
    fakes.dashboard.celebrationsJson = {
      'date': '2026-12-16',
      'mine': [
        {'kind': 'BIRTHDAY', 'years': null},
      ],
      'people': [
        {
          'employee': {'id': 'emp-d1', 'empCode': 'NLS010', 'fullName': 'Ravi Kumar', 'category': 'DRIVER', 'role': null},
          'businessUnit': {'id': 'bu-nls', 'code': 'NLS', 'name': 'NLS Enterprises'},
          'kind': 'WORK_ANNIVERSARY',
          'years': 5,
        },
      ],
    };
    await pumpApp(tester, fakes);

    expect(find.byKey(const Key('home.wish.BIRTHDAY')), findsOneWidget);
    expect(find.textContaining('Happy birthday'), findsOneWidget);
    expect(find.byKey(const Key('home.celebrations')), findsOneWidget);
    expect(find.text('Ravi Kumar'), findsOneWidget);
    expect(find.textContaining('5-year work anniversary'), findsOneWidget);
  });

  testWidgets('no celebration widgets on an ordinary day', (tester) async {
    await pumpApp(tester, Fakes(user: hrUser));
    expect(find.byKey(const Key('home.celebrations')), findsNothing);
    expect(find.byKey(const Key('home.wish.BIRTHDAY')), findsNothing);
  });
}
