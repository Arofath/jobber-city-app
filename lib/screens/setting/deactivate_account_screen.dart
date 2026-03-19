import 'package:flutter/material.dart';
import 'package:get/get.dart'; // REQUIRED for .tr

class DeactivateAccountScreen extends StatelessWidget {
  DeactivateAccountScreen({super.key});

  // Use translation keys for 'status'
  final List<Map<String, dynamic>> items = [
    {
      'title': 'UX/UI Designer',
      'subtitle': 'Google LLC',
      'status': 'app_sent',
      'image': 'assets/setting_icons/Google.png',
      'color': Colors.blue,
      'statusColor': const Color(0XFFEEF4FF),
    },
    {
      'title': 'Software Engineer',
      'subtitle': 'PayPal',
      'status': 'app_accepted',
      'image': 'assets/setting_icons/paypal.png',
      'color': Colors.green,
      'statusColor': const Color(0XFFE9FBEF),
    },
    {
      'title': 'Web Developer',
      'subtitle': 'Twitter Inc',
      'status': 'app_pending',
      'image': 'assets/setting_icons/icons8-twitter-bird-48.png',
      'color': Colors.orange,
      'statusColor': const Color(0XFFFEF8E3),
    },
    {
      'title': 'UX/UI Designer',
      'subtitle': 'Google LLC',
      'status': 'app_sent',
      'image': 'assets/setting_icons/Google.png',
      'color': Colors.blue,
      'statusColor': const Color(0XFFEEF4FF),
    },
    {
      'title': 'Software Engineer',
      'subtitle': 'PayPal',
      'status': 'app_accepted',
      'image': 'assets/setting_icons/paypal.png',
      'color': Colors.green,
      'statusColor': const Color(0XFFE9FBEF),
    },
    {
      'title': 'Web Developer',
      'subtitle': 'Twitter Inc',
      'status': 'app_pending',
      'image': 'assets/setting_icons/icons8-twitter-bird-48.png',
      'color': Colors.orange,
      'statusColor': const Color(0XFFFEF8E3),
    },
    {
      'title': 'UX/UI Designer',
      'subtitle': 'Google LLC',
      'status': 'app_sent',
      'image': 'assets/setting_icons/Google.png',
      'color': Colors.blue,
      'statusColor': const Color(0XFFEEF4FF),
    },
    {
      'title': 'Software Engineer',
      'subtitle': 'PayPal',
      'status': 'app_accepted',
      'image': 'assets/setting_icons/paypal.png',
      'color': Colors.green,
      'statusColor': const Color(0XFFE9FBEF),
    },
    {
      'title': 'Web Developer',
      'subtitle': 'Twitter Inc',
      'status': 'app_pending',
      'image': 'assets/setting_icons/icons8-twitter-bird-48.png',
      'color': Colors.orange,
      'statusColor': const Color(0XFFFEF8E3),
    },
    // ... Duplicated items can also use these same keys
  ];

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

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
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          children: [
            Center(
              child: Text(
                'deactivate_confirm'.tr, // Localized
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.center,
              child: Text(
                'deactivate_desc'.tr, // Localized
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5, // Better for Khmer text
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isDark
                                      ? Colors.white10
                                      : Colors.grey.shade300,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(items[index]['image']!),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    items[index]['title']!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    items[index]['subtitle']!,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: items[index]['statusColor'],
                                    ),
                                    child: Text(
                                      items[index]['status']
                                          .toString()
                                          .tr, // Localized
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: items[index]['color'],
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Theme.of(
                                context,
                              ).iconTheme.color?.withOpacity(0.3),
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                      if (index < items.length - 1)
                        Divider(
                          color: isDark ? Colors.white10 : Colors.grey.shade200,
                          thickness: 1,
                        ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 55,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0XFFF75555),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  // Final Deactivation Logic
                },
                child: Text(
                  'deactivate_btn'.tr, // Localized
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
