import 'dart:convert';
import 'dart:math';

import 'package:flutter_banco_douro/exceptions/transaction_exceptions.dart';
import 'package:flutter_banco_douro/helpers/helper_taxes.dart';
import 'package:flutter_banco_douro/models/account.dart';
import 'package:flutter_banco_douro/models/transaction.dart';
import 'package:flutter_banco_douro/services/account_services.dart';
import 'package:flutter_banco_douro/services/.tokenGist.dart';
import 'package:http/http.dart';

class TransactionServices {
  final AccountServices accountServices;
  final Client client;

  TransactionServices({
    required this.accountServices,
    required this.client,
  });

  String apiGistUrl = 'https://api.github.com/gists/33315b13c961e9a3bc287906e8071e5e';

  Future<void> makeTransaction({
    required String idSender,
    required String idReceiver,
    required double amount,
  }) async {
      List<Account> listAccounts = await accountServices.getAll();

       if (listAccounts.where((acc) => acc.id == idSender).isEmpty) {
      throw SenderNotExistsException();
    }

    Account senderAccounts = listAccounts.firstWhere(
      (acc) => acc.id == idSender,
    );

    if (listAccounts.where((acc) => acc.id == idReceiver).isEmpty) {
      throw ReceiverNotExistsException();
    }

    Account receiverAccount = listAccounts.firstWhere(
      (acc) => acc.id == idReceiver,
    );

    double taxes = calculateTaxesByAccount(
      senderAccount: senderAccounts,
      amount: amount,
    );

    if (senderAccounts.balance < amount + taxes) {
      throw InsufficientFundsException(
        cause: senderAccounts,
        amount: amount,
        taxes: taxes,
      );
    }

    senderAccounts.balance -= (amount + taxes);
    receiverAccount.balance += amount;

    listAccounts[listAccounts.indexWhere(
      (acc) => acc.id == senderAccounts.id,
    )] = senderAccounts;

    listAccounts[listAccounts.indexWhere(
      (acc) => acc.id == receiverAccount.id,
    )] = receiverAccount;

    Transaction transaction = Transaction(
      id: (Random().nextInt(89999) + 10000).toString(),
      senderAccountId: senderAccounts.id,
      receiverAccountId: receiverAccount.id,
      date: DateTime.now(),
      amount: amount,
      taxes: taxes,
    );

    await accountServices.save(listAccounts);
    await addTransaction(transaction);
  }

  Future<List<Transaction>> getAll() async {
    Response response = await client.get(Uri.parse(apiGistUrl));

    Map<String, dynamic> mapResponse = json.decode(response.body);
    List<dynamic> listDynamic =
        json.decode(mapResponse["files"]["transactions.json"]["content"]);

    List<Transaction> listTransactions = [];

    for (dynamic dyn in listDynamic) {
      Map<String, dynamic> mapTrans = dyn as Map<String, dynamic>;
      Transaction transaction = Transaction.fromMap(mapTrans);
      listTransactions.add(transaction);
    }

    return listTransactions;
  }

  addTransaction(Transaction trans) async {
    List<Transaction> listTransactions = await getAll();
    listTransactions.add(trans);
    save(listTransactions);
  }

  save(List<Transaction> listTransactions) async {
    List<Map<String, dynamic>> listMaps = [];

    for (Transaction trans in listTransactions) {
      listMaps.add(trans.toMap());
    }

    String content = json.encode(listMaps);

    await client.post(
      Uri.parse(apiGistUrl),
      headers: {
        "Authorization": "Bearer $gitHubToken",
      },
      body: json.encode({
        "description": "accounts.json",
        "public": true,
        "files": {
          "transactions.json": {"content": content}
        }
      }),
    );
  }
}
