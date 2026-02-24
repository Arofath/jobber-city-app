import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool rememberMe = true;
  bool biometricId = true;
  bool faceId = true;

  Widget _buildSwitchRow(String title, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge?.color,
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

  Widget _buildArrowRow(String title, VoidCallback onTap) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 17),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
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
    );
  }

  Widget _buildButton(String text) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(top: 16),
      width: double.infinity,
      height: 52,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2E) : Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.blue,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).iconTheme.color,
            size: 28,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Security',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 22,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSwitchRow(
              'Remember me',
              rememberMe,
              (v) => setState(() => rememberMe = v),
            ),
            _buildSwitchRow(
              'Biometric ID',
              biometricId,
              (v) => setState(() => biometricId = v),
            ),
            _buildSwitchRow(
              'Face ID',
              faceId,
              (v) => setState(() => faceId = v),
            ),

            _buildArrowRow('Google Authenticator', () {
              // Navigate here
            }),

            const SizedBox(height: 30),

            _buildButton('Change PIN'),
            _buildButton('Change Password'),
          ],
        ),
      ),
    );
  }
}
