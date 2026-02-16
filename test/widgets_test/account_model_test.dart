import 'package:flutter_banco_douro/ui/widgets/add_account_modal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mockito/mockito.dart';
import '../services_test/mocks.mocks.dart';

void main() {
  late MockAccountServices service;

  setUp(() {
    service = MockAccountServices();
  });

  testWidgets('should call addAccount when button pressed', (tester) async {
    when(service.addAccount(any)).thenAnswer((_) async {});

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AddAccountModal(accountServices: service),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField).at(0), 'Rodrigo');
    await tester.enterText(find.byType(TextField).at(1), 'HB');
    await tester.enterText(find.byType(TextField).at(2), '100');

    await tester.tap(find.text('Salvar'));
    await tester.pump();

    verify(service.addAccount(any)).called(1);
  });
}
