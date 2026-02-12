import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/job_data/job_list.dart';

import '../../data/application_data/joblist.dart';

class SavejobScreem extends StatelessWidget {
  const SavejobScreem({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff8f8f8),
      // backgroundColor: Colors.grey,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Save Job",
                      style: TextStyle(
                        color: Color(0xff191629),
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Delete all",
                      style: TextStyle(fontSize: 20, color: Color(0xffFF9228)),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                // First Container
                ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    Joblist job = Joblist.fromMap(jobList[index]);
                    return Container(
                      width: double.infinity,
                      // height: 280,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: job.logoColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Image.asset(
                                      job.logo,
                                      width: 50,
                                      height: 50,
                                    ),
                                  ),
                                ),
                                //  column indicator
                                SizedBox(
                                  width: 40,
                                  height: 40,
                                  child: GestureDetector(
                                    onTap: () {
                                      showModalBottomSheet(
                                        //  isDismissible: false user can not click outside to close the sheet
                                        // isDismissible: false,
                                        enableDrag: true,

                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.only(
                                                topLeft: Radius.circular(50),
                                                topRight: Radius.circular(50),
                                              ),
                                        ),

                                        context: context,
                                        builder: (context) {
                                          return SizedBox(
                                            width: double.infinity,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 20,
                                                  ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        margin: EdgeInsets.only(
                                                          top: 15,
                                                        ),
                                                        width: 50,
                                                        height: 5,
                                                        decoration:
                                                            BoxDecoration(
                                                              color:
                                                                  Colors.grey,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 20),
                                                  SizedBox(
                                                    width: double.infinity,
                                                    child: Text(
                                                      "Remove from Saved?",
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                        fontSize: 30,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  //  divider
                                                  Divider(
                                                    color: Colors.grey
                                                        .withValues(alpha: 0.5),
                                                    height: 5,
                                                    thickness: 4,
                                                  ),
                                                  SizedBox(height: 20),
                                                  // Job detail
                                                  Container(
                                                    width: double.infinity,
                                                    // height: 280,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        width: 3,
                                                        color: Colors.grey
                                                            .withValues(
                                                              alpha: 0.5,
                                                            ),
                                                        style:
                                                            BorderStyle.solid,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            20,
                                                          ),
                                                      // color: Colors.green,
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 20,
                                                            vertical: 20,
                                                          ),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Container(
                                                                width: 70,
                                                                height: 70,
                                                                decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: job
                                                                      .logoColor,
                                                                ),
                                                                child: Center(
                                                                  child:
                                                                      Image.asset(
                                                                        job.logo,
                                                                        width:
                                                                            50,
                                                                        height:
                                                                            50,
                                                                      ),
                                                                ),
                                                              ),
                                                              // option image
                                                              SizedBox(
                                                                width: 40,
                                                                height: 40,
                                                                child: Image.asset(
                                                                  "assets/images/option.png",
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(height: 15),
                                                          // title
                                                          Text(
                                                            job.title,
                                                            style: TextStyle(
                                                              fontSize: 22,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                          SizedBox(height: 5),
                                                          Text(
                                                            job.company,
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.grey,
                                                              fontSize: 18,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                          ),
                                                          SizedBox(height: 10),
                                                          Row(
                                                            children: [
                                                              Expanded(
                                                                child: buildTextButton(
                                                                  label:
                                                                      "Design",
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 10,
                                                              ),
                                                              Expanded(
                                                                child: buildTextButton(
                                                                  label:
                                                                      "Full time",
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 10,
                                                              ),
                                                              Expanded(
                                                                child: buildTextButton(
                                                                  label:
                                                                      "Senior",
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(height: 10),
                                                          Row(
                                                            children: [
                                                              Text(
                                                                job.time,
                                                                style: TextStyle(
                                                                  fontSize: 18,
                                                                  color: Colors
                                                                      .grey,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                              Spacer(),
                                                              Text(
                                                                "\$${job.salary}",
                                                                style: TextStyle(
                                                                  fontSize: 25,
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                              Text(
                                                                "/MO",
                                                                style: TextStyle(
                                                                  fontSize: 25,
                                                                  color: Colors
                                                                      .grey,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  // Text("Hehe"),
                                                  SizedBox(height: 20),
                                                  // Cancel and remove button
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        // cancel
                                                        child: buildTextButton(
                                                          label: "Cancel",
                                                          fontSize: 20,
                                                          bgColor: Color(
                                                            0xffe9f0ff,
                                                          ),
                                                          textColor: Color(
                                                            0xff3e7dfd,
                                                          ),
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      SizedBox(width: 10),
                                                      // remove
                                                      Expanded(
                                                        child: buildTextButton(
                                                          label: "Yes, Remove",
                                                          fontSize: 20,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          bgColor: Color(
                                                            0xff246cfd,
                                                          ),
                                                          textColor:
                                                              Colors.white,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Image.asset(
                                      "assets/images/option.png",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 15),
                            // title
                            Text(
                              job.title,
                              style: TextStyle(
                                fontSize: 22,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              job.company,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 10),

                            Row(
                              children: [
                                Expanded(
                                  child: buildTextButton(label: "Design"),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: buildTextButton(label: "Full time"),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: buildTextButton(label: "Senior"),
                                ),
                              ],
                            ),
                            // minutes and $15K
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  job.time,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "\$${job.salary}",
                                  style: TextStyle(
                                    fontSize: 25,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "/MO",
                                  style: TextStyle(
                                    fontSize: 25,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 20);
                  },
                  itemCount: jobList.length,
                ),

                // First  Container
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextButton({
    required String label,
    double fontSize = 18,
    Color? bgColor,
    Color? textColor,
    FontWeight? fontWeight,
  }) {
    return Container(
      alignment: Alignment.center,
      // width: 100,
      // height: 50,
      decoration: BoxDecoration(
        color: bgColor ?? Color(0xfff5f5f7),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            color: textColor ?? Colors.black,
            fontWeight: fontWeight ?? FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
