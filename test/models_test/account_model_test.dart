import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_banco_douro/models/account.dart';

void main() {
  group('Account Model Tests', () {
    final account = Account(
      id: '1',
      name: 'Rodrigo',
      lastName: 'HB',
      balance: 100.0,
      accountType: 'premium',
    );

    test('toMap should return correct map', () {
      final map = account.toMap();

      expect(map, {
        'id': '1',
        'name': 'Rodrigo',
        'lastName': 'HB',
        'balance': 100.0,
        'accountType': 'premium',
      });
    });

    test('fromMap should create Account correctly', () {
      final map = {
        'id': '1',
        'name': 'Rodrigo',
        'lastName': 'HB',
        'balance': 100.0,
        'accountType': 'premium',
      };

      final result = Account.fromMap(map);

      expect(result, account);
    });

    test('toJson should return valid JSON string', () {
      final json = account.toJson();

      expect(json, isA<String>());
      expect(json.contains('Rodrigo'), true);
    });

    test('fromJson should create Account correctly', () {
      final json = account.toJson();
      final result = Account.fromJson(json);

      expect(result, account);
    });

    test('copyWith should override only provided fields', () {
      final copy = account.copyWith(
        balance: 200.0,
      );

      expect(copy.id, account.id);
      expect(copy.name, account.name);
      expect(copy.balance, 200.0);
    });

    test('equality operator should work', () {
      final account2 = Account(
        id: '1',
        name: 'Rodrigo',
        lastName: 'HB',
        balance: 100.0,
        accountType: 'premium',
      );

      expect(account == account2, true);
    });

    test('hashCode should be equal for equal objects', () {
      final account2 = Account(
        id: '1',
        name: 'Rodrigo',
        lastName: 'HB',
        balance: 100.0,
        accountType: 'premium',
      );

      expect(account.hashCode, account2.hashCode);
    });
  });
}
