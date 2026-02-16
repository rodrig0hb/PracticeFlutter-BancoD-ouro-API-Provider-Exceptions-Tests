import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/ui/styles/box_cards.dart';
import 'package:flutter_banco_douro/ui/styles/color_dot.dart';
import 'package:flutter_banco_douro/ui/styles/content_division.dart';

import 'my_theme.dart';

class AccountPoints extends StatelessWidget {
  const AccountPoints({super.key});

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
              "Pontos da conta",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
            ),
          ),
          BoxCards(boxContent: _AccountPointsContent()),
        ],
      ),
    );
  }
}

class _AccountPointsContent extends StatelessWidget {
  const _AccountPointsContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text("Pontos totais:", style: TextStyle(fontSize: 16,),),
        ),
        Text("9999", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),
        Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
          child: ContentDivision(),
          ),
          Text("Objetivos:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
          child: Row(
            children: [
              Padding(padding: const EdgeInsets.only(right: 4.0),
              child: ColorDot(color: AppColors.accountPoints["delivery"]),
              ),
              Text("Entrega grátis 15000 pontos"),
            ],
          ),
        ),
        Row(
          children: [
            Padding(padding: const EdgeInsets.only(right: 4.0),
            child: ColorDot(color: AppColors.accountPoints["streaming"]),
            ),
            Text("1 mês de Streaming 30000 pontos"),
          ],
        ),
      ],
    );
  }
}