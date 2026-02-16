import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';

import 'package:flutter_banco_douro/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Fluxo completo: login -> home -> accounts', (tester) async {
    // Inicia o app real
    app.main();
    await tester.pumpAndSettle();

    // ================= LOGIN =================
    expect(find.text('Login'), findsOneWidget);

    await tester.enterText(
        find.byKey(const Key('emailField')), 'admin@email.com');

    await tester.enterText(
        find.byKey(const Key('passwordField')), '123');

    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    // ================= HOME =================
    await tester.tap(find.byKey(const Key('accountSettingsButton')));
    await tester.pumpAndSettle();

    // ================= ACCOUNTS =================
    await tester.tap(find.text('Depositar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Transferir'));
    await tester.pumpAndSettle();

  });
}
