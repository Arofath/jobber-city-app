import 'package:flutter/material.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';

class GElevatedButtonTheme{
  GElevatedButtonTheme._();

  static final lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: GColors.black,
      backgroundColor: GColors.buttonprimary,
      disabledForegroundColor: Colors.grey,
      disabledBackgroundColor: GColors.grey,
      side: BorderSide(
        color: GColors.buttonprimary,
        
      ),
      padding: EdgeInsets.symmetric(vertical: 10),
      textStyle: TextStyle(fontSize: 16, color: GColors.black, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))
    )
  );
    static final darkElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: GColors.black,
      backgroundColor: GColors.buttonprimary,
      disabledForegroundColor: Colors.grey,
      disabledBackgroundColor: GColors.grey,
      side: BorderSide(
        color: GColors.buttonprimary,
        
      ),
      padding: EdgeInsets.symmetric(vertical: 10),
      textStyle: TextStyle(fontSize: 16, color: GColors.black, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))
    )
  );
  
}