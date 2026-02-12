import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/lib/screens/onboarding.dart';
import 'package:jobber_city_app/utils/fonts/app_text_style.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        textTheme: TextTheme(
          displayLarge: AppTextStyles.display,
          bodyLarge: AppTextStyles.body,
          bodyMedium: AppTextStyles.body.copyWith(fontSize: 14),
        ),
      ),
      home: Onboarding(),
      // initialRoute: AppPages.INITIAL,
      // routes: AppPages.routes,
    );
  }
}
