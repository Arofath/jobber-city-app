// lib/screens/splash_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // ── Controllers ────────────────────────────────────────────
  late AnimationController _bgCtrl;
  late AnimationController _logoCtrl;
  late AnimationController _taglineCtrl;
  late AnimationController _loaderCtrl;
  late AnimationController _shimmerCtrl;

  // ── Bg blob animations ─────────────────────────────────────
  late Animation<double> _blob1Scale;
  late Animation<double> _blob2Scale;
  late Animation<Offset> _blob1Pos;
  late Animation<Offset> _blob2Pos;

  // ── Logo ───────────────────────────────────────────────────
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<double> _glowOpacity;

  // ── Tagline ────────────────────────────────────────────────
  late Animation<double> _taglineFade;
  late Animation<Offset> _taglineSlide;
  late Animation<double> _subtitleFade;

  // ── Loader bar ─────────────────────────────────────────────
  late Animation<double> _loaderFade;
  late Animation<double> _loaderProgress;

  // ── Shimmer ────────────────────────────────────────────────
  late Animation<double> _shimmer;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startSequence();
  }

  void _setupAnimations() {
    // Background blobs — slow drift
    _bgCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _blob1Scale = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _bgCtrl, curve: Curves.easeOut));
    _blob2Scale = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: _bgCtrl,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
      ),
    );
    _blob1Pos = Tween<Offset>(
      begin: const Offset(0.08, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _bgCtrl, curve: Curves.easeOut));
    _blob2Pos =
        Tween<Offset>(
          begin: const Offset(-0.08, -0.08),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _bgCtrl,
            curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
          ),
        );

    // Logo — elastic pop
    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _logoScale = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoCtrl,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );
    _glowOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoCtrl,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
      ),
    );

    // Tagline
    _taglineCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _taglineFade = CurvedAnimation(
      parent: _taglineCtrl,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    );
    _taglineSlide = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _taglineCtrl,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
          ),
        );
    _subtitleFade = CurvedAnimation(
      parent: _taglineCtrl,
      curve: const Interval(0.35, 1.0, curve: Curves.easeOut),
    );

    // Loader bar
    _loaderCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _loaderFade = CurvedAnimation(
      parent: _loaderCtrl,
      curve: const Interval(0.0, 0.2, curve: Curves.easeOut),
    );
    _loaderProgress = CurvedAnimation(
      parent: _loaderCtrl,
      curve: const Interval(0.1, 1.0, curve: Curves.easeInOut),
    );

    // Shimmer sweep
    _shimmerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    _shimmer = _shimmerCtrl;
  }

  Future<void> _startSequence() async {
    // Blobs drift in immediately
    _bgCtrl.forward();

    // Logo pops in after 200ms
    await Future.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;
    _logoCtrl.forward();

    // Tagline slides up after logo lands
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    _taglineCtrl.forward();

    // Loader appears and fills
    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    _loaderCtrl.forward();

    // Navigate after loader completes
    await Future.delayed(const Duration(milliseconds: 2000));
    if (!mounted) return;
    Get.find<AuthController>().checkUserStatus();
  }

  @override
  void dispose() {
    _bgCtrl.dispose();
    _logoCtrl.dispose();
    _taglineCtrl.dispose();
    _loaderCtrl.dispose();
    _shimmerCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDark =
        Theme.of(context).brightness == Brightness.dark; // 🌟 ឆែក Dark Mode

    return Scaffold(
      backgroundColor: Theme.of(
        context,
      ).scaffoldBackgroundColor, // 🌟 ប្រើប្រាស់ពណ៌ពី Theme
      body: Stack(
        children: [
          // ── Background blobs ─────────────────────────
          _buildBlobs(size, isDark),

          // ── Main content ─────────────────────────────
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 3),

                // Logo
                _buildLogo(isDark),

                const Spacer(
                  flex: 2,
                ), // 🌟 បន្ថែម Spacer ដើម្បីរុញ Logo ឱ្យនៅកណ្តាលបន្តិច
                // App name + tagline
                _buildTagline(isDark),

                const Spacer(flex: 4),

                // Loader bar + status
                _buildLoader(size, isDark),

                const SizedBox(height: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Background Blobs ────────────────────────────────────────
  Widget _buildBlobs(Size size, bool isDark) {
    return Stack(
      children: [
        // Top-right blob
        AnimatedBuilder(
          animation: _bgCtrl,
          builder: (_, _) => Positioned(
            top: -size.width * 0.25 + _blob1Pos.value.dy * 60,
            right: -size.width * 0.20 + _blob1Pos.value.dx * 60,
            child: Transform.scale(
              scale: _blob1Scale.value,
              child: Container(
                width: size.width * 0.70,
                height: size.width * 0.70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      // 🌟 បើ Dark Mode ឱ្យពណ៌ Blob ស្រាលបន្តិច
                      const Color(0xFF2E5BFF).withOpacity(isDark ? 0.08 : 0.12),
                      const Color(0xFF2E5BFF).withOpacity(0.0),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        // Bottom-left blob
        AnimatedBuilder(
          animation: _bgCtrl,
          builder: (_, _) => Positioned(
            bottom: -size.width * 0.20 + _blob2Pos.value.dy * 50,
            left: -size.width * 0.25 + _blob2Pos.value.dx * 50,
            child: Transform.scale(
              scale: _blob2Scale.value,
              child: Container(
                width: size.width * 0.65,
                height: size.width * 0.65,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      // 🌟 ដូចគ្នា សម្រួលពណ៌ពេល Dark Mode
                      const Color(0xFF5B7FFF).withOpacity(isDark ? 0.06 : 0.10),
                      const Color(0xFF5B7FFF).withOpacity(0.0),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        // Center subtle dot grid texture
        Positioned.fill(
          child: Opacity(
            opacity: isDark
                ? 0.015
                : 0.025, // 🌟 បន្ថយភាពចាំងនៃ Dot ពេល Dark Mode
            child: CustomPaint(painter: _DotGridPainter()),
          ),
        ),
      ],
    );
  }

  // ── Logo ────────────────────────────────────────────────────
  Widget _buildLogo(bool isDark) {
    return AnimatedBuilder(
      animation: _logoCtrl,
      builder: (_, child) {
        return FadeTransition(
          opacity: _logoFade,
          child: Transform.scale(
            scale: _logoScale.value,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer glow ring
                Opacity(
                  opacity: _glowOpacity.value,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xFF2E5BFF,
                          ).withOpacity(isDark ? 0.15 : 0.20), // 🌟
                          blurRadius: 40,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ),

                // Logo container
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    // 🌟 ពណ៌ Background Logo កែឱ្យទៅជា Dark Color បើវាស្ថិតក្នុង Dark Mode
                    gradient: LinearGradient(
                      colors: isDark
                          ? [
                              const Color(0xFF16181E), // ពណ៌ខ្មៅស្រាល
                              const Color(0xFF1C1E26), // ពណ៌ខ្មៅដិតបន្តិច
                            ]
                          : [
                              const Color.fromARGB(255, 232, 233, 236),
                              const Color.fromARGB(255, 255, 255, 255),
                            ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(32),
                    // 🌟 បន្ថែមស៊ុមស្តើងៗ ពេល Dark Mode ជំនួស Shadow ដើម្បីឱ្យលេច Logo
                    border: isDark ? Border.all(color: Colors.white10) : null,
                    boxShadow: isDark
                        ? [] // ដក Shadow ចេញពេល Dark Mode ព្រោះវាអាចធ្វើឱ្យមើលទៅកខ្វក់
                        : [
                            BoxShadow(
                              color: const Color(0xFF2E5BFF).withOpacity(0.40),
                              blurRadius: 28,
                              offset: const Offset(0, 12),
                            ),
                          ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    // 🌟 ជម្រើស: បើមានរូប Logo ពណ៌ស សម្រាប់ Dark Mode អាចប្តូរទីនេះបាន
                    // Image.asset(isDark ? AssetIcon.logoDark : AssetIcon.logo, fit: BoxFit.contain)
                    child: Image.asset(AssetIcon.logo, fit: BoxFit.contain),
                  ),
                ),

                // Shimmer sweep over logo
                ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: SizedBox(
                    width: 110,
                    height: 110,
                    child: AnimatedBuilder(
                      animation: _shimmer,
                      builder: (_, _) {
                        return ShaderMask(
                          shaderCallback: (rect) {
                            final sweep = _shimmer.value;
                            return LinearGradient(
                              begin: Alignment(-1.5 + sweep * 3.5, -0.5),
                              end: Alignment(-0.5 + sweep * 3.5, 0.5),
                              colors: [
                                Colors.white.withOpacity(0.0),
                                Colors.white.withOpacity(
                                  isDark ? 0.08 : 0.18,
                                ), // 🌟
                                Colors.white.withOpacity(0.0),
                              ],
                            ).createShader(rect);
                          },
                          blendMode: BlendMode.srcATop,
                          child: Container(color: Colors.transparent),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── Tagline ──────────────────────────────────────────────────
  Widget _buildTagline(bool isDark) {
    return Column(
      children: [
        // App name
        FadeTransition(
          opacity: _taglineFade,
          child: SlideTransition(
            position: _taglineSlide,
            child: Text(
              'Jobber City',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                // 🌟 ប្តូរពណ៌ទៅជាពណ៌សនៅពេល Dark Mode
                color: Theme.of(context).textTheme.titleLarge?.color,
                letterSpacing: -1.0,
                height: 1.0,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Subtitle
        FadeTransition(
          opacity: _subtitleFade,
          child: Text(
            'Your Career Starts Here',
            style: TextStyle(
              fontSize: 15,
              // 🌟 ប្តូរពណ៌តាម Theme
              color: Theme.of(context).hintColor,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ],
    );
  }

  // ── Loader ───────────────────────────────────────────────────
  Widget _buildLoader(Size size, bool isDark) {
    return FadeTransition(
      opacity: _loaderFade,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 48),
        child: Column(
          children: [
            // Progress bar track
            Container(
              height: 4,
              width: double.infinity,
              decoration: BoxDecoration(
                // 🌟 ពណ៌ Background របស់ Loading Track
                color: isDark ? Colors.white12 : const Color(0xFFEEEEEE),
                borderRadius: BorderRadius.circular(2),
              ),
              child: AnimatedBuilder(
                animation: _loaderProgress,
                builder: (_, _) {
                  return FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: _loaderProgress.value,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
                        ),
                        borderRadius: BorderRadius.circular(2),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF2E5BFF).withOpacity(0.50),
                            blurRadius: 6,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Status text
            AnimatedBuilder(
              animation: _loaderProgress,
              builder: (_, _) {
                final progress = _loaderProgress.value;
                final status = progress < 0.4
                    ? 'Loading…'
                    : progress < 0.75
                    ? 'Getting things ready…'
                    : 'Almost there…';
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    status,
                    key: ValueKey(status),
                    style: TextStyle(
                      fontSize: 12,
                      // 🌟
                      color: Theme.of(context).hintColor.withOpacity(0.6),
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ── Dot Grid Painter ───────────────────────────────────────────
class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 28.0;
    const radius = 1.5;
    final paint = Paint()..color = const Color(0xFF2E5BFF);

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
