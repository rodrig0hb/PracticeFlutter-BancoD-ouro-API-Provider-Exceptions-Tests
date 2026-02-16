import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/ui/styles/box_cards.dart';

class AccountActions extends StatelessWidget {
  const AccountActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Text(
              "Ações da conta",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {},
                child: BoxCards(
                  boxContent: _AccountActionsContent(
                    icon: Icon(Icons.account_balance_wallet),
                    text: "Depositar",
                  ),
                ),
              ),
              InkWell(
                onTap: () {},
                child: BoxCards(
                  boxContent: _AccountActionsContent(
                    icon: Icon(Icons.cached),
                    text: "Transferir",
                  ),
                ),
              ),
              InkWell(
                onTap: () {},
                child: BoxCards(
                  boxContent: _AccountActionsContent(
                    icon: Icon(Icons.center_focus_strong),
                    text: "Ler QR",
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AccountActionsContent extends StatelessWidget {
  final Icon icon;
  final String text;
  const _AccountActionsContent({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      child: Column(children: [Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: icon,
      ), Text(text)]),
    );
  }
}
