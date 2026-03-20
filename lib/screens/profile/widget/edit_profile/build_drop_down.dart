// ── Dropdown Tile ─────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'edit_profile_colors.dart';
import 'input_decoration_helper.dart';

class DropdownTile extends StatelessWidget {
  final String hint;
  final String? value;
  final IconData icon;
  final VoidCallback? onTap;
  final bool enabled;

  const DropdownTile({
    super.key,
    required this.hint,
    required this.value,
    required this.icon,
    this.onTap,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Adaptive tokens
    final enabledBg = isDark ? const Color(0xFF1C1F2A) : inputBg;
    final disabledBg = isDark
        ? const Color(0xFF16181E)
        : const Color(0xFFF8F8F8);
    final enabledIcon = isDark ? const Color(0xFF5A6285) : muted;
    final disabledIcon = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFCCCCCC);
    final valueColor = isDark ? const Color(0xFFEDF0FF) : ink;
    final hintEnabled = isDark
        ? const Color(0xFF5A6285)
        : const Color(0xFFBBBBBB);
    final hintDisabled = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFCCCCCC);
    final borderColor = isDark ? const Color(0xFF252836) : Colors.transparent;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: enabled ? enabledBg : disabledBg,
          borderRadius: BorderRadius.circular(12),
          border: isDark ? Border.all(color: borderColor, width: 0.75) : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: enabled ? enabledIcon : disabledIcon),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                value ?? hint,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: value != null ? FontWeight.w500 : FontWeight.w400,
                  color: value != null
                      ? valueColor
                      : enabled
                      ? hintEnabled
                      : hintDisabled,
                ),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: enabled ? enabledIcon : disabledIcon,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Bottom Sheet Picker ───────────────────────────────────────
void showPicker({
  required BuildContext context,
  required String title,
  required List<String> items,
  required Function(String) onSelect,
}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showModalBottomSheet(
    context: context,
    backgroundColor: isDark ? const Color(0xFF16181E) : Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _PickerSheet(
      title: title,
      items: items,
      onSelect: onSelect,
      isDark: isDark,
    ),
  );
}

class _PickerSheet extends StatefulWidget {
  final String title;
  final List<String> items;
  final Function(String) onSelect;
  final bool isDark;

  const _PickerSheet({
    required this.title,
    required this.items,
    required this.onSelect,
    required this.isDark,
  });

  @override
  State<_PickerSheet> createState() => _PickerSheetState();
}

class _PickerSheetState extends State<_PickerSheet> {
  final _searchCtrl = TextEditingController();
  List<String> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = widget.items;
    _searchCtrl.addListener(() {
      final q = _searchCtrl.text.toLowerCase();
      setState(() {
        _filtered = widget.items
            .where((i) => i.toLowerCase().contains(q))
            .toList();
      });
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.isDark;

    final handleColor = d ? const Color(0xFF252836) : const Color(0xFFDDDDDD);
    final titleColor = d ? const Color(0xFFEDF0FF) : ink;
    final textColor = d ? const Color(0xFFEDF0FF) : ink;
    final dividerColor = d ? const Color(0xFF1E2130) : const Color(0xFFF0F0F0);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.55,
        child: Column(
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: handleColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 14),

            // Title
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 12),

            // Search field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchCtrl,
                style: TextStyle(
                  fontSize: 14,
                  color: d ? const Color(0xFFEDF0FF) : ink,
                ),
                decoration: inputDeco(
                  hint: 'Search…',
                  icon: Icons.search_rounded,
                  context: context,
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Divider
            Container(height: 0.5, color: dividerColor),

            // List
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: _filtered.length,
                itemBuilder: (_, i) => ListTile(
                  dense: true,
                  title: Text(
                    _filtered[i],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                  onTap: () {
                    widget.onSelect(_filtered[i]);
                    Get.back();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
