import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/auth_screen/widget/custom_text_field.dart';
import 'package:jobber_city_app/utils/fonts/app_text_style.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _authController = Get.find<AuthController>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  bool _isRememberMe = false;

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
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
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(AssetIcon.logo, height: 250, width: 250),
                    const Text(
                      "Login To Your Account",
                      style: TextStyle(
                        fontSize: AppTextStyles.sizeDisplay,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      hintText: "Email",
                      prefixIcon: AssetIcon.email,
                      controller: emailCtrl,
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      hintText: "Password",
                      prefixIcon: AssetIcon.lock,
                      isPassword: true,
                      controller: passwordCtrl,
                    ),
                    const SizedBox(height: 20),
                    _buildRememberMe(),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        minimumSize: const Size(double.infinity, 52),
                      ),
                      onPressed: () {
                        _authController.loginLocal(
                          email: emailCtrl.text.trim(),
                          password: passwordCtrl.text.trim(),
                        );
                      },
                      child: const Text(
                        "Sign In",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 20),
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
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSocialMedia(AssetIcon.facebook),
                        GestureDetector(
                          onTap: () {
                            _authController.loginWithGoogle();
                          },
                          child: _buildSocialMedia(AssetIcon.google),
                        ),
                        _buildSocialMedia(AssetIcon.apple),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account?"),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(AppRoutes.RegisterScreen);
                          },
                          child: const Text(
                            "Sign Up",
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
              const Center(child: CircularProgressIndicator()),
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
        const Spacer(),
        GestureDetector(
          onTap: () {},
          child: const Text(
            "Forgot Password?",
            style: TextStyle(color: AppColors.primaryColor),
          ),
        ),
      ],
    );
  }
}
