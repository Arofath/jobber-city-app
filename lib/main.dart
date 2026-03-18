import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/bindings/auth_binding.dart';
import 'package:jobber_city_app/firebase_options.dart';
import 'package:jobber_city_app/routes/app_pages.dart';
import 'package:jobber_city_app/utils/fonts/app_text_style.dart';
import 'package:jobber_city_app/utils/theme/theme_provider.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          // ប្រសិនបើអ្នកមាន Provider ផ្សេងទៀត អាចដាក់តគ្នានៅទីនេះបាន
        ],
        child: const MainApp(), // MyApp របស់អ្នកដែល return GetMaterialApp
      ),
    ),
  );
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
      //home: CategoryTestScreen(),
      initialBinding: AuthBinding(),
      initialRoute: AppPages.INITIAL,
      routes: AppPages.routes,
    );
  }
}
