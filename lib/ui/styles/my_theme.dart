
import 'package:flutter/material.dart';

ThemeData myTheme = ThemeData(
  primarySwatch: Colors.amber,
  primaryColor: Colors.amberAccent,
  brightness: Brightness.dark
  // pode colocar um theme para definir o padrão das fonts, mas pessoalmente ñ gosto, prefiro mexer em cada uma, msm ñ sendo uma boa prática.
);


class AppColors {
  static const Color orange = Color(0xFFFFA902);
  static const Color lightGrey = Color(0xFFF0F0F0);
  static const Color lightOrange = Color(0xFFFFEDC2);
  static const Color primaryOrange = Color(0xFFFFAF1D);
  static const Color brownOrange = Color(0xFFB74306);

  static const recentActivity = { // cor dos color_dots
    "spent": Color.fromRGBO(255, 175, 29, 1.0),
    "income": Color.fromRGBO(191, 69, 197, 1.0),
  };

  static const divisor = Color.fromRGBO(166, 166, 166, 1.0);

  static const accountPoints = {
    "delivery": Color.fromRGBO(250, 0, 112, 1.0),
    "streaming": Color.fromRGBO(75, 89, 191, 1.0),
  };
}