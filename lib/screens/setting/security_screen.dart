import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // REQUIRED for .tr

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool rememberMe = true;
  bool biometricId = true;
  bool faceId = false;

  // Row with Switch
  Widget _buildSwitchRow(
    String titleKey,
    bool value,
    Function(bool) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              titleKey.tr, // Localized
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge?.color,
                height: 1.4, // Better for Khmer script
              ),
            ),
          ),
          CupertinoSwitch(
            value: value,
            activeTrackColor: Colors.blue,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  // Row with Arrow and Blue Hover Effect
  Widget _buildArrowRow(String titleKey, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.blue.withOpacity(0.1), // Blue press effect
        highlightColor: Colors.blue.withOpacity(0.05), // Blue hover effect
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  titleKey.tr, // Localized
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                    height: 1.4,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Theme.of(context).iconTheme.color,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Button with Blue Hover/Splash Effect
  Widget _buildButton(String textKey) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(top: 16),
      width: double.infinity,
      height: 52,
      child: Material(
        color: Colors.transparent, // Keeps original UI look
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          // Custom blue hover/press state logic
          overlayColor: WidgetStateProperty.resolveWith<Color?>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.pressed)) {
              return Colors.blue.withOpacity(0.2); // Blue when pressed
            }
            if (states.contains(WidgetState.hovered)) {
              return Colors.blue.withOpacity(0.1); // Blue when hovered
            }
            return null;
          }),
          onTap: () {
            // Button Action
          },
          child: Ink(
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF2C2C2E)
                  : Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Center(
              child: Text(
                textKey.tr, // Localized
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.blue,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).iconTheme.color,
            size: 28,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'security_title'.tr, // Localized
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 22,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSwitchRow(
                'remember_me',
                rememberMe,
                (v) => setState(() => rememberMe = v),
              ),
              _buildSwitchRow(
                'biometric_id',
                biometricId,
                (v) => setState(() => biometricId = v),
              ),
              _buildSwitchRow(
                'face_id',
                faceId,
                (v) => setState(() => faceId = v),
              ),

              _buildArrowRow('google_auth', () {
                // Navigate here
              }),

              const SizedBox(height: 30),

              _buildButton('change_pin'),
              _buildButton('change_password'),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
