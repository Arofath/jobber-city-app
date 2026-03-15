// lib/screens/auth/register_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/helper/validator_helper.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/auth_screen/widget/custom_text_field.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with TickerProviderStateMixin {
  final formKey = GlobalKey<FormState>();
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();
  bool _isAgree = false;

  final AuthController _authController = Get.find<AuthController>();

  // ── Animation Controllers ─────────────────────────────────
  late AnimationController _headerCtrl;
  late AnimationController _formCtrl;

  late Animation<double> _logoScale;
  late Animation<double> _logoFade;

  late Animation<double> _titleFade;
  late Animation<Offset> _titleSlide;

  // Per-field animations (5 fields)
  final List<Animation<double>> _fieldFades = [];
  final List<Animation<Offset>> _fieldSlides = [];

  late Animation<double> _agreeFade;
  late Animation<double> _btnFade;
  late Animation<Offset> _btnSlide;
  late Animation<double> _socialFade;
  late Animation<Offset> _socialSlide;
  late Animation<double> _bottomFade;

  @override
  void initState() {
    super.initState();

    // Header (logo)
    _headerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );
    _logoScale = Tween<double>(
      begin: 0.55,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _headerCtrl, curve: Curves.elasticOut));
    _logoFade = CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOut);

    // Form content — staggered
    _formCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _titleFade = _interval(0.00, 0.30);
    _titleSlide = _slideInterval(0.00, 0.30);

    // 5 fields staggered
    const fieldCount = 5;
    for (int i = 0; i < fieldCount; i++) {
      final start = 0.12 + i * 0.10;
      final end = (start + 0.28).clamp(0.0, 1.0);
      _fieldFades.add(_interval(start, end));
      _fieldSlides.add(_slideInterval(start, end));
    }

    _agreeFade = _interval(0.62, 0.82);
    _btnFade = _interval(0.68, 0.88);
    _btnSlide = _slideInterval(0.68, 0.88);
    _socialFade = _interval(0.76, 0.93);
    _socialSlide = _slideInterval(0.76, 0.93);
    _bottomFade = _interval(0.85, 1.00);

    // Fire
    _headerCtrl.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _formCtrl.forward();
    });
  }

  Animation<double> _interval(double begin, double end) => CurvedAnimation(
    parent: _formCtrl,
    curve: Interval(begin, end, curve: Curves.easeOut),
  );

  Animation<Offset> _slideInterval(double begin, double end) =>
      Tween<Offset>(begin: const Offset(0, 0.28), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _formCtrl,
          curve: Interval(begin, end, curve: Curves.easeOut),
        ),
      );

  @override
  void dispose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    _headerCtrl.dispose();
    _formCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_isAgree) {
      Get.snackbar(
        'Terms Required',
        'Please agree to the Terms & Privacy Policy.',
        backgroundColor: const Color(0xFFFFEBEE),
        colorText: const Color(0xFFE53935),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 14,
      );
      return;
    }
    if (formKey.currentState!.validate()) {
      _authController.registerLocal(
        fName: firstNameCtrl.text.trim(),
        lName: lastNameCtrl.text.trim(),
        email: emailCtrl.text.trim(),
        password: passwordCtrl.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: Obx(() {
        return Stack(
          children: [
            _BackgroundDecor(),
            SafeArea(
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),

                      // ── Logo ─────────────────────────
                      ScaleTransition(
                        scale: _logoScale,
                        child: FadeTransition(
                          opacity: _logoFade,
                          child: _LogoWidget(),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── Title ─────────────────────────
                      FadeTransition(
                        opacity: _titleFade,
                        child: SlideTransition(
                          position: _titleSlide,
                          child: _TitleWidget(),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── Name row ──────────────────────
                      FadeTransition(
                        opacity: _fieldFades[0],
                        child: SlideTransition(
                          position: _fieldSlides[0],
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  hintText: 'First Name',
                                  prefixIcon: AssetIcon.user,
                                  controller: firstNameCtrl,
                                  validator: ValidatorHelper.validateName,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: CustomTextField(
                                  hintText: 'Last Name',
                                  prefixIcon: AssetIcon.user,
                                  controller: lastNameCtrl,
                                  validator: ValidatorHelper.validateName,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // ── Email ─────────────────────────
                      FadeTransition(
                        opacity: _fieldFades[1],
                        child: SlideTransition(
                          position: _fieldSlides[1],
                          child: CustomTextField(
                            hintText: 'Email Address',
                            prefixIcon: AssetIcon.email,
                            controller: emailCtrl,
                            validator: ValidatorHelper.validateEmail,
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // ── Password ──────────────────────
                      FadeTransition(
                        opacity: _fieldFades[2],
                        child: SlideTransition(
                          position: _fieldSlides[2],
                          child: CustomTextField(
                            hintText: 'Password',
                            prefixIcon: AssetIcon.lock,
                            isPassword: true,
                            controller: passwordCtrl,
                            validator: ValidatorHelper.validatePassword,
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // ── Confirm Password ──────────────
                      FadeTransition(
                        opacity: _fieldFades[3],
                        child: SlideTransition(
                          position: _fieldSlides[3],
                          child: CustomTextField(
                            hintText: 'Confirm Password',
                            prefixIcon: AssetIcon.lock,
                            isPassword: true,
                            controller: confirmPasswordCtrl,
                            validator: (v) =>
                                ValidatorHelper.validateConfirmPassword(
                                  v,
                                  passwordCtrl.text,
                                ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ── Password strength hint ────────
                      FadeTransition(
                        opacity: _fieldFades[4],
                        child: SlideTransition(
                          position: _fieldSlides[4],
                          child: _PasswordStrengthHint(
                            controller: passwordCtrl,
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ── Agree checkbox ────────────────
                      FadeTransition(
                        opacity: _agreeFade,
                        child: _AgreeRow(
                          value: _isAgree,
                          onChanged: (v) => setState(() => _isAgree = v),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── Sign Up button ────────────────
                      FadeTransition(
                        opacity: _btnFade,
                        child: SlideTransition(
                          position: _btnSlide,
                          child: _SignUpButton(onTap: _submit),
                        ),
                      ),

                      const SizedBox(height: 26),

                      // ── Divider ───────────────────────
                      FadeTransition(opacity: _socialFade, child: _OrDivider()),

                      const SizedBox(height: 22),

                      // ── Social ────────────────────────
                      FadeTransition(
                        opacity: _socialFade,
                        child: SlideTransition(
                          position: _socialSlide,
                          child: _SocialRow(authController: _authController),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── Sign in row ───────────────────
                      FadeTransition(opacity: _bottomFade, child: _SignInRow()),

                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ),

            // ── Loading ───────────────────────────────
            if (_authController.isLoading.value) _LoadingOverlay(),
          ],
        );
      }),
    );
  }
}

// ── Background decor ───────────────────────────────────────────
class _BackgroundDecor extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -70,
          right: -50,
          child: Container(
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF2E5BFF).withOpacity(0.055),
            ),
          ),
        ),
        Positioned(
          bottom: -50,
          left: -40,
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF2E5BFF).withOpacity(0.045),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Logo ───────────────────────────────────────────────────────
class _LogoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 95,
      height: 95,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 232, 233, 236),
            Color.fromARGB(255, 255, 255, 255),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E5BFF).withOpacity(0.38),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Image.asset(AssetIcon.logo, fit: BoxFit.contain),
      ),
    );
  }
}

// ── Title ──────────────────────────────────────────────────────
class _TitleWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Create Account ✨',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F0F0F),
            letterSpacing: -0.6,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Fill in your details to get started',
          style: TextStyle(
            fontSize: 14,
            color: const Color(0xFF8A8A8A),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

// ── Password Strength Hint ─────────────────────────────────────
class _PasswordStrengthHint extends StatefulWidget {
  final TextEditingController controller;
  const _PasswordStrengthHint({required this.controller});

  @override
  State<_PasswordStrengthHint> createState() => _PasswordStrengthHintState();
}

class _PasswordStrengthHintState extends State<_PasswordStrengthHint> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() => setState(() {}));
  }

  int get _strength {
    final p = widget.controller.text;
    if (p.isEmpty) return 0;
    int s = 0;
    if (p.length >= 8) s++;
    if (p.contains(RegExp(r'[A-Z]'))) s++;
    if (p.contains(RegExp(r'[0-9]'))) s++;
    if (p.contains(RegExp(r'[!@#\$&*~]'))) s++;
    return s;
  }

  Color get _color {
    switch (_strength) {
      case 1:
        return const Color(0xFFE53935);
      case 2:
        return const Color(0xFFFFA000);
      case 3:
        return const Color(0xFF43A047);
      case 4:
        return const Color(0xFF2E5BFF);
      default:
        return const Color(0xFFEEEEEE);
    }
  }

  String get _label {
    switch (_strength) {
      case 1:
        return 'Weak';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      case 4:
        return 'Strong';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.controller.text.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(4, (i) {
            final filled = i < _strength;
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 4,
                margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
                decoration: BoxDecoration(
                  color: filled ? _color : const Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          }),
        ),
        if (_label.isNotEmpty) ...[
          const SizedBox(height: 5),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              'Password strength: $_label',
              key: ValueKey(_label),
              style: TextStyle(
                fontSize: 11,
                color: _color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ── Agree Row ──────────────────────────────────────────────────
class _AgreeRow extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const _AgreeRow({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: value ? const Color(0xFF2E5BFF) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: value
                    ? const Color(0xFF2E5BFF)
                    : const Color(0xFFCCCCCC),
                width: 1.8,
              ),
            ),
            child: value
                ? const Icon(Icons.check_rounded, size: 14, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF555555),
                  height: 1.4,
                ),
                children: [
                  TextSpan(text: 'I agree to the '),
                  TextSpan(
                    text: 'Terms of Service',
                    style: TextStyle(
                      color: Color(0xFF2E5BFF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                      color: Color(0xFF2E5BFF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Sign Up Button ─────────────────────────────────────────────
class _SignUpButton extends StatefulWidget {
  final VoidCallback onTap;
  const _SignUpButton({required this.onTap});

  @override
  State<_SignUpButton> createState() => _SignUpButtonState();
}

class _SignUpButtonState extends State<_SignUpButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.04,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2E5BFF).withOpacity(0.38),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'Create Account',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Or Divider ─────────────────────────────────────────────────
class _OrDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Color(0xFFDDDDDD)],
              ),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Or continue with',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFFAAAAAA),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFDDDDDD), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Social Row ─────────────────────────────────────────────────
class _SocialRow extends StatelessWidget {
  final dynamic authController;
  const _SocialRow({required this.authController});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SocialButton(
          icon: AssetIcon.facebook,
          label: 'Facebook',
          onTap: () {},
        ),
        const SizedBox(width: 12),
        _SocialButton(
          icon: AssetIcon.google,
          label: 'Google',
          onTap: () => authController.loginWithGoogle(),
        ),
        const SizedBox(width: 12),
        _SocialButton(icon: AssetIcon.apple, label: 'Apple', onTap: () {}),
      ],
    );
  }
}

class _SocialButton extends StatefulWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.05,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.95).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: 90,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFEEEEEE), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(widget.icon, height: 24, width: 24),
              const SizedBox(height: 5),
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF555555),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Sign In Row ────────────────────────────────────────────────
class _SignInRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Already have an account?',
          style: TextStyle(fontSize: 14, color: Color(0xFF8A8A8A)),
        ),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.LoginScreen),
          child: const Text(
            '  Sign In',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2E5BFF),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Loading Overlay ────────────────────────────────────────────
class _LoadingOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.25),
      child: Center(
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: Color(0xFF2E5BFF),
              strokeWidth: 2.5,
            ),
          ),
        ),
      ),
    );
  }
}
