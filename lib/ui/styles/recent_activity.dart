import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/ui/styles/box_cards.dart';
import 'package:flutter_banco_douro/ui/styles/color_dot.dart';
import 'package:flutter_banco_douro/ui/styles/content_division.dart';
import 'package:flutter_banco_douro/ui/styles/my_theme.dart';

class RecentActivity extends StatelessWidget {
  const RecentActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(16),
    child: BoxCards(boxContent: _RecentActivityContent()),);
  }
}

class _RecentActivityContent extends StatelessWidget {
  const _RecentActivityContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [Row(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 4.0),
                child: ColorDot(color: AppColors.recentActivity["spent"]),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text("Saída", style: TextStyle(fontSize: 16),),
                Text("\$ 9999.00", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),),
              ],)
            ],
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 4.0),
                child: ColorDot(color: AppColors.recentActivity["income"]),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text("Entrada", style: TextStyle(fontSize: 16),),
                Text("\$ 9999.00", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),),
              ],)
            ],
          ),
        ],
      ),
      Padding(
        padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
        child: Text("Limites de gastos: \$400.00"),
      ),
      Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
        child: LinearProgressIndicator(
          value: 0.5,
          minHeight: 8,
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(top:8.0, bottom: 8.0),
        child: ContentDivision(),
      ),
      Text("Esse mês você gastou \$1500.00 com jogos. Tente abaixar esse custo!"),
      TextButton(onPressed: (){}, child: Text("Clique para saber como economizar"))
      ],
    );
  }
}