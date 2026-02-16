import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_banco_douro/models/transaction.dart';

void main() {
  group('Transaction Model Tests', () {
    final fixedDate = DateTime(2024, 01, 01);

    final transaction = Transaction(
      id: 't1',
      senderAccountId: '1',
      receiverAccountId: '2',
      date: fixedDate,
      amount: 50.0,
      taxes: 2.0,
    );

    test('toMap should return correct map', () {
      final map = transaction.toMap();

      expect(map, {
        'id': 't1',
        'senderAccountId': '1',
        'receiverAccountId': '2',
        'date': expect(map['date'], greaterThan(0)),
        'amount': 50.0,
        'taxes': 2.0,
      });
    });

    test('fromMap should create Transaction correctly', () {
      final map = {
        'id': 't1',
        'senderAccountId': '1',
        'receiverAccountId': '2',
        'date': transaction.date.millisecondsSinceEpoch,
        'amount': 50.0,
        'taxes': 2.0,
      };

      final result = Transaction.fromMap(map);

      expect(result, transaction);
    });

    test('toJson should return valid JSON string', () {
      final json = transaction.toJson();

      expect(json, isA<String>());
      expect(json.contains('t1'), true);
    });

    test('fromJson should create Transaction correctly', () {
      final json = transaction.toJson();
      final result = Transaction.fromJson(json);

      expect(result, transaction);
    });

    test('copyWith should override only provided fields', () {
      final copy = transaction.copyWith(
        amount: 100.0,
      );

      expect(copy.id, transaction.id);
      expect(copy.amount, 100.0);
      expect(copy.taxes, transaction.taxes);
    });

    test('equality operator should work', () {
      final transaction2 = Transaction(
        id: 't1',
        senderAccountId: '1',
        receiverAccountId: '2',
        date: DateTime(2024, 01, 01),
        amount: 50.0,
        taxes: 2.0,
      );

      expect(transaction == transaction2, true);
    });

    test('hashCode should be equal for equal objects', () {
      final transaction2 = Transaction(
        id: 't1',
        senderAccountId: '1',
        receiverAccountId: '2',
        date: DateTime(2024, 01, 01),
        amount: 50.0,
        taxes: 2.0,
      );

      expect(transaction.hashCode, transaction2.hashCode);
    });
  });
}
