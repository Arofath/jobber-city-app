import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:jobber_city_app/lib/screens/create_pw_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';


class ResetpwScreen extends StatelessWidget {
  const ResetpwScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("OTP Number Verification"),
        actions: [
          IconButton(onPressed: ()=> Get.back(), icon: Icon(CupertinoIcons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(padding: 
        EdgeInsets.all(GSizes.defaultSpace),
        child: Column(
          children: [
                 Image(image: AssetImage("assets/img/onBoarding_images/job.webp"),
              width: MediaQuery.of(context).size.width * 6,
              height: 200,
              ),
              Text("Password Reset Email Sent! ",
              style: TextStyle(
                color: GColors.TextPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center,
                      
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                
                "Your Account Security is our priority! we've sent you a "
                "secure link to safety change your password and keep "
                "your account protected.",
                style: TextStyle(
                  color: GColors.TextPrimary,
                  fontSize: 15
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: GSizes.defaultSpace,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    color: GColors.lightContainer,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Container(
                    color: GColors.lightContainer,
                    width: 30,
                    height: 30,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                   Container(
                    color: GColors.lightContainer,
                    width: 30,
                    height: 30,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                   Container(
                    color: GColors.lightContainer,
                    width: 30,
                    height: 30,
                  )
                
                ],
              ),
              SizedBox(
                height: GSizes.defaultSpace,
              ),
              SizedBox(
                height: 55,
                width: double.infinity,
                child: ElevatedButton(onPressed: () => Get.to(() => CreatePwScreen()), 
                child: Text("verify",
                style: TextStyle(
                  color: GColors.lightContainer,
                  fontWeight: FontWeight.bold
                ),),
                style: OutlinedButton.styleFrom(
                  backgroundColor: GColors.buttonprimary
                ),
                
                ),
              )
          ],
        ),
        ),
      ),
    );
  }
}