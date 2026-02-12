import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';

class ApplicationStage extends StatefulWidget {
  const ApplicationStage({super.key});

  @override
  State<ApplicationStage> createState() => _ApplicationStageState();
}

class _ApplicationStageState extends State<ApplicationStage> {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Applicationslist;
    // print("Argument ${args.title}");
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Application Stages",
          style: TextStyle(
            fontSize: 25,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15),
            Container(
              width: double.infinity,
              height: 370,
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(
                  color: Colors.grey,
                  width: 2,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 15),
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            border: Border.all(
                              width: 2,
                              color: Colors.black.withValues(alpha: 0.6),
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Image.asset(
                              args.logo,
                              width: 70,
                              height: 70,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    // Title
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        textAlign: TextAlign.center,
                        args.title,
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // SizedBox(height: 5),
                    // company
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        textAlign: TextAlign.center,
                        args.company,
                        style: TextStyle(
                          fontSize: 22,
                          color: Color(0xff4783fd),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    // Divider
                    Container(
                      width: double.infinity,
                      height: 2,
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.6),
                      ),
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,

                      child: Text(
                        textAlign: TextAlign.center,
                        args.location,
                        style: TextStyle(
                          fontSize: 23,
                          color: Colors.black.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                    SizedBox(height: 2),
                    // salary
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        args.salary,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          color: Color(0xff4783fd),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    // jobType and workStyle
                    Center(
                      child: Container(
                        width: MediaQuery.of(context).size.width / 2,
                        // height: 30,
                        decoration: BoxDecoration(color: Colors.transparent),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                child: Text(
                                  args.jobType,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                child: Text(
                                  args.workStyle,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // divider
            SizedBox(height: 25),
            Container(
              width: double.infinity,
              height: 3,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
              ),
            ),
            SizedBox(height: 10),

            Container(
              width: double.infinity,
              alignment: Alignment.center,
              child: Text(
                "Your Application Status",
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // status
            SizedBox(height: 15),
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: 60,
              decoration: BoxDecoration(
                color: args.bgColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                args.status,
                style: TextStyle(
                  fontSize: 25,
                  color: args.statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Spacer(),
            Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(bottom: 30),
              width: double.infinity,
              height: 60,
              decoration: BoxDecoration(
                color: Color(0xff3162c8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Waiting...",
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
