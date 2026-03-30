import 'package:flutter/material.dart';

class AppColors{

  static const Color transparent = Color.fromRGBO(0, 0, 0, 0);

  /// Black to white shade
  static const Color black = Color.fromRGBO(0, 0, 0, 1);
  static const Color slateGrey = Color.fromRGBO(91, 91, 94, 1);
  static const Color darkGrey = Color.fromRGBO(72, 89, 109, 1);
  static const Color grey = Color.fromRGBO(130, 145, 171, 1);
  static const Color midGrey = Color.fromRGBO(148, 163, 185, 1);
  static const Color lightGrey = Color.fromRGBO(190, 198, 209, 1);
  static const Color lighterGrey = Color.fromRGBO(240, 239, 242, 1);
  static const Color white = Color.fromRGBO(255, 255, 255, 1);

  /// Primary + Accent
  static const Color primary = Color.fromRGBO(6, 95, 124, 1);
  static const Color accent = Color.fromRGBO(4, 168, 170, 1);
  static const Color accentBright = Color.fromRGBO(41, 208, 210, 1);
  static const Color accent2 = Color.fromRGBO(206, 170, 113, 1);
  static const Color accent2Light = Color.fromRGBO(235, 205, 121, 1);

  /// Backgrounds
  static const List<Color> blueGradient = [
    primary,
    Color.fromRGBO(1, 71, 121, 1),
  ];
  static const Color scaffoldBackground = Color.fromRGBO(243, 239, 245, 1);
  static const Color borderGrey = Color.fromRGBO(245,245,245, 1);
  static const Color unselectedColor = Color.fromRGBO(230,230,230, 1);
  static const Color paleYellow = Color.fromRGBO(253, 247, 231, 1);

  /// General colors
  static const Color red = Colors.redAccent;

  /// Pastels
  static const Color pastelYellow = Color.fromRGBO(255, 241, 202,1);
  static Color pastelBlue = Colors.blueAccent.shade100;
  static Color pastelGreen = Colors.green.shade300;
  static Color pastelTeal = Colors.teal.shade200;
  static Color pastelPurple = Colors.deepPurpleAccent.shade100;

  static Color lpBlue = const Color.fromRGBO(238, 240, 247, 1);
  static Color pBlue = const Color.fromRGBO(219, 225, 239, 1);
}