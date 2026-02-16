import 'package:flutter/material.dart';

class BoxCards extends StatelessWidget {
  final Widget boxContent;
  const BoxCards({super.key, required this.boxContent});

  @override
  Widget build(BuildContext context) {
    return Ink(
      decoration: BoxDecoration(
        boxShadow: kElevationToShadow[3],
        borderRadius: BorderRadius.circular(10),
        color: Theme.of(context).cardColor, //cor dinamica que se adapta ao thema do contexto, no caso o themdata declarado na main que é dark.
      ),
      padding: EdgeInsets.all(16),
      child: boxContent,
    );
  }
}
