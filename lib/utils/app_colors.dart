import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const _primaryHexColor = 0xFF2596be;
  static const primaryColor = Color(_primaryHexColor);
  static const whiteColor = Color(0XFFFFFFFF);
  static const blackColor = Color(0XFF000000);
  static const greenColor = Color(0XFF008000);
  static const redColor = Color(0XFFFF0000);
  static const blueColor = Color(0xFF1E88E5);
  // static const blueColor = Color(0xFF2596be);
  // static const blueColorr = Color(0xFF2596be);
  static const blueColorr = Color(0xFF1E88E5);

  static const darkRedColor = Color(0xFFB00020);
  static const lightRedColor = Color(0xFFCF6679);
  static const cyanColor = Color(0xFF03DAC6);
  static const lightPurpleColor = Color(0xFFBB86FC);
  static const peacockBlueColor = Color(0xFF018786);
  static const indigoColor = Color(0xFF6200EE);

  static const darkGreyColor = Color(0XFF808080);
  static const darkGreyColor1 = Color(0XFF808080);

  static const MaterialColor primarySwatchColor =
      MaterialColor(_primaryHexColor, {
    50: Color(_primaryHexColor),
    100: Color(_primaryHexColor),
    200: Color(_primaryHexColor),
    300: Color(_primaryHexColor),
    400: Color(_primaryHexColor),
    500: Color(_primaryHexColor),
    600: Color(_primaryHexColor),
    700: Color(_primaryHexColor),
    800: Color(_primaryHexColor),
    900: Color(_primaryHexColor),
  });
}
