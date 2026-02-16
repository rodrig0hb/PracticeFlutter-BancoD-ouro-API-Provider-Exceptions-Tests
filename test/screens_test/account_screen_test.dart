import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mockito/mockito.dart';

import '../services_test/mocks.mocks.dart';
import 'package:flutter_banco_douro/ui/account_screen.dart';
import 'package:flutter_banco_douro/models/account.dart';

void main() {
  late MockAccountServices service;

  setUp(() {
    service = MockAccountServices();
  });

  testWidgets('AccountScreen should render account details', (tester) async {
    final account = Account(
      id: '1',
      name: 'Rodrigo',
      lastName: 'HB',
      balance: 200,
      accountType: 'premium',
    );

    when(service.getAll()).thenAnswer((_) async => [account]);

    await tester.pumpWidget(
      MaterialApp(
        home: AccountScreen(
          account: account,
        ),
      ),
    );

    await tester.pump();

    expect(find.text('Rodrigo HB'), findsOneWidget);
    expect(find.text('200'), findsOneWidget);
  });
}
