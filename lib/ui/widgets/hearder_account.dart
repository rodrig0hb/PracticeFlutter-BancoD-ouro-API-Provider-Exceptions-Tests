import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/ui/styles/my_theme.dart';
import '../../models/account.dart';

class HearderAccount extends StatelessWidget {
  final Account account;
  const HearderAccount({super.key, required this.account});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primaryOrange, AppColors.brownOrange],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16.0, 80.0, 16.0, 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  "\$${account.balance.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Saldo disponível",
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ],
            ),
            Icon(Icons.account_circle, size: 42),
          ],
        ),
      ),
    );
  }
}
