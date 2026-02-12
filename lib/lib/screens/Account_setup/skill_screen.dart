import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:jobber_city_app/lib/screens/Account_setup/fill_profile_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';

class SkillScreen extends StatefulWidget {
  const SkillScreen({super.key});

  @override
  State<SkillScreen> createState() => _SkillScreenState();
}

class _SkillScreenState extends State<SkillScreen> {
  final List<String> skill = [
    "Information Technology and Software",
    "Graphic Design ",
    "Archeticture and Engineering",
    "Content Creator",
    "Account and Finance",
    "Management and Consultantcy",
    "Sale and Maketing",
    "Database Administator",
    "CyberSecurity Analyst",
    "AI Machine Learning",
  ];
  String? isSelected = "Information Technology";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColors.black,
      appBar: AppBar(
        title: Text(
          "What Is Your Expertise",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: Text(
              "Please Select Your Field Of Expertise",
              style: TextStyle(
                color: GColors.TextPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: skill.length,
              itemBuilder: (context, index) {
                final currentSkill = skill[index];
                final bool isThisSelected = isSelected == currentSkill;

                return GestureDetector(
                  onTap: () => setState(() {
                    isSelected = currentSkill;
                  }),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    decoration: BoxDecoration(
                      color: isThisSelected
                          ? GColors.borderprimary.withOpacity(0.1)
                          : GColors.accent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: AnimatedScale(
                        scale: isThisSelected ? 1.0 : 0.0,
                        duration: Duration(milliseconds: 300),
                        child: Icon(
                          Icons.verified,
                          color: GColors.borderprimary,
                        ),
                      ),
                      title: Text(
                        currentSkill,
                        style: TextStyle(
                          color: isThisSelected
                              ? GColors.borderprimary
                              : GColors.TextPrimary,
                          fontWeight: isThisSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      print("Selected Skill = $skill");
                      Get.to(() => FillProfileScreen());
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: GColors.borderprimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                    ),
                    child: Text(
                      "Continue",
                      style: TextStyle(
                        color: GColors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
