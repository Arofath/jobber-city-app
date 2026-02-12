import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:jobber_city_app/lib/screens/verify_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/image_strings.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final txtCtrl  = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: GColors.black,

      appBar: AppBar(
        // backgroundColor: GColors.borderprimary,
        title: Text("Sign Up"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            children: [
              Text("Let's Create Our account",
              style: TextStyle(
                color: GColors.darkergrey,
                fontSize: 20
              ),),
              SizedBox(
                height: GSizes.spaceBtwSections,
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: txtCtrl,
                      decoration: InputDecoration(
                        labelText: "First Name",
                        prefixIcon: Icon(Iconsax.user),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                         
                        )
                      ),        
                    ),
                    
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child:TextField(
                    decoration: InputDecoration(
                      labelText: "Last Name",
                      prefixIcon: Icon(Iconsax.user),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                      )
                    ),
                  ) )
                
                  
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Column(
              children: [
                TextField(
                  controller: txtCtrl,
                  decoration: InputDecoration(
                    labelText: "UserName",
                    prefixIcon: Icon(Iconsax.user),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
                                      ),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  controller: txtCtrl,
                  decoration: InputDecoration(
                    labelText: "E-mail",
                    prefixIcon: Icon(Iconsax.direct),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                    TextField(
                    controller: txtCtrl,
                  decoration: InputDecoration(
                    labelText: "Phone Number",
                    prefixIcon: Icon(Iconsax.call),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
                  ),
                ),
                SizedBox(
                  height: 10,
                ) ,
                 TextField(
                  controller: txtCtrl,
                  decoration: InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Iconsax.direct),
                    suffixIcon: Icon(Iconsax.eye_slash),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
                  ),
                ),
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (Value){}
                    ),
                    SizedBox(
                      width: 10,
                    ),
                   Text.rich(
                    TextSpan(
                      children: [
                      TextSpan(text: " I agree to ",
                      style: TextStyle(color: GColors.dark)
                      ),
                          TextSpan(
                      children: [
                      TextSpan(text: "Privacy Policy ",
                      style: TextStyle(color: GColors.primaryColor,)
                      ), 
                   
                      ]
                  
                ) ,
                         TextSpan(
                      children: [
                      TextSpan(text:"and",
                      style: TextStyle(color: GColors.TextPrimary,)
                      ), 
                   
                      ]
                  
                ) ,
                         TextSpan(
                      children: [
                      TextSpan(text: "Term Of Use ",
                      style: TextStyle(color: GColors.primaryColor,
                      decoration: TextDecoration.underline)
                      ), 

                   
                      ]
                  
                ) 
                   
                      ]
                  
                )
              
                    
                   )
                  ],
                ),
                SizedBox(
                  height: GSizes.spaceBtwSections,
                ),
                SizedBox(
                  width: double.infinity ,child: (
                    ElevatedButton(
                    onPressed: 
                  ()=> Get.to(() => VerifyScreen()), 
                  child: Text("Create Acccount", 
                  style: TextStyle(color: GColors.lightContainer,
                  ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: GColors.primaryColor
                  ),
                  )
                  
                  ),
                  
                  )
                
              ],
              ),
              SizedBox(
                height: GSizes.spaceBtwSections,
              ),
             Row(
              children: [
                Flexible(child: Divider(
                  color: GColors.dark, thickness: 0.5, indent: 60, endIndent: 5,

                )
                ),
                Text("Sign In with"),
                Flexible(child: Divider(
                  color: GColors.dark, thickness: 0.5, endIndent: 60, indent: 5,
                )
                )
              ],
             ),
             SizedBox(
              height: GSizes.defaultSpace,
             ),
               Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: GColors.borderprimary) 
                      ),
                      child: IconButton(onPressed: (){}, 
                      
                      icon: Image(
                      width: GSizes.iconMd,
                      height: GSizes.iconMd,
                      image: AssetImage(GImage.apple))),
                    ),
                    SizedBox(
                      width: GSizes.spaceBtwItems,
                    ),
                      Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: GColors.borderprimary) 
                      ),
                      child: IconButton(onPressed: (){}, 
                      
                      icon: Image(
                      width: GSizes.iconMd,
                      height: GSizes.iconMd,
                      image: AssetImage(GImage.google))),
                    ),
                  ],
                
                )

             
            ],
          ),
          
          ),
          
      ),
    
    );
  }
}