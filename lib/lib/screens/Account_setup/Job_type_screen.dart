import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:iconsax/iconsax.dart';
import 'package:jobber_city_app/lib/screens/Account_setup/skill_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class JobTypeScreen extends StatefulWidget {
  const JobTypeScreen({super.key});

  @override
  State<JobTypeScreen> createState() => _JobTypeScreenState();
}

class _JobTypeScreenState extends State<JobTypeScreen> {
  String? isSelected = "job";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColors.black,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Image(
                image: AssetImage("assets/logos/JBC_logo.png"),
                width: MediaQuery.of(context).size.width * 6,
                height: 200,
              ),
              Text(
                "Choose Your Job Type ",
                style: TextStyle(
                  color: GColors.TextPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                "Choose Whether you are looking for a job or\nyou are on organization/company that needs\nemployees.",
                style: TextStyle(color: GColors.TextPrimary, fontSize: 15),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: GSizes.defaultSpace),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => isSelected = "job"),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: GColors.accent,
                        border: Border.all(
                          color: isSelected == "job"
                              ? GColors.buttonprimary
                              : Colors.transparent,
                          width: isSelected == "job"
                              ? 3
                              : 2, // Slight width change animation
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          AnimatedScale(
                            scale: isSelected == "job" ? 1.2 : 1.0,
                            duration: Duration(milliseconds: 300),
                            child: Icon(
                              Icons.work_history,
                              color: isSelected == "job"
                                  ? GColors.buttonprimary
                                  : Colors.grey,
                            ),
                          ),
                          Text("Find a Job"),
                          Text(
                            "I want to find a\n job for me",
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 20),

                  GestureDetector(
                    onTap: () => setState(() => isSelected = "employee"),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: GColors.accent,
                        border: Border.all(
                          color: isSelected == "employee"
                              ? GColors.buttonprimary
                              : Colors.transparent,
                          width: isSelected == "employee" ? 3 : 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          AnimatedScale(
                            scale: isSelected == "employee" ? 1.2 : 1.0,
                            duration: Duration(milliseconds: 300),
                            child: Icon(
                              Iconsax.user,
                              color: isSelected == "employee"
                                  ? GColors.buttonprimary
                                  : Colors.grey,
                            ),
                          ),
                          Text("Find an employee"),
                          Text(
                            "I want to find an\n employees.",
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: GSizes.defaultSpace),
              SizedBox(
                height: 55,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.to(() => SkillScreen()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: GColors.buttonprimary,
                  ),
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      color: GColors.lightContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
