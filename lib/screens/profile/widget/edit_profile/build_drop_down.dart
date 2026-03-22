// ── Dropdown Tile ─────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
    final bg = enabled
        ? (isDark ? const Color(0xFF2C2C2C) : const Color(0xFFF2F2F2))
        : (isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF8F8F8));
    final mutedIcon = isDark
        ? const Color(0xFF757575)
        : const Color(0xFF8C8C8C);
    final disabledColor = isDark
        ? const Color(0xFF555555)
        : const Color(0xFFCCCCCC);
    final iconColor = enabled ? mutedIcon : disabledColor;
    final ink = isDark ? Colors.white : const Color(0xFF1A1A1A);
    final hintColor = isDark
        ? const Color(0xFF757575)
        : const Color(0xFFBBBBBB);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                value ?? hint,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: value != null ? FontWeight.w500 : FontWeight.w400,
                  color: value != null
                      ? ink
                      : enabled
                      ? hintColor
                      : disabledColor,
                ),
              ),
            ),
            Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: iconColor),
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
    backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) =>
        _PickerSheet(title: title, items: items, onSelect: onSelect),
  );
}

class _PickerSheet extends StatefulWidget {
  final String title;
  final List<String> items;
  final Function(String) onSelect;
  const _PickerSheet({
    required this.title,
    required this.items,
    required this.onSelect,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? Colors.white : const Color(0xFF1A1A1A);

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
                color: isDark
                    ? const Color(0xFF555555)
                    : const Color(0xFFDDDDDD),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: ink,
              ),
            ),
            const SizedBox(height: 12),
            // Search inside picker
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchCtrl,
                style: const TextStyle(fontSize: 14),
                decoration: inputDeco(
                  hint: 'Search…',
                  icon: Icons.search_rounded,
                  isDark: isDark,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _filtered.length,
                itemBuilder: (_, i) => ListTile(
                  dense: true,
                  title: Text(
                    _filtered[i],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: ink,
                    ),
                  ),
                  onTap: () {
                    widget.onSelect(_filtered[i]);
                    // ប្រើ Get.back() ជំនួស Navigator.pop(context)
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
