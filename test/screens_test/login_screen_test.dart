import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:flutter_banco_douro/ui/login_screen.dart';

void main() {
  testWidgets('LoginScreen should render fields and button', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginScreen(),
      ),
    );

    expect(find.byType(TextField), findsNWidgets(2)); // user + password
    expect(find.text('Entrar'), findsOneWidget);
  });
}
