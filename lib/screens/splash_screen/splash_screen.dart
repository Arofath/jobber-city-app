import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // ពន្យារពេល ២ វិនាទីដើម្បីឱ្យ User ឃើញ Logo និងឱ្យ Controller រៀបចំទិន្នន័យចប់
    Future.delayed(const Duration(seconds: 2), () {
      Get.find<AuthController>().checkUserStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ដាក់ Logo App របស់អ្នកនៅទីនេះ
            //FlutterLogo(size: 100),
            Icon(Icons.brightness_5_rounded, size: 200, color: Colors.blue),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
