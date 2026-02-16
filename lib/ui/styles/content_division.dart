import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/ui/styles/my_theme.dart';

class ContentDivision extends StatelessWidget {
  const ContentDivision({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.divisor)
      ),
    );
  }
}