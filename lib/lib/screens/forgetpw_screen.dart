import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:iconsax/iconsax.dart';
import 'package:jobber_city_app/lib/screens/resetpw_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class ForgetpwScreen extends StatelessWidget {
  const ForgetpwScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColors.black,
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(GSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Forget Password",
            style: TextStyle(
              color: GColors.TextPrimary,
              fontWeight: FontWeight.bold
              ,fontSize: 25
            ),),
            SizedBox(
              height: GSizes.spaceBtwSections,
            ),
                Text("Don't worry sometime people can forget too. \nEnter your email and we will sent you a passeword reset link",
            style: TextStyle(
              color: GColors.TextPrimary,
              // fontWeight: FontWeight.bold
              fontSize: 15
            ),),
            SizedBox(
              height: GSizes.spaceBtwSections,
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Iconsax.direct_right),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
                
              ),
            ),
            SizedBox(
              height: GSizes.spaceBtwSections,
            ),
            SizedBox(
              height: 55,
              width: double.infinity,
              child: ElevatedButton(onPressed: ()=> Get.to(()=> ResetpwScreen()), 
              child: Text("Summit",
              style: TextStyle(
                color: GColors.lightContainer,
              
              )
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: GColors.borderprimary
              )),
            )
            
          ],
        ),
        
        ),
    );
  }
}