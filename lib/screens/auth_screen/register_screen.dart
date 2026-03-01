import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/helper/validator_helper.dart';
import 'package:jobber_city_app/screens/auth_screen/widget/custom_text_field.dart';
import 'package:jobber_city_app/utils/fonts/app_text_style.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

import '../../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  final AuthController _authController = Get.find<AuthController>();

  bool _isRememberMe = false;

  @override
  void dispose() {
    // កុំភ្លេច dispose controllers ដើម្បីការពារ memory leak
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Obx(() {
        return Stack(
          children: [
            Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(AssetIcon.logo, height: 200, width: 200),
                    const Text(
                      "Create New Account",
                      style: TextStyle(
                        fontSize: AppTextStyles.sizeDisplay,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "First Name",
                      prefixIcon: AssetIcon.user,
                      controller: firstNameCtrl,
                      validator: ValidatorHelper.validateName,
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "Last Name",
                      prefixIcon: AssetIcon.user,
                      controller: lastNameCtrl,
                      validator: ValidatorHelper.validateName,
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "Email",
                      prefixIcon: AssetIcon.email,
                      controller: emailCtrl,
                      validator: ValidatorHelper.validateEmail,
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "Password",
                      prefixIcon: AssetIcon.lock,
                      isPassword: true,
                      controller: passwordCtrl,
                      validator: ValidatorHelper.validatePassword,
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "Confirm Password",
                      prefixIcon: AssetIcon.lock,
                      isPassword: true,
                      controller: confirmPasswordCtrl,
                      validator: (value) =>
                          ValidatorHelper.validateConfirmPassword(
                            value,
                            passwordCtrl.text,
                          ),
                    ),
                    const SizedBox(height: 15),
                    _buildRememberMe(),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        minimumSize: const Size(double.infinity, 52),
                      ),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          _authController.registerLocal(
                            fName: firstNameCtrl.text,
                            lName: lastNameCtrl.text,
                            email: emailCtrl.text,
                            password: passwordCtrl.text,
                          );
                        }
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: AppColors.textSecondary.withValues(
                              alpha: 0.4,
                            ),
                            thickness: 1,
                          ),
                        ),
                        const Text("  Or Continue With  "),
                        Expanded(
                          child: Divider(
                            color: AppColors.textSecondary.withValues(
                              alpha: 0.4,
                            ),
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSocialMedia(AssetIcon.facebook),
                        InkWell(
                          onTap: () {
                            _authController.loginWithGoogle();
                          },
                          child: _buildSocialMedia(AssetIcon.google),
                        ),
                        _buildSocialMedia(AssetIcon.apple),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Have an account?"),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(AppRoutes.LoginScreen);
                          },
                          child: const Text(
                            "Sign In",
                            style: TextStyle(color: AppColors.primaryColor),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (_authController.isLoading.value)
              Container(
                color: Colors.black26,
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        );
      }),
    );
  }

  Container _buildSocialMedia(String socialMedia) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          width: 1,
          color: AppColors.textSecondary.withValues(alpha: 0.4),
        ),
      ),
      child: Image.asset(socialMedia, height: 35, width: 35),
    );
  }

  Row _buildRememberMe() {
    return Row(
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: Checkbox(
            value: _isRememberMe,
            activeColor: AppColors.primaryColor, // ពណ៌ពេលចុចរួច
            onChanged: (bool? value) {
              setState(() {
                _isRememberMe = value ?? false;
              });
            },
            side: BorderSide(color: AppColors.primaryColor, width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () {
            setState(() {
              _isRememberMe = !_isRememberMe;
            });
          },
          child: const Text(
            "Remember Me",
            style: TextStyle(color: Colors.black),
          ),
        ),
      ],
    );
  }
}
