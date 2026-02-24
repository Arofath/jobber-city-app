import 'package:flutter/material.dart';
import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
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

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: OnBoardingSlider(
          headerBackgroundColor: Colors.white,
          finishButtonText: 'Get Started',
          onFinish: () async {
            await authCtrl.completeOnboarding();
          },
          finishButtonStyle: FinishButtonStyle(
            backgroundColor: AppColors.primaryColor,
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
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          controllerColor: AppColors.primaryColor,
          totalPage: 3,
          // កំណត់ Background ឱ្យនៅផ្នែកខាងលើ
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
              screenHeight: screenHeight,
              title: 'Discover Your Potential',
              description:
                  'Explore thousands of job opportunities tailored to your skills and career aspirations in one place.',
              primaryColor: AppColors.primaryColor,
            ),
            _buildPageContent(
              screenHeight: screenHeight,
              title: 'Build Your Career Path',
              description:
                  'Connect with top-tier companies and industry leaders looking for talents like you to join their team.',
              primaryColor: AppColors.primaryColor,
            ),
            _buildPageContent(
              screenHeight: screenHeight,
              title: 'Smart Job Matching',
              description:
                  'Our AI-driven system helps you find the perfect role that fits your lifestyle and professional goals.',
              primaryColor: AppColors.primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent({
    required double screenHeight,
    required String title,
    required String description,
    required Color primaryColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: <Widget>[
          // កែសម្រួលចន្លោះនេះ៖ បើដាក់លេខ 420 ថេរ វានឹងបាំងរូបភាពលើអេក្រង់តូច
          SizedBox(height: screenHeight * 0.52),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: primaryColor,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 16,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
