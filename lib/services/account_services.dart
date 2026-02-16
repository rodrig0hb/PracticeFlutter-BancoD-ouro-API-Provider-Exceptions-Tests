import 'dart:async';
import '../models/account.dart';
import 'package:http/http.dart';
import 'dart:convert'; // Para decodificar o JSON
import '.tokenGist.dart';

class AccountServices {
  final Client client;
  AccountServices(this.client);

  final StreamController<String> _streamController = StreamController<String>();
  Stream<String> get streamInfos => _streamController.stream;
  
  String apiGistUrl = 'https://api.github.com/gists/33315b13c961e9a3bc287906e8071e5e';

  Future<List<Account>> getAll() async {
    Response response = await client.get(
      Uri.parse(apiGistUrl),
      headers: {
    'Authorization': 'Bearer $gitHubToken',
    'Accept': 'application/vnd.github.v3+json'},
    );
    Map<String, dynamic> gistData = json.decode(response.body);
    String fileName = 'accounts.json';
    String fileContent = gistData['files'][fileName]['content'];
    //Usando o model e fromMap p/ passar de list dynamic p account
    List<dynamic> listDynamic = json.decode(fileContent);
    List<Account> allAccounts = [];
    for (dynamic dyn in listDynamic) {
      Map<String, dynamic> mapAccount = dyn as Map<String, dynamic>;
      Account account = Account.fromMap(mapAccount);
      allAccounts.add(account);
    }

    _streamController.add('${DateTime.now()} | Requisição feita com sucesso!');

    return allAccounts;
}

  Future<void> addAccount(Account account) async {
  List<Account> listAccounts = await getAll();
  listAccounts.add(account);
  await save(listAccounts, accountName: account.name);
  }

  save(List<Account> listAccounts, {String accountName = ""}) async {
    List<Map<String, dynamic>> listContent = [];
    for (Account account in listAccounts) {
      listContent.add(account.toMap());
    }

    String content = json.encode(listContent);

    Response response = await client.post(
      Uri.parse(apiGistUrl),
      headers: {"Authorization": "Bearer $gitHubToken"},
      body: json.encode({
        "description": "account.json",
        "public": true,
        "files": {
          "accounts.json": {
            "content": content,
          }
        }
      }),
    );

    if (response.statusCode.toString()[0] == "2") {
      _streamController.add(
          "${DateTime.now()} | Requisição adição bem sucedida ($accountName).");
    } else {
      _streamController
          .add("${DateTime.now()} | Requisição falhou ($accountName).");
    }
  }
}