import 'package:flutter/material.dart';

class DeactivateAccountScreen extends StatelessWidget {
  DeactivateAccountScreen({super.key});
  final List<Map<String, dynamic>> items = [
    {
      'title': 'UX/UI Designer',
      'subtitle': 'Google LLC',
      'status': 'Application Sent',
      'image': 'assets/setting_icons/Google.png',
      'color': Colors.blue,
      'statusColor': Color(0XFFEEF4FF),
    },
    {
      'title': 'Software Engineer',
      'subtitle': 'PayPal',
      'status': 'Application Accepted',
      'image': 'assets/setting_icons/paypal.png',
      'color': Colors.green,
      'statusColor': Color(0XFFE9FBEF),
    },
    // {
    //   'title': 'Application Developer',
    //   'subtitle': 'Figma',
    //   'status': 'Application Rejected',
    //   'image': 'assets/Icons/Figma-logo.svg',
    //   'color': Colors.red,
    //   'statusColor': Color(0XFFFEEAEA),
    // },
    {
      'title': 'Web Developer',
      'subtitle': 'Twitter Inc',
      'status': 'Application Pending',
      'image': 'assets/setting_icons/icons8-twitter-bird-48.png',
      'color': Colors.orange,
      'statusColor': Color(0XFFFEF8E3),
    },
    {
      'title': 'UX/UI Designer',
      'subtitle': 'Google LLC',
      'status': 'Application Sent',
      'image': 'assets/setting_icons/Google.png',
      'color': Colors.blue,
      'statusColor': Color(0XFFEEF4FF),
    },
    {
      'title': 'Software Engineer',
      'subtitle': 'PayPal',
      'status': 'Application Accepted',
      'image': 'assets/setting_icons/paypal.png',
      'color': Colors.green,
      'statusColor': Color(0XFFE9FBEF),
    },
    // {
    //   'title': 'Application Developer',
    //   'subtitle': 'Figma',
    //   'status': 'Application Rejected',
    //   'image': 'assets/Icons/Figma-logo.svg',
    //   'color': Colors.red,
    //   'statusColor': Color(0XFFFEEAEA),
    // },
    {
      'title': 'Web Developer',
      'subtitle': 'Twitter Inc',
      'status': 'Application Pending',
      'image': 'assets/setting_icons/icons8-twitter-bird-48.png',
      'color': Colors.orange,
      'statusColor': Color(0XFFFEF8E3),
    },
    {
      'title': 'UX/UI Designer',
      'subtitle': 'Google LLC',
      'status': 'Application Sent',
      'image': 'assets/setting_icons/Google.png',
      'color': Colors.blue,
      'statusColor': Color(0XFFEEF4FF),
    },
    {
      'title': 'Software Engineer',
      'subtitle': 'PayPal',
      'status': 'Application Accepted',
      'image': 'assets/setting_icons/paypal.png',
      'color': Colors.green,
      'statusColor': Color(0XFFE9FBEF),
    },
    // {
    //   'title': 'Application Developer',
    //   'subtitle': 'Figma',
    //   'status': 'Application Rejected',
    //   'image': 'assets/Icons/Figma-logo.svg',
    //   'color': Colors.red,
    //   'statusColor': Color(0XFFFEEAEA),
    // },
    {
      'title': 'Web Developer',
      'subtitle': 'Twitter Inc',
      'status': 'Application Pending',
      'image': 'assets/setting_icons/icons8-twitter-bird-48.png',
      'color': Colors.orange,
      'statusColor': Color(0XFFFEF8E3),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          children: [
            Center(
              child: Text(
                'Deactivate Account?',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 16),
            Align(
              alignment: Alignment.center,
              child: Text(
                'You will lose all completed profiles and also all your job applications.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),

                        child: Row(
                          children: [
                            Container(
                              height: 60,
                              width: 60,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade300),
                              ),

                              child: Image.asset(items[index]['image']!),
                            ),
                            const SizedBox(width: 16),
                            Column(
                              spacing: 13,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  items[index]['title']!,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  items[index]['subtitle']!,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: items[index]['statusColor'],
                                  ),
                                  child: Text(
                                    items[index]['status']!,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: items[index]['color'],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Spacer(),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                      if (index < items.length - 1)
                        Container(
                          height: 1,
                          color: Colors.grey.shade300,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                        ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0XFFF75555),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  // Add your action here
                },
                child: Text('Deactivate', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }
}
