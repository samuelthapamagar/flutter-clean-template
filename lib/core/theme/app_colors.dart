import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/utils/color_utils.dart';

class AppColors {
  AppColors._();

  static const double horizontalPadding = 16;

  static MaterialColor primarySwatch = primary.materialColor;

  static MaterialColor grey = const Color(0xFF7D7D7D).materialColor;

  //common
  static const red = Color(0xffd73c18);
  static const green = Color(0xff27BB2E);
  static const lightGreen = Color(0xffa8d9cc);
  static const green2 = Color(0xffe1f3ee);
  static const white = Colors.white;
  static const black = Color(0xff043035);
  static const orange = Color(0xffFF9D00);

  //texts
  static const text = Color(0xff000000);
  static const text2 = primaryDark;
  static const textGrey = Color(0xff666666);
  static const textGrey2 = Color(0xffc7cdcb);
  static const textWhite = Color(0xffffffff);
  static const textOrange = Color(0xffff9d02);
  static const textBLue = Color(0xff0091FF);

  //variables
  static const primary = Color(0xff64BE66);
  static const primaryDark = Color(0xff043025);
  static const success = Color(0xff259951);
  static const error = Color(0xffdc2626);
  static const border = Color(0xffe5e5e5);
  static const background = Color(0x33E5E5E5);
  static const dividerColor = Color(0xffF7F7F7);
  static const shadow = Color(0xffeaeaea);
  static const gradiantGreenDark = Color(0xff021F1A);
  static const gradiantGreenLight = Color(0xff065F46);
  static const iconBlue = Color(0xff0291ff);
  static const iconGrey = Color(0xff969798);
}

extension on Color {
  MaterialColor get materialColor =>
      ColorUtils.generateMaterialColor(color: this);
}
