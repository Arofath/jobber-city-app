import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:jobber_city_app/lib/screens/changepw_success_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class CreatePwScreen extends StatelessWidget {
  const CreatePwScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColors.black,
      appBar: AppBar(
        title: Text("Change Password"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Text("Create a new, strong password that you don't use for others application ",
              style: TextStyle(
                color: GColors.dark,
                fontWeight: FontWeight.bold,
                fontSize: 15
              ),),
            ),
            SizedBox(
              height: GSizes.defaultSpace,
            ),
           TextField(
            decoration: InputDecoration(
              labelText: "Email",
              prefixIcon: Icon(Icons.email),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
           ),
           SizedBox(
            height: 10,
           ),
               TextField(
            decoration: InputDecoration(
              labelText: "New Password",
              prefixIcon: Icon(Icons.key),
              suffixIcon: Icon(Iconsax.eye_slash),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
           ),
           SizedBox(
            height: 10,
           ),
            TextField(
            decoration: InputDecoration(
              labelText: "Confirm Password",
              prefixIcon: Icon(Icons.key),
              suffixIcon: Icon(Iconsax.eye_slash),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
           ),
           SizedBox(
            height: 30,
           ),
           SizedBox(
            height: 55,
            width: double.infinity,
             child: ElevatedButton(
              onPressed: (){
                Get.to(()=> ChangepwSuccessScreen());
              }, 
              child: Text("Continue",
              style: TextStyle(
                color: GColors.lightContainer,
                fontWeight: FontWeight.bold
              ),),
              style: OutlinedButton.styleFrom(
                backgroundColor: GColors.borderprimary
              ),
              ),
           )
          ],
        ),
      ),
    );
  }
}