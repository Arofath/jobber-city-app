import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/controllers/city_controller.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1014) : Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            FadeTransition(
              opacity: _headerFade,
              child: SlideTransition(
                position: _headerSlide,
                child: _Header(isDark: isDark),
              ),
            ),

            // Search + List
            Expanded(
              child: FadeTransition(
                opacity: _bodyFade,
                child: SlideTransition(
                  position: _bodySlide,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        _SearchBar(controller: controller, isDark: isDark),
                        const SizedBox(height: 16),

                        // Selected chip
                        Obx(() {
                          if (controller.selectedCity.value.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return _SelectedChip(
                            city: controller.selectedCity.value,
                            isDark: isDark,
                            onClear: () => controller.selectedCity.value = '',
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
                              separatorBuilder: (_, __) =>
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

            // Continue button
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

// ── Header ────────────────────────────────────────────────────
class _Header extends StatelessWidget {
  final bool isDark;
  const _Header({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final titleCol = isDark ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F);
    final subCol = isDark ? const Color(0xFF8B93B0) : const Color(0xFF8A8A8A);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon pill
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2E5BFF).withOpacity(0.30),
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
            'city_blank_title'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: titleCol,
              letterSpacing: -0.6,
              height: 1.3, // Typography fix
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'city_blank_subtitle'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 14,
              color: subCol,
              fontWeight: FontWeight.w400,
              height: 1.4, // Typography fix
            ),
          ),
        ],
      ),
    );
  }
}

// ── Search Bar ────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final CityController controller;
  final bool isDark;
  const _SearchBar({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final fillColor = isDark
        ? const Color(0xFF16181E)
        : const Color(0xFFF5F5F5);
    final borderColor = isDark ? const Color(0xFF252836) : Colors.transparent;
    final hintColor = isDark
        ? const Color(0xFF5A6285)
        : const Color(0xFFBBBBBB);
    final iconColor = isDark
        ? const Color(0xFF5A6285)
        : const Color(0xFF8A8A8A);
    final textColor = isDark
        ? const Color(0xFFEDF0FF)
        : const Color(0xFF0F0F0F);

    return Container(
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 0.75),
      ),
      child: TextField(
        onChanged: (v) => controller.searchQuery.value = v,
        style: TextStyle(
          fontSize: 14,
          color: textColor,
          fontWeight: FontWeight.w500,
          height: 1.4, // Typography fix
        ),
        cursorColor: const Color(0xFF2E5BFF),
        decoration: InputDecoration(
          hintText: 'city_search_hint'.tr, // ✅ Localized
          hintStyle: TextStyle(
            fontSize: 14,
            color: hintColor,
            height: 1.4,
          ), // Typography fix
          prefixIcon: Icon(Icons.search_rounded, color: iconColor, size: 20),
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
            borderSide: const BorderSide(color: Color(0xFF2E5BFF), width: 1.5),
          ),
          filled: true,
          fillColor: fillColor,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}

// ── Selected Chip ─────────────────────────────────────────────
class _SelectedChip extends StatelessWidget {
  final String city;
  final bool isDark;
  final VoidCallback onClear;
  const _SelectedChip({
    required this.city,
    required this.isDark,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final labelCol = isDark ? const Color(0xFF8B93B0) : const Color(0xFF8A8A8A);
    final chipBg = isDark
        ? const Color(0xFF2E5BFF).withOpacity(0.15)
        : const Color(0xFF2E5BFF).withOpacity(0.1);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            'city_selected_label'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 12,
              color: labelCol,
              fontWeight: FontWeight.w500,
              height: 1.4, // Typography fix
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: chipBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  size: 13,
                  color: Color(0xFF2E5BFF),
                ),
                const SizedBox(width: 4),
                Text(
                  city.tr, // ✅ Localized dynamic city
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E5BFF),
                    height: 1.4, // Typography fix
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: onClear,
                  child: const Icon(
                    Icons.close_rounded,
                    size: 13,
                    color: Color(0xFF2E5BFF),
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

// ── City Tile ─────────────────────────────────────────────────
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
    final selectedBg = const Color(
      0xFF2E5BFF,
    ).withOpacity(isDark ? 0.12 : 0.06);
    final selectedBorder = const Color(0xFF2E5BFF).withOpacity(0.25);
    final idleBg = isDark ? const Color(0xFF16181E) : Colors.transparent;
    final idleBorder = isDark ? const Color(0xFF1E2130) : Colors.transparent;
    final radioBorder = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFCCCCCC);
    final cityColor = isSelected
        ? (isDark ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F))
        : (isDark ? const Color(0xFFB0BAD4) : const Color(0xFF333333));

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? selectedBg : idleBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? selectedBorder : idleBorder,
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
                color: isSelected
                    ? const Color(0xFF2E5BFF)
                    : Colors.transparent,
                border: Border.all(
                  color: isSelected ? const Color(0xFF2E5BFF) : radioBorder,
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
                city.tr, // ✅ Localized dynamic city
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: cityColor,
                  height: 1.4, // Typography fix
                ),
              ),
            ),

            // Location icon when selected
            if (isSelected)
              const Icon(
                Icons.location_on_rounded,
                size: 16,
                color: Color(0xFF2E5BFF),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Empty Search ──────────────────────────────────────────────
class _EmptySearch extends StatelessWidget {
  final bool isDark;
  const _EmptySearch({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final iconColor = isDark ? const Color(0xFF252836) : Colors.grey[300]!;
    final titleCol = isDark ? const Color(0xFF5A6285) : const Color(0xFF8A8A8A);
    final subCol = isDark ? const Color(0xFF3A3F55) : const Color(0xFFAAAAAA);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, size: 48, color: iconColor),
          const SizedBox(height: 12),
          Text(
            'city_no_results_title'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: titleCol,
              height: 1.4, // Typography fix
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'city_no_results_subtitle'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 13,
              color: subCol,
              height: 1.4,
            ), // Typography fix
          ),
        ],
      ),
    );
  }
}

// ── Continue Button ───────────────────────────────────────────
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
    final isDark = widget.isDark;

    // Disabled button colours for dark mode
    final disabledGrad = isDark
        ? [const Color(0xFF1C1F2A), const Color(0xFF252836)]
        : [const Color(0xFFCCCCCC), const Color(0xFFDDDDDD)];
    final disabledText = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFAAAAAA);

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
                    ? const LinearGradient(
                        colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )
                    : LinearGradient(colors: disabledGrad),
                borderRadius: BorderRadius.circular(16),
                boxShadow: hasSelection
                    ? [
                        BoxShadow(
                          color: const Color(0xFF2E5BFF).withOpacity(0.38),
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
                      hasSelection
                          ? 'continue_btn'.tr
                          : 'select_city_to_continue'.tr, // ✅ Localized
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: hasSelection ? Colors.white : disabledText,
                        letterSpacing: 0.2,
                        height: 1.4, // Typography fix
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
