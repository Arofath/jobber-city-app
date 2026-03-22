import 'package:flutter/material.dart';

class MenuButton extends StatelessWidget {
  const MenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែកមើលថាតើកំពុងប្រើ Dark Mode ឬអត់
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // 🌟 កំណត់ពណ៌ឱ្យប្រែប្រួលតាម Theme
    final bgColor = isDark ? const Color(0xFF2C2C2C) : Colors.white;
    final iconColor = isDark ? Colors.white : const Color(0xFF1A1A1A);
    final borderColor = isDark ? const Color(0xFF383838) : Colors.transparent;
    final shadowColor = Colors.black.withOpacity(isDark ? 0.3 : 0.06);

    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          border: Border.all(color: borderColor, width: 0.75),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            Icons.more_horiz_rounded,
            size: 20,
            color: iconColor, // ប្រើពណ៌ Icon ដែលប្រែប្រួល
          ),
        ),
      ),
    );
  }
}
