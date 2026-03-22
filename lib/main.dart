import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/bindings/auth_binding.dart';
import 'package:jobber_city_app/controllers/theme_controller.dart';
import 'package:jobber_city_app/firebase_options.dart';
import 'package:jobber_city_app/routes/app_pages.dart';
import 'package:jobber_city_app/utils/theme/app_themes.dart';
// 🌟 កុំភ្លេច Import AppThemes ដែលយើងបានបង្កើតនៅវគ្គមុន
// import 'package:jobber_city_app/utils/theme/app_themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ១. ផ្តើម ThemeController មុនគេបង្អស់
  final themeController = Get.put(ThemeController());

  // ២. យើងលែងត្រូវការ MultiProvider ទៀតហើយ រត់កម្មវិធីផ្ទាល់តែម្តង
  runApp(MainApp(themeController: themeController));
}

class MainApp extends StatelessWidget {
  final ThemeController themeController;

  const MainApp({super.key, required this.themeController});

  @override
  Widget build(BuildContext context) {
    // ៣. ប្រើ Obx ដើម្បីឱ្យ App ទាំងមូល Rebuild ពេលមានការប្តូរ Theme
    return Obx(() {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,

        // ==========================================
        // 🌟 ការកំណត់ Dark / Light Mode ដោយស្វ័យប្រវត្តិ
        // ==========================================
        theme: AppThemes.lightTheme, // ទាញយក Theme ពណ៌ស
        darkTheme: AppThemes.darkTheme, // ទាញយក Theme ពណ៌ខ្មៅ
        themeMode: themeController
            .themeMode, // ចាប់យកជម្រើស (Light, Dark, System) ពី Controller

        initialBinding: AuthBinding(),

        // ចំណាំ៖ ដោយសារអ្នកកំពុងប្រើ GetX
        // បើអាច គួរប្រើ getPages: AppPages.routes ជំនួស routes: ធម្មតាវិញ
        initialRoute: AppPages.INITIAL,
        routes: AppPages.routes,
      );
    });
  }
}
