// lib/screens/auth/login_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/auth_screen/widget/custom_text_field.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color scaffoldBg(bool d) => d ? const Color(0xFF121212) : Colors.white;
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFEEEEEE);
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF0F0F0F);
  static Color sub(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFF8A8A8A);
  static Color muted(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFF555555);
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
  static Color accentLt(bool d) =>
      d ? const Color(0xFF8AABFF) : const Color(0xFF5B7FFF);
  static Color divider(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFDDDDDD);
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _authController = Get.find<AuthController>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  bool _isRememberMe = false;

  // ── Animation Controllers ────────────────────────────────
  late AnimationController _logoCtrl;
  late AnimationController _contentCtrl;

  late Animation<double> _logoScale;
  late Animation<double> _logoFade;

  late Animation<double> _titleFade;
  late Animation<Offset> _titleSlide;

  late Animation<double> _field1Fade;
  late Animation<Offset> _field1Slide;

  late Animation<double> _field2Fade;
  late Animation<Offset> _field2Slide;

  late Animation<double> _rememberFade;
  late Animation<double> _btnFade;
  late Animation<Offset> _btnSlide;

  late Animation<double> _socialFade;
  late Animation<Offset> _socialSlide;

  late Animation<double> _bottomFade;

  @override
  void initState() {
    super.initState();

    // Logo controller
    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _logoScale = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
    _logoFade = CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOut);

    // Content controller
    _contentCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _titleFade = _interval(0.0, 0.4);
    _titleSlide = _slideInterval(0.0, 0.4);

    _field1Fade = _interval(0.15, 0.55);
    _field1Slide = _slideInterval(0.15, 0.55);

    _field2Fade = _interval(0.28, 0.68);
    _field2Slide = _slideInterval(0.28, 0.68);

    _rememberFade = _interval(0.40, 0.75);
    _btnFade = _interval(0.50, 0.85);
    _btnSlide = _slideInterval(0.50, 0.85);

    _socialFade = _interval(0.62, 0.90);
    _socialSlide = _slideInterval(0.62, 0.90);

    _bottomFade = _interval(0.75, 1.0);

    // Start animations
    _logoCtrl.forward();
    Future.delayed(const Duration(milliseconds: 250), () {
      if (mounted) _contentCtrl.forward();
    });
  }

  Animation<double> _interval(double begin, double end) => CurvedAnimation(
    parent: _contentCtrl,
    curve: Interval(begin, end, curve: Curves.easeOut),
  );

  Animation<Offset> _slideInterval(double begin, double end) =>
      Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _contentCtrl,
          curve: Interval(begin, end, curve: Curves.easeOut),
        ),
      );

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    _logoCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: _Tok.scaffoldBg(isDark), // 🌟 ពណ៌ Background ទូទៅ
      body: Obx(() {
        return Stack(
          children: [
            // ── Background decoration ──────────────────
            _BackgroundDecor(),

            // ── Main content ───────────────────────────
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 32),

                    // Logo
                    ScaleTransition(
                      scale: _logoScale,
                      child: FadeTransition(
                        opacity: _logoFade,
                        child: _LogoSection(),
                      ),
                    ),

                    const SizedBox(height: 36),

                    // Title
                    FadeTransition(
                      opacity: _titleFade,
                      child: SlideTransition(
                        position: _titleSlide,
                        child: _TitleSection(),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Email field (CustomTextField ត្រូវតែ update isDark រួចហើយ)
                    FadeTransition(
                      opacity: _field1Fade,
                      child: SlideTransition(
                        position: _field1Slide,
                        child: CustomTextField(
                          hintText: 'Email',
                          prefixIcon: AssetIcon.email,
                          controller: emailCtrl,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Password field
                    FadeTransition(
                      opacity: _field2Fade,
                      child: SlideTransition(
                        position: _field2Slide,
                        child: CustomTextField(
                          hintText: 'Password',
                          prefixIcon: AssetIcon.lock,
                          isPassword: true,
                          controller: passwordCtrl,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Remember me
                    FadeTransition(
                      opacity: _rememberFade,
                      child: _buildRememberMe(isDark),
                    ),

                    const SizedBox(height: 28),

                    // Sign In button
                    FadeTransition(
                      opacity: _btnFade,
                      child: SlideTransition(
                        position: _btnSlide,
                        child: _SignInButton(
                          onTap: () => _authController.loginLocal(
                            email: emailCtrl.text.trim(),
                            password: passwordCtrl.text.trim(),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Divider
                    FadeTransition(opacity: _socialFade, child: _OrDivider()),

                    const SizedBox(height: 24),

                    // Social buttons
                    FadeTransition(
                      opacity: _socialFade,
                      child: SlideTransition(
                        position: _socialSlide,
                        child: _SocialRow(authController: _authController),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Sign up row
                    FadeTransition(opacity: _bottomFade, child: _SignUpRow()),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // ── Loading overlay ────────────────────────
            if (_authController.isLoading.value) _LoadingOverlay(),
          ],
        );
      }),
    );
  }

  Widget _buildRememberMe(bool isDark) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => setState(() => _isRememberMe = !_isRememberMe),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: _isRememberMe ? _Tok.accent(isDark) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: _isRememberMe
                    ? _Tok.accent(isDark)
                    : _Tok.sub(isDark), // 🌟 ពណ៌គែមពេលមិនទាន់គ្រីស
                width: 1.8,
              ),
            ),
            child: _isRememberMe
                ? const Icon(Icons.check_rounded, size: 14, color: Colors.white)
                : null,
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () => setState(() => _isRememberMe = !_isRememberMe),
          child: Text(
            'Remember Me',
            style: TextStyle(
              fontSize: 14,
              color: _Tok.muted(isDark), // 🌟 ពណ៌អក្សរ
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {},
          child: Text(
            'Forgot Password?',
            style: TextStyle(
              fontSize: 14,
              color: _Tok.accent(isDark), // 🌟 ពណ៌ខៀវ
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Background Decoration ──────────────────────────────────────
class _BackgroundDecor extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final blobColor = _Tok.accent(
      isDark,
    ).withOpacity(isDark ? 0.03 : 0.06); // កាត់បន្ថយពន្លឺ Blob បន្តិចពេល Dark

    return Stack(
      children: [
        // Top-right blob
        Positioned(
          top: -60,
          right: -60,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(shape: BoxShape.circle, color: blobColor),
          ),
        ),
        // Bottom-left blob
        Positioned(
          bottom: -40,
          left: -50,
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(shape: BoxShape.circle, color: blobColor),
          ),
        ),
      ],
    );
  }
}

// ── Logo Section ───────────────────────────────────────────────
class _LogoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              colors: isDark
                  ? [
                      const Color(0xFF2C2C2C),
                      const Color(0xFF1E1E1E),
                    ] // 🌟 Gradient សម្រាប់ Dark Mode
                  : [
                      const Color.fromARGB(255, 232, 233, 236),
                      const Color.fromARGB(255, 255, 255, 255),
                    ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: _Tok.accent(isDark).withOpacity(isDark ? 0.15 : 0.35),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Image.asset(AssetIcon.logo, fit: BoxFit.contain),
          ),
        ),
      ],
    );
  }
}

// ── Title Section ──────────────────────────────────────────────
class _TitleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Text(
          'Welcome Back 👋',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើង
            letterSpacing: -0.6,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Sign in to continue your journey',
          style: TextStyle(
            fontSize: 14,
            color: _Tok.sub(isDark), // 🌟 ពណ៌ Subtitle
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

// ── Sign In Button ─────────────────────────────────────────────
class _SignInButton extends StatefulWidget {
  final VoidCallback onTap;
  const _SignInButton({required this.onTap});

  @override
  State<_SignInButton> createState() => _SignInButtonState();
}

class _SignInButtonState extends State<_SignInButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.04,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(_pressCtrl);
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp: (_) {
        _pressCtrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _pressCtrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                _Tok.accent(isDark),
                _Tok.accentLt(isDark),
              ], // 🌟 ពណ៌ Gradient
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _Tok.accent(isDark).withOpacity(
                  isDark ? 0.25 : 0.38,
                ), // ដំឡើងស្រមោលបន្តិចពេល Dark
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'Sign In',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white, // រក្សាពណ៌ស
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  _Tok.divider(isDark),
                ], // 🌟 ពណ៌បន្ទាត់
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Or continue with',
            style: TextStyle(
              fontSize: 14,
              color: _Tok.sub(isDark), // 🌟 ពណ៌អក្សរ
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _Tok.divider(isDark),
                  Colors.transparent,
                ], // 🌟 ពណ៌បន្ទាត់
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: _Tok.surface(isDark), // 🌟 ពណ៌ផ្ទៃ
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _Tok.border(isDark),
              width: 1.2,
            ), // 🌟 ពណ៌គែម
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.25 : 0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                widget.icon,
                height: 24,
                width: 24,
                // បើសិន Icon ផ្លែប៉ោមពណ៌ខ្មៅ ហើយអ្នកចង់អោយប្រែពណ៌ពេល Dark Mode អាចប្រើកូដខាងក្រោម:
                // color: isDark && widget.label == 'Apple' ? Colors.white : null,
              ),
              const SizedBox(height: 5),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: _Tok.ink(isDark), // 🌟 ពណ៌អក្សរប្រែប្រួលតាម Theme
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Sign Up Row ────────────────────────────────────────────────
class _SignUpRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account?",
          style: TextStyle(
            fontSize: 14,
            color: _Tok.sub(isDark),
          ), // 🌟 ពណ៌អក្សរ
        ),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.RegisterScreen),
          child: Text(
            '  Sign Up',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: _Tok.accent(isDark), // 🌟 ពណ៌ខៀវ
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: Colors.black.withOpacity(
        isDark ? 0.5 : 0.25,
      ), // 🌟 ងងឹតជាងមុនបន្តិចពេល Dark
      child: Center(
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: _Tok.surface(isDark), // 🌟 ផ្ទៃ Loading Card
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.4 : 0.12),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: CircularProgressIndicator(
              color: _Tok.accent(isDark), // 🌟 ពណ៌ Loading Indicator
              strokeWidth: 2.5,
            ),
          ),
        ),
      ),
    );
  }
}
