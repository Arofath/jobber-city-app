import 'package:flutter/material.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/application_screen/application_stage.dart';
import 'package:jobber_city_app/screens/application_screen/save_job_screen.dart';
import 'package:jobber_city_app/screens/auth_screen/login_screen.dart';
import 'package:jobber_city_app/screens/auth_screen/register_screen.dart';
import 'package:jobber_city_app/screens/detail_screen/detail_screen.dart';
import 'package:jobber_city_app/screens/main_screen/main_screen.dart';
import 'package:jobber_city_app/screens/notification_screen/notification_screen.dart';
import 'package:jobber_city_app/screens/recent_job_screen/recent_job_screen.dart';
import 'package:jobber_city_app/screens/search_screen/search_screen.dart';
import 'package:jobber_city_app/screens/splash_screen/splash_screen.dart';

class AppPages {
  static const INITIAL = AppRoutes.LoginScreen;

  static Map<String, Widget Function(BuildContext)> routes = {
    AppRoutes.SplashScreen: (context) => const SplashScreen(),

    AppRoutes.LoginScreen: (context) => const LoginScreen(),
    AppRoutes.RegisterScreen: (context) => const RegisterScreen(),

    AppRoutes.MainScreen: (context) => const MainScreen(),
    AppRoutes.NotificationScreen: (context) => const NotificationScreen(),
    AppRoutes.RecentJobScreen: (context) => const RecentJobScreen(),
    AppRoutes.SearchScreen: (context) => const SearchScreen(),
    AppRoutes.DetailScreen: (context) => const DetailScreen(),

    // Application
    AppRoutes.ApplicationStage: (context) => const ApplicationStage(),
    AppRoutes.SaveJobScreen: (context) => const SavejobScreem(),
  };
}
