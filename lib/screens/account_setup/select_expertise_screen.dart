import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/category_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelectExpertiseScreen extends StatefulWidget {
  const SelectExpertiseScreen({super.key});

  @override
  State<SelectExpertiseScreen> createState() => _SelectExpertiseScreenState();
}

class _SelectExpertiseScreenState extends State<SelectExpertiseScreen>
    with SingleTickerProviderStateMixin {
  final controller = Get.put(CategoryController());

  late AnimationController _animCtrl;
  late Animation<double> _headerFade;
  late Animation<Offset> _headerSlide;
  late Animation<double> _listFade;
  late Animation<Offset> _listSlide;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _headerFade = CurvedAnimation(
      parent: _animCtrl,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
    );
    _headerSlide =
        Tween<Offset>(begin: const Offset(0, -0.05), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animCtrl,
            curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
          ),
        );
    _listFade = CurvedAnimation(
      parent: _animCtrl,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
    );
    _listSlide = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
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

  Future<void> _onContinue() async {
    if (controller.selectedExpertise.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        'selected_expertise_list',
        controller.selectedExpertise,
      );
      Get.find<AuthController>().completeSetup();
    }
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

            // List
            Expanded(
              child: FadeTransition(
                opacity: _listFade,
                child: SlideTransition(
                  position: _listSlide,
                  child: _ExpertiseList(controller: controller, isDark: isDark),
                ),
              ),
            ),

            // Footer
            FadeTransition(
              opacity: _headerFade,
              child: _Footer(
                controller: controller,
                onContinue: _onContinue,
                isDark: isDark,
              ),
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
    final backBg = isDark ? const Color(0xFF16181E) : const Color(0xFFF5F5F5);
    final backIcon = isDark ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F);
    final badgeBg = const Color(0xFF2E5BFF).withOpacity(isDark ? 0.15 : 0.08);
    final titleCol = isDark ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F);
    final subCol = isDark ? const Color(0xFF8B93B0) : const Color(0xFF8A8A8A);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: backBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 16,
                color: backIcon,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Step badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.workspace_premium_rounded,
                  size: 14,
                  color: Color(0xFF2E5BFF),
                ),
                const SizedBox(width: 6),
                Text(
                  'step_2_of_2'.tr, // ✅ Localized
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E5BFF),
                    height: 1.4, // Typography fix
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          Text(
            'expertise_title'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: titleCol,
              letterSpacing: -0.6,
              height: 1.3, // Typography fix
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'expertise_subtitle'.tr, // ✅ Localized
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

// ── Expertise List ────────────────────────────────────────────
class _ExpertiseList extends StatelessWidget {
  final CategoryController controller;
  final bool isDark;
  const _ExpertiseList({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final categories = controller.categories;
      return ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Obx(() {
            final isSelected = controller.selectedExpertise.contains(cat);
            final maxReached =
                controller.selectedExpertise.length >= 5 && !isSelected;
            return _ExpertiseTile(
              label: cat,
              isSelected: isSelected,
              disabled: maxReached,
              isDark: isDark,
              onTap: () => controller.toggleExpertise(cat),
            );
          });
        },
      );
    });
  }
}

// ── Expertise Tile ────────────────────────────────────────────
class _ExpertiseTile extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool disabled;
  final bool isDark;
  final VoidCallback onTap;

  const _ExpertiseTile({
    required this.label,
    required this.isSelected,
    required this.disabled,
    required this.isDark,
    required this.onTap,
  });

  IconData _iconFor(String label) {
    final l = label.toLowerCase();
    if (l.contains('design') || l.contains('ui') || l.contains('ux'))
      return Icons.brush_rounded;
    if (l.contains('develop') || l.contains('engineer') || l.contains('code'))
      return Icons.code_rounded;
    if (l.contains('market')) return Icons.campaign_rounded;
    if (l.contains('data') || l.contains('analys'))
      return Icons.bar_chart_rounded;
    if (l.contains('finance') || l.contains('account'))
      return Icons.account_balance_rounded;
    if (l.contains('sales')) return Icons.storefront_rounded;
    if (l.contains('hr') || l.contains('human'))
      return Icons.people_alt_rounded;
    if (l.contains('product') || l.contains('manager'))
      return Icons.inventory_2_rounded;
    if (l.contains('devops') || l.contains('cloud')) return Icons.cloud_rounded;
    if (l.contains('support') || l.contains('customer'))
      return Icons.headset_mic_rounded;
    if (l.contains('quality') || l.contains('qa'))
      return Icons.verified_rounded;
    if (l.contains('operation')) return Icons.settings_rounded;
    return Icons.work_rounded;
  }

  @override
  Widget build(BuildContext context) {
    // Adaptive colours
    final selectedBg = const Color(
      0xFF2E5BFF,
    ).withOpacity(isDark ? 0.12 : 0.06);
    final disabledBg = isDark
        ? const Color(0xFF16181E)
        : const Color(0xFFFAFAFA);
    final idleBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final selectedBorder = const Color(0xFF2E5BFF).withOpacity(0.35);
    final idleBorder = isDark
        ? const Color(0xFF252836)
        : const Color(0xFFEEEEEE);
    final iconPillSel = const Color(0xFF2E5BFF);
    final iconPillDis = isDark
        ? const Color(0xFF1C1F2A)
        : const Color(0xFFF0F0F0);
    final iconPillIdle = isDark
        ? const Color(0xFF1C1F2A)
        : const Color(0xFFF5F5F5);
    final iconColDis = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFCCCCCC);
    final iconColIdle = isDark
        ? const Color(0xFF5A6285)
        : const Color(0xFF8A8A8A);
    final labelColSel = isDark
        ? const Color(0xFFEDF0FF)
        : const Color(0xFF0F0F0F);
    final labelColDis = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFCCCCCC);
    final labelColIdle = isDark
        ? const Color(0xFFB0BAD4)
        : const Color(0xFF333333);
    final radioBorder = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFCCCCCC);
    final disRadioBorder = isDark
        ? const Color(0xFF252836)
        : const Color(0xFFEEEEEE);

    return GestureDetector(
      onTap: disabled ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? selectedBg
              : disabled
              ? disabledBg
              : idleBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? selectedBorder : idleBorder,
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(
                      0xFF2E5BFF,
                    ).withOpacity(isDark ? 0.15 : 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            // Icon pill
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: isSelected
                    ? iconPillSel
                    : disabled
                    ? iconPillDis
                    : iconPillIdle,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _iconFor(label),
                size: 20,
                color: isSelected
                    ? Colors.white
                    : disabled
                    ? iconColDis
                    : iconColIdle,
              ),
            ),
            const SizedBox(width: 14),

            // Label
            Expanded(
              child: Text(
                label.tr, // ✅ Localized dynamically mapped categories
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  height: 1.4, // Typography fix
                  color: isSelected
                      ? labelColSel
                      : disabled
                      ? labelColDis
                      : labelColIdle,
                ),
              ),
            ),

            // Check / uncheck circle
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: isSelected
                  ? Container(
                      key: const ValueKey('checked'),
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: Color(0xFF2E5BFF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: Colors.white,
                      ),
                    )
                  : Container(
                      key: const ValueKey('unchecked'),
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: disabled ? disRadioBorder : radioBorder,
                          width: 1.5,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Footer ────────────────────────────────────────────────────
class _Footer extends StatefulWidget {
  final CategoryController controller;
  final VoidCallback onContinue;
  final bool isDark;
  const _Footer({
    required this.controller,
    required this.onContinue,
    required this.isDark,
  });

  @override
  State<_Footer> createState() => _FooterState();
}

class _FooterState extends State<_Footer> with SingleTickerProviderStateMixin {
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

    final disabledGrad = isDark
        ? [const Color(0xFF1C1F2A), const Color(0xFF252836)]
        : [const Color(0xFFCCCCCC), const Color(0xFFDDDDDD)];
    final disabledText = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFAAAAAA);

    return Obx(() {
      final count = widget.controller.selectedExpertise.length;
      final hasSelection = count > 0;

      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          children: [
            if (hasSelection) ...[
              _SelectionCounter(count: count, isDark: isDark),
              const SizedBox(height: 14),
            ],

            // Continue button
            GestureDetector(
              onTapDown: hasSelection ? (_) => _pressCtrl.forward() : null,
              onTapUp: hasSelection
                  ? (_) {
                      _pressCtrl.reverse();
                      widget.onContinue();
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
                              : 'select_1_field'.tr, // ✅ Localized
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
          ],
        ),
      );
    });
  }
}

// ── Selection Counter ─────────────────────────────────────────
class _SelectionCounter extends StatelessWidget {
  final int count;
  final bool isDark;
  const _SelectionCounter({required this.count, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final emptyColor = isDark
        ? const Color(0xFF252836)
        : const Color(0xFFEEEEEE);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(5, (i) {
          final filled = i < count;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: filled ? 28 : 10,
            height: 8,
            decoration: BoxDecoration(
              color: filled ? const Color(0xFF2E5BFF) : emptyColor,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
        const SizedBox(width: 10),
        Text(
          'selected_count'.trParams({
            'count': count.toString(),
          }), // ✅ Localized Dynamic String
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2E5BFF),
            height: 1.4, // Typography fix
          ),
        ),
      ],
    );
  }
}
