// lib/widgets/carousel_card_slider.dart

import 'dart:async';

import 'package:flutter/material.dart';

class CarouselCardSlider extends StatefulWidget {
  final List<String> images;
  final double height;
  final bool autoPlay;
  final Duration autoPlayInterval;

  const CarouselCardSlider({
    super.key,
    required this.images,
    this.height = 180,
    this.autoPlay = true,
    this.autoPlayInterval = const Duration(seconds: 4),
  });

  @override
  State<CarouselCardSlider> createState() => _CarouselCardSliderState();
}

class _CarouselCardSliderState extends State<CarouselCardSlider>
    with TickerProviderStateMixin {
  late PageController _pageController;
  int _currentPage = 0;
  Timer? _autoPlayTimer;

  // For smooth infinite scroll — use a large multiplier
  static const int _multiplier = 500;

  int get _totalVirtual => widget.images.length * _multiplier;
  int get _initialPage => widget.images.length * (_multiplier ~/ 2);

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: _initialPage,
      viewportFraction: 0.88,
    );
    _startAutoPlay();
  }

  void _startAutoPlay() {
    if (!widget.autoPlay || widget.images.length <= 1) return;
    _autoPlayTimer = Timer.periodic(widget.autoPlayInterval, (_) {
      if (!mounted) return;
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void _stopAutoPlay() => _autoPlayTimer?.cancel();

  int _realIndex(int virtualIndex) => virtualIndex % widget.images.length;

  @override
  void dispose() {
    _stopAutoPlay();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) return const SizedBox.shrink();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── Slide stack ────────────────────────────────
        SizedBox(
          height: widget.height,
          child: GestureDetector(
            onPanDown: (_) => _stopAutoPlay(),
            onPanEnd: (_) => _startAutoPlay(),
            child: PageView.builder(
              controller: _pageController,
              itemCount: _totalVirtual,
              onPageChanged: (idx) {
                setState(() => _currentPage = _realIndex(idx));
              },
              itemBuilder: (context, virtualIndex) {
                final realIndex = _realIndex(virtualIndex);
                return AnimatedBuilder(
                  animation: _pageController,
                  builder: (context, child) {
                    double page = virtualIndex.toDouble();
                    if (_pageController.hasClients &&
                        _pageController.page != null) {
                      page = _pageController.page!;
                    }
                    final diff = (virtualIndex - page).abs();
                    final scale = (1 - diff * 0.06).clamp(0.9, 1.0);
                    final opacity = (1 - diff * 0.35).clamp(0.5, 1.0);

                    return Transform.scale(
                      scale: scale,
                      child: Opacity(opacity: opacity, child: child),
                    );
                  },
                  child: _SlideCard(
                    imagePath: widget.images[realIndex],
                    index: realIndex,
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 14),

        // ── Dot indicators ──────────────────────────────
        _DotIndicator(count: widget.images.length, current: _currentPage),
      ],
    );
  }
}

// ── Slide Card ─────────────────────────────────────────────────
class _SlideCard extends StatelessWidget {
  final String imagePath;
  final int index;

  const _SlideCard({required this.imagePath, required this.index});

  // Gradient overlays cycling per card
  static const _gradients = [
    [Color(0xFF1A3A8F), Color(0xFF2E5BFF)],
    [Color(0xFF0D6E4E), Color(0xFF22C55E)],
    [Color(0xFF7B1FA2), Color(0xFFBA68C8)],
  ];

  @override
  Widget build(BuildContext context) {
    final gradColors = _gradients[index % _gradients.length];
    final isDark =
        Theme.of(context).brightness == Brightness.dark; // 🌟 ឆែកមើល Dark Mode

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: isDark
              ? Border.all(color: Colors.white10)
              : null, // 🌟 បន្ថែមបន្ទាត់ព្រាលៗជុំវិញកាតពេល Dark Mode
          boxShadow: [
            BoxShadow(
              // 🌟 ប្តូរពណ៌ស្រមោលកាតឱ្យស៊ីគ្នានឹង Dark Mode
              color: isDark
                  ? Colors.black.withOpacity(0.4)
                  : gradColors[0].withOpacity(0.28),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Image
              Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    _PlaceholderCard(colors: gradColors, index: index),
              ),

              // Bottom gradient overlay for readability
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: 80,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(
                          isDark ? 0.6 : 0.45,
                        ), // 🌟 ដំឡើងពណ៌ខ្មៅបន្តិចពេល Dark Mode ដើម្បីឱ្យអក្សរងាយអាន
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Placeholder card (when image fails / for preview) ──────────
class _PlaceholderCard extends StatelessWidget {
  final List<Color> colors;
  final int index;
  const _PlaceholderCard({required this.colors, required this.index});

  static const _labels = [
    ('🚀', 'Find Your Dream Job', 'Thousands of opportunities await'),
    ('💼', 'Top Companies Hiring', 'Join industry-leading teams'),
    ('⭐', 'Get Hired Faster', 'Smart matching for your skills'),
  ];

  @override
  Widget build(BuildContext context) {
    final (emoji, title, sub) = _labels[index % _labels.length];

    // 🌟 កន្លែងនេះមិនចាំបាច់ដូរពណ៌ទេ ព្រោះអក្សរពណ៌ស និង Gradient នេះត្រូវនឹង Dark Mode ស្រាប់
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -30,
            right: -20,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Positioned(
            bottom: -20,
            left: 30,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 32)),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.4,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  sub,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.80),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Dot Indicator ──────────────────────────────────────────────
class _DotIndicator extends StatelessWidget {
  final int count;
  final int current;
  const _DotIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark; // 🌟
    final primaryColor = Theme.of(
      context,
    ).primaryColor; // 🌟 ទាញយកពណ៌ចេញពី Theme

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            // 🌟 ប្រើប្រាស់ពណ៌ពី Theme និងផ្លាស់ប្តូរពណ៌ Dot ដែលមិន Active តាម Light/Dark Mode
            color: active
                ? primaryColor
                : (isDark ? Colors.white24 : const Color(0xFFDDDDDD)),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
