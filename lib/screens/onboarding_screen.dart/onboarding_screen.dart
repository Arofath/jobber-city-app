// lib/screens/onboarding_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
// import 'package:jobber_city_app/utils/theme/app_colors.dart'; // លែងសូវចាំបាច់ ព្រោះយើងយកពណ៌ពី Theme វិញ
import 'package:jobber_city_app/utils/theme/asset_image.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final authCtrl = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    // 🌟 ទាញយកពន្លឺ និងពណ៌ពី Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final scaffoldBg = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: scaffoldBg, // 🌟 ប្តូរពណ៌ Background តាម Theme
      body: SafeArea(
        child: OnBoardingSlider(
          headerBackgroundColor: scaffoldBg, // 🌟 ប្តូរពណ៌ Header តាម Theme
          finishButtonText: 'Get Started',
          onFinish: () async {
            await authCtrl.completeOnboarding();
          },
          finishButtonStyle: FinishButtonStyle(
            backgroundColor:
                primaryColor, // 🌟 ប្រើប្រាស់ Primary Color ពី Theme
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          skipTextButton: InkWell(
            onTap: () async {
              await authCtrl.completeOnboarding();
            },
            child: Text(
              'Skip',
              style: TextStyle(
                color: primaryColor, // 🌟
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          controllerColor: primaryColor, // 🌟 ពណ៌ចំណុច Dot ខាងក្រោម
          totalPage: 3,
          background: [
            Image.asset(
              AssetImages.onBoarding1,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.contain,
            ),
            Image.asset(
              AssetImages.onBoarding2,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.contain,
            ),
            Image.asset(
              AssetImages.onBoarding3,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.contain,
            ),
          ],
          speed: 1.8,
          pageBodies: [
            _buildPageContent(
              context: context, // 🌟 បញ្ជូន context ដើម្បីឆែក Dark Mode
              screenHeight: screenHeight,
              title: 'Discover Your Potential',
              description:
                  'Explore thousands of job opportunities tailored to your skills and career aspirations in one place.',
              primaryColor: primaryColor,
            ),
            _buildPageContent(
              context: context,
              screenHeight: screenHeight,
              title: 'Build Your Career Path',
              description:
                  'Connect with top-tier companies and industry leaders looking for talents like you to join their team.',
              primaryColor: primaryColor,
            ),
            _buildPageContent(
              context: context,
              screenHeight: screenHeight,
              title: 'Smart Job Matching',
              description:
                  'Our AI-driven system helps you find the perfect role that fits your lifestyle and professional goals.',
              primaryColor: primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  // 🌟 បន្ថែម BuildContext ទីនេះ
  Widget _buildPageContent({
    required BuildContext context,
    required double screenHeight,
    required String title,
    required String description,
    required Color primaryColor,
  }) {
    final isDark =
        Theme.of(context).brightness ==
        Brightness.dark; // 🌟 ឆែក Dark Mode ក្នុងកាតនីមួយៗ

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: <Widget>[
          SizedBox(height: screenHeight * 0.52),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              // 🌟 បើ Dark Mode ប្រើពណ៌ស បើ Light Mode ប្រើពណ៌ Primary
              color: isDark ? Colors.white : primaryColor,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              // 🌟 ប្តូរពណ៌អក្សរ Description កុំឱ្យលិចបាត់ពេលផ្ទៃខ្មៅ
              color: isDark ? Colors.white70 : Colors.black54,
              fontSize: 16,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
