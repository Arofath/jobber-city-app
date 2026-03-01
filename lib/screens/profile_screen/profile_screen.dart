import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';

class ProfileScreen2 extends StatefulWidget {
  const ProfileScreen2({super.key});

  @override
  State<ProfileScreen2> createState() => _ProfileScreen2State();
}

class _ProfileScreen2State extends State<ProfileScreen2> {
  // ទាញយក AuthController ដែលមានស្រាប់
  final _authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => _authController.logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      // ប្រើ Obx ដើម្បីស្តាប់ការផ្លាស់ប្តូរទិន្នន័យក្នុង Controller
      body: Obx(() {
        final profile = _authController.profileData.value;
        final auth = _authController.authData.value;

        // បង្ហាញ Loading បើមិនទាន់មានទិន្នន័យ
        if (profile == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // ១. បង្ហាញរូបភាព Profile
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage:
                      (profile.photoUrl != null && profile.photoUrl!.isNotEmpty)
                      ? NetworkImage(profile.photoUrl!)
                      : const NetworkImage(
                              'https://images.icon-icons.com/1378/PNG/512/avatardefault_92824.png',
                            )
                            as ImageProvider,
                ),
              ),
              const SizedBox(height: 20),

              // ២. បង្ហាញឈ្មោះ និងអ៊ីមែល
              Text(
                profile.firstName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                auth?.email ?? '',
                style: TextStyle(color: Colors.grey[600]),
              ),

              const Divider(height: 40),

              // ៣. បង្ហាញព័ត៌មានផ្សេងៗ (ឧទាហរណ៍៖ Auth Type)
              ListTile(
                leading: const Icon(Icons.verified_user),
                title: const Text("Login via"),
                trailing: Text(auth?.authType.toUpperCase() ?? ''),
              ),

              // អ្នកអាចបន្ថែម ListTile សម្រាប់ Gender, DOB តាមម៉ូដែលរបស់អ្នក
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Gender"),
                trailing: Text(profile.gender ?? 'Not set'),
              ),
            ],
          ),
        );
      }),
    );
  }
}
