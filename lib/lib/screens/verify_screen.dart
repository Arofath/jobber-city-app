import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:jobber_city_app/lib/screens/login_screen.dart';
import 'package:jobber_city_app/lib/screens/sucess_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class VerifyScreen extends StatelessWidget {
  const VerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: GColors.black,       // backgroundColor: GColors.borderprimary,
      appBar: AppBar(
        title: Text("Verify "),
        centerTitle: true,
        actions: [
          IconButton(onPressed: ()=> Get.offAll(() => LoginScreen()) , icon: Icon(CupertinoIcons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(GSizes.defaultSpace) ,
          child: Column(
            children: [
              Image(image: AssetImage("assets/img/onBoarding_images/job7.png"),
              width: MediaQuery.of(context).size.width * 0.9
              ),
              SizedBox(
                height: GSizes.spaceBtwSections,
              ),
              Text("Verify your email address",
              style: TextStyle(
                color: GColors.dark,
   
              fontWeight: FontWeight.bold,
                fontSize: 20,
                
              ),
              textAlign: TextAlign.center,
              ),
                  Text("support@gmail.com",
              style: TextStyle(
                color: GColors.dark,
                fontSize: 20,
                
              ),
              textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: 10,
                  ),
              Text(
                "Congratulations!\n"
                "  Your account is almost ready.\n"
                "    Please verify your email to activate your account."
                "  Once verified, you can start working and enjoy"
                "  a smooth and productive experience."
                ,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: GSizes.spaceBtwSections,
              ),
              SizedBox(
                width: double.infinity,
                child: 
                ElevatedButton(
                  onPressed: () => Get.to(()=> SucessScreen()), 
                  child: Text("Continue" , 
                    style: TextStyle(
                  color: GColors.lightContainer, fontWeight: FontWeight.bold
                ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: GColors.borderprimary      
                ),
                )
                ),
                SizedBox(
                  height: GSizes.spaceBtwSections,
                ),
                  SizedBox(
                width: double.infinity,
                child: 
                ElevatedButton(
                  onPressed: (){}, 
                  child: Text("Resend Email" , 
                    style: TextStyle(
                  color: GColors.lightContainer,
                   fontWeight: FontWeight.bold
                ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: GColors.Textwhite  
                ),
                )
                ),

            ],

          ),),
      ),
    );
  }
}