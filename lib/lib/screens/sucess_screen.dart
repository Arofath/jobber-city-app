import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:jobber_city_app/lib/screens/login_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class SucessScreen extends StatelessWidget {
  const SucessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: GColors.black,

      appBar: AppBar(
        title: Text("Continue Email"),
        centerTitle: true,
        // backgroundColor: GColors.borderprimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Image(image: AssetImage("assets/img/onBoarding_images/job.webp"),
              width: MediaQuery.of(context).size.width * 6,
              height: 200,
              ),
              Text("Your Account successfully \n created! ",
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
                "Welcome!\n"
                "Your email has been successfully verified.\n"
                "You can now enjoy all features of the app.",
                style: TextStyle(
                  color: GColors.TextPrimary,
                  fontSize: 15
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: GSizes.defaultSpace,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () => Get.to(() => LoginScreen()), 
                child: Text("Continue",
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