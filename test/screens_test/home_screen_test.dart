import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_banco_douro/ui/home_screen.dart';
import 'package:flutter_banco_douro/models/account.dart';

import '../services_test/mocks.mocks.dart';

void main() {
  late MockAccountServices service;

  setUp(() {
    service = MockAccountServices();
  });

  testWidgets('HomeScreen should show list of accounts', (tester) async {
    when(service.getAll()).thenAnswer(
      (_) async => [
        Account(
          id: '1',
          name: 'Rodrigo',
          lastName: 'HB',
          balance: 100,
          accountType: 'premium',
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(),
      ),
    );

    await tester.pump(); // resolve FutureBuilder

    expect(find.text('Rodrigo'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
  });
}
