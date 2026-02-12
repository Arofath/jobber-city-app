import 'package:flutter/material.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';

class GTheme{
  GTheme._();
  static ThemeData LightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: "Poppins",
    brightness: Brightness.light,
    primaryColor: GColors.borderprimary,
    scaffoldBackgroundColor: GColors.Textwhite,
    textTheme: TextTheme(),
    elevatedButtonTheme: ElevatedButtonThemeData(
      
    )
  );
  static ThemeData DarkTheme  = ThemeData(
    useMaterial3: true,
    fontFamily: "Poppins",
    brightness: Brightness.dark,
    primaryColor: GColors.borderprimary,
    scaffoldBackgroundColor: GColors.dark,
    textTheme: TextTheme()
  );
}