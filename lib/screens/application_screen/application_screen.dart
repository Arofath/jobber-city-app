import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/data/ds/applications.dart';
import 'package:jobber_city_app/routes/app_routes.dart';

class ApplicationScreen extends StatelessWidget {
  const ApplicationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController textController = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // top
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Application",
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // hamburger Icon
                      Image.asset(
                        "assets/images/hamburger.png",
                        width: 30,
                        height: 30,
                        color: Colors.black.withValues(alpha: 0.5),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  // Search
                  TextField(
                    controller: textController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey.withValues(alpha: 0.3),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Image.asset("assets/images/search-icon.png"),
                      ),
                      hintText: "Search",
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.transparent,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 3,
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  SizedBox(height: 25),

                  ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,

                    itemBuilder: (context, index) {
                      Applicationslist application = Applicationslist.fromMap(
                        applicationData[index],
                      );
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            alignment: Alignment.center,
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey,
                                width: 2,
                                style: BorderStyle.solid,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Image.asset(
                              application.logo,
                              width: application.width,
                              height: application.height,
                              // fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 20),
                          // info
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                application.title,
                                style: TextStyle(
                                  fontSize: 25,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              // SizedBox(height: 5),
                              Text(
                                application.company,
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black.withValues(alpha: 0.6),
                                ),
                              ),
                              SizedBox(height: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: application.bgColor.withValues(
                                    alpha: 0.5,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 10,
                                  ),
                                  child: Text(
                                    application.status,
                                    style: TextStyle(
                                      fontSize: 17,
                                      color: application.statusColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          // Arrow Icon
                          GestureDetector(
                            onTap: () {
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushNamed(
                                AppRoutes.ApplicationStage,
                                arguments: application,
                              );
                            },
                            child: Image.asset(
                              "assets/images/icon_forward.png",
                              width: 35,
                              height: 35,
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Column(
                        children: [
                          SizedBox(height: 25),
                          Container(
                            height: 3,
                            color: Colors.grey.withValues(alpha: 0.5),
                          ),
                          SizedBox(height: 25),
                        ],
                      );
                    },
                    itemCount: applicationData.length,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
