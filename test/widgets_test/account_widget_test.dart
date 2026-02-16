import 'package:flutter_banco_douro/ui/widgets/account_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_banco_douro/models/account.dart';
import '../services_test/mocks.mocks.dart';

void main() {
  late MockAccountServices service;

  setUp(() {
    service = MockAccountServices();
  });

  testWidgets('should render account info', (tester) async {
  final account = Account(
    id: '1',
    name: 'Rodrigo',
    lastName: 'HB',
    balance: 100,
    accountType: 'premium',
  );

  when(service.getAll()).thenAnswer((_) async => [account]);

  await tester.pumpWidget(
    MaterialApp(
      home: AccountWidget(
        accountServices: service,
        account: account,
      ),
    ),
  );

  await tester.pump();

  expect(find.text('Rodrigo'), findsOneWidget);
  expect(find.text('100'), findsOneWidget);
});
}