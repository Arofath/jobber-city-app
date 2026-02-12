import 'package:flutter/material.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class onboardingskip extends StatelessWidget {
  const onboardingskip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50,
      right: GSizes.defaultSpace,
      child: TextButton(onPressed: (){}, child: Text("Skip",
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),)));
  }
}