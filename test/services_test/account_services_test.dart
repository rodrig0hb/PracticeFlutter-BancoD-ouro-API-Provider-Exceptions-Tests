import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;

import 'mocks.mocks.dart';
import 'package:flutter_banco_douro/services/account_services.dart';

void main() {
  late MockClient client;
  late AccountServices service;

  setUp(() {
    client = MockClient();
    service = AccountServices(client);
  });

  test('getAll should return list of accounts', () async {
    when(client.get(any, headers: anyNamed('headers')))
        .thenAnswer(
      (_) async => http.Response(
        '''
        {
          "files": {
            "accounts.json": {
              "content": "[{\\"id\\":\\"1\\",\\"name\\":\\"Rodrigo\\",\\"lastName\\":\\"HB\\",\\"balance\\":100,\\"accountType\\":\\"premium\\"}]"
            }
          }
        }
        ''',
        200,
      ),
    );

    final result = await service.getAll();

    expect(result.length, 1);
    expect(result.first.name, 'Rodrigo');
  });
}
