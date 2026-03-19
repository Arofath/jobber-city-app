import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/bindings/auth_binding.dart';
import 'package:jobber_city_app/firebase_options.dart';
import 'package:jobber_city_app/routes/app_pages.dart';
import 'package:jobber_city_app/utils/app_translations.dart';
import 'package:jobber_city_app/utils/theme/app_theme_config.dart';
import 'package:jobber_city_app/utils/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeProvider())],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return FutureBuilder<Locale>(
          future: _getInitialLocale(),
          builder: (context, snapshot) {
            return GetMaterialApp(
              debugShowCheckedModeBanner: false,
              translations: AppTranslations(),
              locale: snapshot.data ?? Get.deviceLocale,
              fallbackLocale: const Locale('en', 'US'),
              // ✅ Static light + dark themes, themeMode controls switching
              theme: AppThemeConfig.lightTheme,
              darkTheme: AppThemeConfig.darkTheme,
              themeMode: themeProvider.themeMode,
              useInheritedMediaQuery: true,
              builder: DevicePreview.appBuilder,
              initialBinding: AuthBinding(),
              initialRoute: AppPages.INITIAL,
              routes: AppPages.routes,
            );
          },
        );
      },
    );
  }

  Future<Locale> _getInitialLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('selected_language') ?? 'en';
    final initialLocale = saved == 'km'
        ? const Locale('km', 'KH')
        : const Locale('en', 'US');
    return initialLocale;
  }
}
