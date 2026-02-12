import 'package:flutter/material.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';
import 'package:jobber_city_app/lib/utils/onBoarding%20Controller/onboarding_controller.dart';
class onboardingnextbutton extends StatelessWidget {
  const onboardingnextbutton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: GSizes.defaultSpace,
      bottom: GSizes.defaultSpace,
      child: ElevatedButton(onPressed: ()=> OnboardingController.instance.nextPage(),
      style: ElevatedButton.styleFrom(shape: CircleBorder(), backgroundColor: GColors.dark), child: Icon(Icons.arrow_forward_ios)));
  }
}
