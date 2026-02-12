import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:jobber_city_app/lib/screens/Account_setup/account.dart';
import 'package:jobber_city_app/lib/screens/forgetpw_screen.dart';
import 'package:jobber_city_app/lib/screens/signup_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/image_strings.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final txtCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: GColors.black,
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            //Logo
            Column(
              children: [
                Image(image: AssetImage(GImage.jbc), width: 300, height: 300),
              ],
            ),
            Text(
              " Welcome to Login !",
              style: TextStyle(
                color: GColors.dark,
                fontSize: 20,
                // fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 10),
            Form(
              child: Column(
                children: [
                  TextFormField(
                    controller: txtCtrl,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.direct_right),
                      labelText: "Email : ",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: GColors.borderprimary),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),

                  /// Password
                  TextFormField(
                    controller: txtCtrl,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.password_check),
                      labelText: "password : ",
                      suffixIcon: Icon(Iconsax.eye_slash),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: GColors.borderprimary),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: GSizes.spaceBtwInputField / 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          //Remember Me
                          Checkbox(value: true, onChanged: (value) {}),
                          Text("Remember Me"),
                        ],
                      ),
                      TextButton(
                        onPressed: () => Get.to(() => ForgetpwScreen()),
                        child: Text("Forget Password?"),
                      ),
                    ],
                  ),
                  SizedBox(height: GSizes.spaceBtwSections),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () => Get.to(() => Account()),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: GColors.borderprimary,
                      ),
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: GColors.lightContainer,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Divider(
                    color: GColors.borderprimary,
                    thickness: 0.5,
                    endIndent: 5,
                    indent: 60,
                  ),
                ),
                Text("or Sign in With"),
                Flexible(
                  child: Divider(
                    color: GColors.borderprimary,
                    thickness: 0.5,
                    indent: 5,
                    endIndent: 60,
                  ),
                ),
              ],
            ),
            SizedBox(height: GSizes.defaultSpace),
            Column(
              children: [
                Container(
                  width: double.infinity,
                  // height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: GColors.accent,
                    border: Border.all(color: GColors.borderprimary),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Image(
                          width: GSizes.iconMd,
                          height: GSizes.iconMd,
                          image: AssetImage(GImage.apple),
                        ),
                      ),
                      Text("Login with Apple"),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: GColors.borderprimary),
                color: GColors.accent,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Image(
                      width: GSizes.iconMd,
                      height: GSizes.iconMd,
                      image: AssetImage(GImage.google),
                    ),
                  ),
                  Text("Login with Google"),
                ],
              ),
            ),
            SizedBox(height: GSizes.defaultSpace),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: TextStyle(color: GColors.TextPrimary),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(() => SignupScreen());
                  },
                  child: Text(
                    " Register",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: GColors.TextPrimary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
