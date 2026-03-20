import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/auth_screen/widget/custom_text_field.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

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
    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _logoScale = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
    _logoFade = CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOut);

    _contentCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _titleFade = _iv(0.00, 0.40);
    _titleSlide = _sv(0.00, 0.40);
    _field1Fade = _iv(0.15, 0.55);
    _field1Slide = _sv(0.15, 0.55);
    _field2Fade = _iv(0.28, 0.68);
    _field2Slide = _sv(0.28, 0.68);
    _rememberFade = _iv(0.40, 0.75);
    _btnFade = _iv(0.50, 0.85);
    _btnSlide = _sv(0.50, 0.85);
    _socialFade = _iv(0.62, 0.90);
    _socialSlide = _sv(0.62, 0.90);
    _bottomFade = _iv(0.75, 1.00);

    _logoCtrl.forward();
    Future.delayed(const Duration(milliseconds: 250), () {
      if (mounted) _contentCtrl.forward();
    });
  }

  Animation<double> _iv(double b, double e) => CurvedAnimation(
    parent: _contentCtrl,
    curve: Interval(b, e, curve: Curves.easeOut),
  );

  Animation<Offset> _sv(double b, double e) =>
      Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _contentCtrl,
          curve: Interval(b, e, curve: Curves.easeOut),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: isDark ? const Color(0xFF0F1014) : Colors.white,
      body: Stack(
        children: [
          _BackgroundDecor(isDark: isDark),
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 32),

                  ScaleTransition(
                    scale: _logoScale,
                    child: FadeTransition(
                      opacity: _logoFade,
                      child: const _LogoSection(),
                    ),
                  ),

                  const SizedBox(height: 36),

                  FadeTransition(
                    opacity: _titleFade,
                    child: SlideTransition(
                      position: _titleSlide,
                      child: _TitleSection(isDark: isDark),
                    ),
                  ),

                  const SizedBox(height: 28),

                  FadeTransition(
                    opacity: _field1Fade,
                    child: SlideTransition(
                      position: _field1Slide,
                      child: CustomTextField(
                        hintText: 'login_email_hint'.tr, // ✅ Localized
                        prefixIcon: AssetIcon.email,
                        controller: emailCtrl,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  FadeTransition(
                    opacity: _field2Fade,
                    child: SlideTransition(
                      position: _field2Slide,
                      child: CustomTextField(
                        hintText: 'login_password_hint'.tr, // ✅ Localized
                        prefixIcon: AssetIcon.lock,
                        isPassword: true,
                        controller: passwordCtrl,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  FadeTransition(
                    opacity: _rememberFade,
                    child: _buildRememberMe(isDark),
                  ),

                  const SizedBox(height: 28),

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

                  FadeTransition(
                    opacity: _socialFade,
                    child: _OrDivider(isDark: isDark),
                  ),

                  const SizedBox(height: 24),

                  FadeTransition(
                    opacity: _socialFade,
                    child: SlideTransition(
                      position: _socialSlide,
                      child: _SocialRow(
                        isDark: isDark,
                        authController: _authController,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  FadeTransition(
                    opacity: _bottomFade,
                    child: _SignUpRow(isDark: isDark),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          Obx(
            () => _authController.isLoading.value
                ? const _LoadingOverlay()
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildRememberMe(bool isDark) {
    final textColor = isDark
        ? const Color(0xFF8B93B0)
        : const Color(0xFF555555);
    final borderColor = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFCCCCCC);

    return Row(
      children: [
        GestureDetector(
          onTap: () => setState(() => _isRememberMe = !_isRememberMe),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: _isRememberMe
                  ? const Color(0xFF2E5BFF)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: _isRememberMe ? const Color(0xFF2E5BFF) : borderColor,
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
            'login_remember_me'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 14,
              color: textColor,
              fontWeight: FontWeight.w500,
              height: 1.4, // Typography fix
            ),
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {}, // TODO: Navigate to Forgot Password Screen
          child: Text(
            'login_forgot_password'.tr, // ✅ Localized
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF2E5BFF),
              fontWeight: FontWeight.w600,
              height: 1.4, // Typography fix
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Sub-widgets ──────────────────────────────────

class _BackgroundDecor extends StatelessWidget {
  final bool isDark;
  const _BackgroundDecor({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final op = isDark ? 0.08 : 0.06;
    return Stack(
      children: [
        Positioned(
          top: -60,
          right: -60,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF2E5BFF).withOpacity(op),
            ),
          ),
        ),
        Positioned(
          bottom: -40,
          left: -50,
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF2E5BFF).withOpacity(op - 0.01),
            ),
          ),
        ),
      ],
    );
  }
}

class _LogoSection extends StatelessWidget {
  const _LogoSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color.fromARGB(255, 232, 233, 236), Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E5BFF).withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Image.asset(AssetIcon.logo, fit: BoxFit.contain),
      ),
    );
  }
}

class _TitleSection extends StatelessWidget {
  final bool isDark;
  const _TitleSection({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'login_welcome_back'.tr, // ✅ Localized
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            height: 1.3, // Typography fix
            letterSpacing: -0.6,
            color: isDark ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'login_subtitle'.tr, // ✅ Localized
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.4, // Typography fix
            color: isDark ? const Color(0xFF8B93B0) : const Color(0xFF8A8A8A),
          ),
        ),
      ],
    );
  }
}

class _SignInButton extends StatefulWidget {
  final VoidCallback onTap;
  const _SignInButton({required this.onTap});

  @override
  State<_SignInButton> createState() => _SignInButtonState();
}

class _SignInButtonState extends State<_SignInButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _p;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _p = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.04,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(_p);
  }

  @override
  void dispose() {
    _p.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _p.forward(),
      onTapUp: (_) {
        _p.reverse();
        widget.onTap();
      },
      onTapCancel: () => _p.reverse(),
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
          child: Center(
            child: Text(
              'login_btn'.tr, // ✅ Localized
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.4, // Typography fix
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  final bool isDark;
  const _OrDivider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final line = isDark ? const Color(0xFF252836) : const Color(0xFFDDDDDD);
    final text = isDark ? const Color(0xFF5A6285) : const Color(0xFFAAAAAA);
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.transparent, line]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'login_or_continue_with'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 14,
              color: text,
              fontWeight: FontWeight.w500,
              height: 1.4, // Typography fix
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [line, Colors.transparent]),
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialRow extends StatelessWidget {
  final bool isDark;
  final dynamic authController;
  const _SocialRow({required this.isDark, required this.authController});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SocialButton(
          icon: AssetIcon.facebook,
          label: 'social_facebook'.tr, // ✅ Localized
          onTap: () {},
          isDark: isDark,
        ),
        const SizedBox(width: 12),
        _SocialButton(
          icon: AssetIcon.google,
          label: 'social_google'.tr, // ✅ Localized
          onTap: () => authController.loginWithGoogle(),
          isDark: isDark,
        ),
        const SizedBox(width: 12),
        _SocialButton(
          icon: AssetIcon.apple,
          label: 'social_apple'.tr, // ✅ Localized
          onTap: () {},
          isDark: isDark,
        ),
      ],
    );
  }
}

class _SocialButton extends StatefulWidget {
  final String icon, label;
  final VoidCallback onTap;
  final bool isDark;
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isDark,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.05,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.95).animate(_c);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.isDark;
    return GestureDetector(
      onTapDown: (_) => _c.forward(),
      onTapUp: (_) {
        _c.reverse();
        widget.onTap();
      },
      onTapCancel: () => _c.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: 90,
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: d ? const Color(0xFF16181E) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: d ? const Color(0xFF252836) : const Color(0xFFEEEEEE),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(d ? 0.3 : 0.05),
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
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: d ? const Color(0xFF8B93B0) : const Color(0xFF555555),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignUpRow extends StatelessWidget {
  final bool isDark;
  const _SignUpRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'login_no_account'.tr, // ✅ Localized
          style: TextStyle(
            fontSize: 14,
            height: 1.4, // Typography fix
            color: isDark ? const Color(0xFF8B93B0) : const Color(0xFF8A8A8A),
          ),
        ),
        const SizedBox(
          width: 6,
        ), // Replaced hardcoded spaces with proper padding
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.RegisterScreen),
          child: Text(
            'login_sign_up'.tr, // ✅ Localized
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              height: 1.4, // Typography fix
              color: Color(0xFF2E5BFF),
            ),
          ),
        ),
      ],
    );
  }
}

class _LoadingOverlay extends StatelessWidget {
  const _LoadingOverlay();

  @override
  Widget build(BuildContext context) {
    final d = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: Colors.black.withOpacity(d ? 0.5 : 0.25),
      child: Center(
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: d ? const Color(0xFF16181E) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(d ? 0.4 : 0.12),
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
