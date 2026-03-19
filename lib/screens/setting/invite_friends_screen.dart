import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InviteFriendsScreen extends StatefulWidget {
  const InviteFriendsScreen({super.key});

  @override
  State<InviteFriendsScreen> createState() => _InviteFriendsScreenState();
}

class _InviteFriendsScreenState extends State<InviteFriendsScreen> {
  late List<bool> _isInvited;

  final List<Map<String, dynamic>> friends = [
    {
      'image': 'assets/setting_image/profile_two.jpg',
      'name': 'Jane Smith',
      'phone': '234-567-890',
    },
    {
      'image': 'assets/setting_image/profile_three.jpg',
      'name': 'Mike Johnson',
      'phone': '345-678-901',
    },
    {
      'image': 'assets/setting_image/profile_four.jpg',
      'name': 'Sarah Williams',
      'phone': '456-789-012',
    },
    {
      'image': 'assets/setting_image/profile_five.jpg',
      'name': 'David Brown',
      'phone': '567-890-123',
    },
    {
      'image': 'assets/setting_image/profile_six.jpg',
      'name': 'Emily Davis',
      'phone': '678-901-234',
    },
    {
      'image': 'assets/setting_image/profile_seven.jpg',
      'name': 'Chris Wilson',
      'phone': '789-012-345',
    },
    {
      'image': 'assets/setting_image/profile_eight.jpg',
      'name': 'Amanda Miller',
      'phone': '890-123-456',
    },
    {
      'image': 'assets/setting_image/profile_nine.jpg',
      'name': 'Robert Taylor',
      'phone': '901-234-567',
    },
    {
      'image': 'assets/setting_image/profile_ten.jpg',
      'name': 'Lisa Anderson',
      'phone': '012-345-678',
    },
  ];

  @override
  void initState() {
    super.initState();
    _isInvited = List.generate(friends.length, (index) => false);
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
          'invite_friends_title'.tr,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20, // Adjusted for Khmer title fit
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: friends.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18.0,
              vertical: 12.0,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage(friends[index]['image']),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        friends[index]['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        friends[index]['phone'],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // FIXED BUTTON WIDTH
                SizedBox(
                  height: 34,
                  width: 115, // Increased width to fit "បានណែនាំ"
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero, // Remove internal padding
                      backgroundColor: _isInvited[index]
                          ? Colors.white
                          : Colors.blue,
                      foregroundColor: _isInvited[index]
                          ? Colors.blue
                          : Colors.white,
                      side: const BorderSide(color: Colors.blue, width: 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        _isInvited[index] = !_isInvited[index];
                      });
                    },
                    child: Text(
                      _isInvited[index] ? 'invited'.tr : 'invite'.tr,
                      style: const TextStyle(
                        fontSize:
                            12, // Slightly smaller font to fit longer Khmer words
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
