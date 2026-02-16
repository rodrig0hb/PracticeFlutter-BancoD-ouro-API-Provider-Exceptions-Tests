import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/models/account.dart';
import 'package:flutter_banco_douro/ui/styles/account_actions.dart';
import 'package:flutter_banco_douro/ui/widgets/hearder_account.dart';

import 'styles/recent_activity.dart';

class AccountScreen extends StatelessWidget {
  final Account account;
  const AccountScreen({super.key, required this.account});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget> [
          HearderAccount(account: account),
          RecentActivity(),
          AccountActions(),
          ],
      ),
    );
  }
}