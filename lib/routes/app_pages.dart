import 'package:flutter/material.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/main_screen/main_screen.dart';

class AppPages {
  static const INITIAL = AppRoutes.MainScreen;

  static Map<String, Widget Function(BuildContext)> routes = {
    AppRoutes.MainScreen: (context) => const MainScreen(),
    // AppRoutes.HomeScren : (context) => const HomeScreen(),
    // AppRoutes.BookmarkScreen : (context) => const BookmarkScreen(),
    // AppRoutes.ApplicationScreen : (context) => const ApplicationScreen(),
    // AppRoutes.MessageScreen : (context) => const MessageScreen(),
    // AppRoutes.ProfileScreen : (context) => const ProfileScreen(),
  };
}
