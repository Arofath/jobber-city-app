
import 'package:flutter/material.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';
import 'package:jobber_city_app/lib/utils/onBoarding%20Controller/onboarding_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class onboardingNavigation extends StatelessWidget {
  const onboardingNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;
    return Positioned(
      bottom: GSizes.defaultSpace,
      left: GSizes.defaultSpace,
    
      child: SmoothPageIndicator(    
        controller: controller.pageController, onDotClicked: controller.dotNavigationOnClick, count: 3,
        effect: ExpandingDotsEffect(activeDotColor: GColors.TextPrimary, dotHeight: 6),),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:jobber_city_app/utils/constants/App_colors.dart';
// import 'package:jobber_city_app/utils/constants/sizes.dart';
// import 'package:jobber_city_app/utils/onBoarding%20Controller/onboarding_controller.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// class OnboardingNavigation extends StatelessWidget {
//   const OnboardingNavigation({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = OnboardingController.instance;
    
//     return Scaffold(
//       body: Positioned(
//         bottom: 20,
//         left: GSizes.defaultSpace,
//         child: SmoothPageIndicator(controller: controller.pageController, count: 2,onDotClicked: controller.dotNavigationOnClick,
//       effect: ExpandingDotsEffect(activeDotColor: GColors.darkergrey, dotHeight: 6),)),

//     );
//   }
// }