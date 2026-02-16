import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/ui/widgets/hearder_account.dart';
import 'package:flutter_banco_douro/models/account.dart';

void main() {
  testWidgets('should show account name and balance', (tester) async {
    final account = Account(
      id: '1',
      name: 'Rodrigo',
      lastName: 'HB',
      balance: 200,
      accountType: 'premium',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: HearderAccount(account: account),
      ),
    );

    expect(find.text('Rodrigo HB'), findsOneWidget);
    expect(find.text('200'), findsOneWidget);
  });
}
