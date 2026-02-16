import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;

import 'mocks.mocks.dart';
import 'package:flutter_banco_douro/services/transaction_services.dart';
import 'package:flutter_banco_douro/models/account.dart';
import 'package:flutter_banco_douro/exceptions/transaction_exceptions.dart';

void main() {
  late MockAccountServices accountServices;
  late MockClient client;
  late TransactionServices service;

  setUp(() {
    accountServices = MockAccountServices();
    client = MockClient();

    service = TransactionServices(
      accountServices: accountServices,
      client: client,
    );
  });

  group('TransactionServices - makeTransaction', () {
    test('should throw SenderNotExistsException', () async {
      when(accountServices.getAll()).thenAnswer((_) async => []);

      expect(
        () => service.makeTransaction(
          idSender: '1',
          idReceiver: '2',
          amount: 100,
        ),
        throwsA(isA<SenderNotExistsException>()),
      );
    });

    test('should throw ReceiverNotExistsException', () async {
      when(accountServices.getAll()).thenAnswer(
        (_) async => [
          Account(
            id: '1',
            name: 'A',
            lastName: 'A',
            balance: 100,
            accountType: 'basic',
          ),
        ],
      );

      expect(
        () => service.makeTransaction(
          idSender: '1',
          idReceiver: '2',
          amount: 50,
        ),
        throwsA(isA<ReceiverNotExistsException>()),
      );
    });

    test('should throw InsufficientFundsException', () async {
      when(accountServices.getAll()).thenAnswer(
        (_) async => [
          Account(
            id: '1',
            name: 'A',
            lastName: 'A',
            balance: 10,
            accountType: 'basic',
          ),
          Account(
            id: '2',
            name: 'B',
            lastName: 'B',
            balance: 0,
            accountType: 'basic',
          ),
        ],
      );

      expect(
        () => service.makeTransaction(
          idSender: '1',
          idReceiver: '2',
          amount: 50,
        ),
        throwsA(isA<InsufficientFundsException>()),
      );
    });

    test('should perform transaction successfully', () async {
      final sender = Account(
        id: '1',
        name: 'A',
        lastName: 'A',
        balance: 500,
        accountType: 'premium',
      );

      final receiver = Account(
        id: '2',
        name: 'B',
        lastName: 'B',
        balance: 100,
        accountType: 'basic',
      );

      when(accountServices.getAll()).thenAnswer(
        (_) async => [sender, receiver],
      );

      when(accountServices.save(any)).thenAnswer((_) async {});

      when(client.get(any)).thenAnswer(
        (_) async => http.Response(
          '''
          {
            "files": {
              "transactions.json": {
                "content": "[]"
              }
            }
          }
          ''',
          200,
        ),
      );

      when(client.post(any,
              headers: anyNamed('headers'),
              body: anyNamed('body')))
          .thenAnswer((_) async => http.Response("{}", 200));

      await service.makeTransaction(
        idSender: '1',
        idReceiver: '2',
        amount: 100,
      );

      verify(accountServices.save(any)).called(1);
      verify(client.post(any,
              headers: anyNamed('headers'),
              body: anyNamed('body')))
          .called(1);
    });
  });
}
