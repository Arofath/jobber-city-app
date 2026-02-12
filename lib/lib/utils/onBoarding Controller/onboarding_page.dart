import 'package:flutter/material.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';


class onboardingPage extends StatelessWidget {
  const onboardingPage({
    super.key,
    required this.image,
    required this.subtitle,
    required this.title,
  });
  final String image, title, subtitle ;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(GSizes.defaultSpace),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            image: AssetImage(image),
            width: 400,
            height: 400,
          ),
          Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,  ),
        ),
          SizedBox(
            height: GSizes.spaceBtwItems,
          ),
          Text(subtitle, style: TextStyle(fontSize: 15),maxLines: 4,
          textAlign: TextAlign.center,)
          
         
        ],
      ),
    );
  }
}

