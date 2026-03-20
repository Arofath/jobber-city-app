import 'package:flutter/material.dart';

class BuildAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BuildAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final ink = isDark ? const Color(0xFFEDF0FF) : const Color(0xFF1A1A1A);
    final divider = isDark ? const Color(0xFF1E2130) : const Color(0xFFEBEDF5);

    return AppBar(
      backgroundColor: bg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: ink),
      ),
      title: Text(
        'Edit Profile',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: ink,
          letterSpacing: -0.2,
        ),
      ),
      centerTitle: true,
      // Hairline bottom border — consistent with all other screens
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(height: 0.5, color: divider),
      ),
    );
  }
}
