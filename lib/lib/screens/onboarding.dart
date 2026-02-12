import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/image_strings.dart';
import 'package:jobber_city_app/lib/utils/onBoarding%20Controller/onboarding_controller.dart';
import 'package:jobber_city_app/lib/utils/onBoarding%20Controller/onboarding_navigation.dart';
import 'package:jobber_city_app/lib/utils/onBoarding%20Controller/onboarding_next.dart';
import 'package:jobber_city_app/lib/utils/onBoarding%20Controller/onboarding_page.dart';
import 'package:jobber_city_app/lib/utils/onBoarding%20Controller/onboarding_skip.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final controller = Get.put(OnboardingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: GColors.buttonsecondary
    backgroundColor: GColors.black,
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              onboardingPage(
                image: GImage.onboardingImage8,
                title: "Find Your Dream Job",
                
                
                subtitle:
                    "Explore thousands of job opportunities from \n trusted companies. Search by skill, location, or experience level and find the job that fits you best.",
              ),
              
              onboardingPage(
                image: GImage.OnboardingImage2,
                title: " Apply in One Tap",
                subtitle:
                    "Create your profile once and apply to multiple jobs with a single tap. Upload your CV and track your applications effortlessly.",
              ),
              
              onboardingPage(
                image: GImage.OnboardingImage1,
                title: "Connect With Employers",
                subtitle:
                    "Chat directly with recruiters, get real-time updates, and move closer to your next career opportunity.",     
              ),   
            ],
            
          ),
          onboardingskip(),

          //SmoothPage
          onboardingNavigation(),
          //nextbutton
          onboardingnextbutton(),
        ],
      ),
    );
  }
}
