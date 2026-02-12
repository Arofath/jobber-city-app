// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class Joblist {
  String logo;
  Color logoColor;
  String title;
  String company;

  String time;
  String salary;
  Joblist({
    required this.logo,
    required this.logoColor,
    required this.title,
    required this.company,
    required this.time,
    required this.salary,
  });

  //factory constructor
  factory Joblist.fromMap(Map<String, dynamic> data) {
    return Joblist(
      logo: data["logo"] ?? "",
      logoColor: data["logoColor"] ?? "",
      title: data["title"] ?? "",
      company: data["company"] ?? "",
      time: data["time"] ?? "",
      salary: data["salary"] ?? "",
    );
  }
}
