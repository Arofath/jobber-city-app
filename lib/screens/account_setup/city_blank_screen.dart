// lib/screens/city_blank_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/city_controller.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color scaffoldBg(bool d) => d ? const Color(0xFF121212) : Colors.white;
  static Color searchBg(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF5F5F5);
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFEBEDF5);
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF0F0F0F);
  static Color sub(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFF8A8A8A);
  static Color muted(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFFBBBBBB);
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
  static Color accentBg(bool d) => d
      ? const Color(0xFF2E5BFF).withOpacity(0.15)
      : const Color(0xFF2E5BFF).withOpacity(0.1);
  static Color tileBgHover(bool d) => d
      ? const Color(0xFF2E5BFF).withOpacity(0.1)
      : const Color(0xFF2E5BFF).withOpacity(0.06);
  static Color accentLt(bool d) =>
      d ? const Color(0xFF8AABFF) : const Color(0xFF5B7FFF);
}

class CityBlankScreen extends StatefulWidget {
  const CityBlankScreen({super.key});

  @override
  State<CityBlankScreen> createState() => _CityBlankScreenState();
}

class _CityBlankScreenState extends State<CityBlankScreen>
    with SingleTickerProviderStateMixin {
  final controller = Get.put(CityController());

  late AnimationController _animCtrl;
  late Animation<double> _headerFade;
  late Animation<Offset> _headerSlide;
  late Animation<double> _bodyFade;
  late Animation<Offset> _bodySlide;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _headerFade = CurvedAnimation(
      parent: _animCtrl,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );
    _headerSlide =
        Tween<Offset>(begin: const Offset(0, -0.06), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animCtrl,
            curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
          ),
        );

    _bodyFade = CurvedAnimation(
      parent: _animCtrl,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
    );
    _bodySlide = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _animCtrl,
            curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
          ),
        );
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែក Theme ក្នុង build មេ
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────
            FadeTransition(
              opacity: _headerFade,
              child: SlideTransition(
                position: _headerSlide,
                child: _Header(isDark: isDark),
              ),
            ),

            // ── Search + List ────────────────────────────
            Expanded(
              child: FadeTransition(
                opacity: _bodyFade,
                child: SlideTransition(
                  position: _bodySlide,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        // Search bar
                        _SearchBar(controller: controller, isDark: isDark),
                        const SizedBox(height: 16),

                        // Selected chip
                        Obx(() {
                          if (controller.selectedCity.value.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return _SelectedChip(
                            city: controller.selectedCity.value,
                            onClear: () => controller.selectedCity.value = '',
                            isDark: isDark,
                          );
                        }),

                        // City list
                        Expanded(
                          child: Obx(() {
                            final list = controller.filteredProvinces;
                            if (list.isEmpty) {
                              return _EmptySearch(isDark: isDark);
                            }
                            return ListView.separated(
                              physics: const BouncingScrollPhysics(),
                              padding: const EdgeInsets.only(top: 4, bottom: 8),
                              itemCount: list.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 2),
                              itemBuilder: (context, index) {
                                final city = list[index];
                                return Obx(() {
                                  final isSelected =
                                      controller.selectedCity.value == city;
                                  return _CityTile(
                                    city: city,
                                    isSelected: isSelected,
                                    isDark: isDark,
                                    onTap: () => controller.selectCity(city),
                                  );
                                });
                              },
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ── Continue Button ──────────────────────────
            FadeTransition(
              opacity: _headerFade,
              child: _ContinueButton(controller: controller, isDark: isDark),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Header ─────────────────────────────────────────────────────
class _Header extends StatelessWidget {
  final bool isDark;
  const _Header({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_Tok.accent(isDark), _Tok.accentLt(isDark)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: _Tok.accent(isDark).withOpacity(isDark ? 0.15 : 0.30),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.location_city_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your City',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើង
              letterSpacing: -0.6,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Select your city to find jobs near you',
            style: TextStyle(
              fontSize: 14,
              color: _Tok.sub(isDark), // 🌟 ពណ៌ Subtitle
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Search Bar ─────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final CityController controller;
  final bool isDark;
  const _SearchBar({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _Tok.searchBg(isDark), // 🌟 ពណ៌ Background
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.transparent),
      ),
      child: TextField(
        onChanged: (v) => controller.searchQuery.value = v,
        style: TextStyle(
          fontSize: 14,
          color: _Tok.ink(isDark), // 🌟 ពណ៌អក្សរពេលវាយ
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: 'Search city…',
          hintStyle: TextStyle(fontSize: 14, color: _Tok.muted(isDark)),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: _Tok.sub(isDark),
            size: 20,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: _Tok.accent(isDark), width: 1.5),
          ),
          filled: true,
          fillColor: _Tok.searchBg(isDark),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}

// ── Selected Chip ──────────────────────────────────────────────
class _SelectedChip extends StatelessWidget {
  final String city;
  final VoidCallback onClear;
  final bool isDark;
  const _SelectedChip({
    required this.city,
    required this.onClear,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            'Selected:',
            style: TextStyle(
              fontSize: 12,
              color: _Tok.sub(isDark),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: _Tok.accentBg(isDark), // 🌟 ពណ៌ Background Chip
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 13,
                  color: _Tok.accent(isDark), // 🌟 ពណ៌ Icon ក្នុង Chip
                ),
                const SizedBox(width: 4),
                Text(
                  city,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _Tok.accent(isDark),
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: onClear,
                  child: Icon(
                    Icons.close_rounded,
                    size: 13,
                    color: _Tok.accent(isDark),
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

// ── City Tile ──────────────────────────────────────────────────
class _CityTile extends StatelessWidget {
  final String city;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;
  const _CityTile({
    required this.city,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? _Tok.tileBgHover(isDark) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? _Tok.accent(isDark).withOpacity(isDark ? 0.4 : 0.25)
                : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            // Radio circle
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? _Tok.accent(isDark) : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? _Tok.accent(isDark)
                      : _Tok.muted(isDark), // 🌟 ពណ៌គែមពេលមិនទាន់រើស
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check_rounded,
                      size: 13,
                      color: Colors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 14),

            // City name
            Expanded(
              child: Text(
                city,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected
                      ? _Tok.ink(isDark) // 🌟 ពណ៌អក្សរពេលរើស
                      : _Tok.ink(
                          isDark,
                        ).withOpacity(0.85), // 🌟 ពណ៌អក្សរពេលមិនទាន់រើស
                ),
              ),
            ),

            // Location icon when selected
            if (isSelected)
              Icon(
                Icons.location_on_rounded,
                size: 16,
                color: _Tok.accent(isDark),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Empty Search State ─────────────────────────────────────────
class _EmptySearch extends StatelessWidget {
  final bool isDark;
  const _EmptySearch({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, size: 48, color: _Tok.border(isDark)),
          const SizedBox(height: 12),
          Text(
            'No cities found',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: _Tok.sub(isDark),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Try a different search term',
            style: TextStyle(fontSize: 13, color: _Tok.muted(isDark)),
          ),
        ],
      ),
    );
  }
}

// ── Continue Button ────────────────────────────────────────────
class _ContinueButton extends StatefulWidget {
  final CityController controller;
  final bool isDark;
  const _ContinueButton({required this.controller, required this.isDark});

  @override
  State<_ContinueButton> createState() => _ContinueButtonState();
}

class _ContinueButtonState extends State<_ContinueButton>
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
    return Obx(() {
      final hasSelection = widget.controller.selectedCity.value.isNotEmpty;

      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: GestureDetector(
          onTapDown: hasSelection ? (_) => _pressCtrl.forward() : null,
          onTapUp: hasSelection
              ? (_) {
                  _pressCtrl.reverse();
                  widget.controller.saveAndNext();
                }
              : null,
          onTapCancel: () => _pressCtrl.reverse(),
          child: ScaleTransition(
            scale: _scale,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 56,
              decoration: BoxDecoration(
                gradient: hasSelection
                    ? LinearGradient(
                        colors: [
                          _Tok.accent(widget.isDark),
                          _Tok.accentLt(widget.isDark),
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )
                    : LinearGradient(
                        colors: widget.isDark
                            ? [const Color(0xFF2C2C2C), const Color(0xFF383838)]
                            : [
                                const Color(0xFFCCCCCC),
                                const Color(0xFFDDDDDD),
                              ],
                      ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: hasSelection
                    ? [
                        BoxShadow(
                          color: _Tok.accent(
                            widget.isDark,
                          ).withOpacity(widget.isDark ? 0.15 : 0.38),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ]
                    : [],
              ),
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      hasSelection ? 'Continue' : 'Select a City to Continue',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: hasSelection
                            ? Colors.white
                            : (widget.isDark
                                  ? const Color(0xFF757575)
                                  : const Color(0xFFAAAAAA)),
                        letterSpacing: 0.2,
                      ),
                    ),
                    if (hasSelection) ...[
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
