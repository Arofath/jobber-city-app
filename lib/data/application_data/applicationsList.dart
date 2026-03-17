// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class Applicationslist {
  final String jobId;
  String title;
  String company;
  String status;
  String logo;
  Color statusColor;
  Color bgColor;
  double width;
  double height;
  String location;
  String salary;
  String jobType;
  String workStyle;

  Applicationslist({
    required this.jobId,
    required this.title,
    required this.company,
    required this.status,
    required this.logo,
    required this.statusColor,
    required this.bgColor,
    required this.width,
    required this.height,
    required this.location,
    required this.salary,
    required this.jobType,
    required this.workStyle,
  });

  // factory Constructor
  factory Applicationslist.fromMap(Map<String, dynamic> data) {
    return Applicationslist(
      jobId: data["jobId"]?.toString() ?? "",
      title: data["title"]?.toString() ?? "",
      company: data["company"]?.toString() ?? "",
      status: data["status"]?.toString() ?? "",
      logo: data["logo"]?.toString() ?? "",
      statusColor: data["statusColor"] ?? Colors.grey,
      bgColor: data["bgColor"] ?? Colors.white,
      width: data["width"]?.toDouble() ?? 0.0,
      height: data["height"]?.toDouble() ?? 0.0,
      location: data["location"]?.toString() ?? "",
      salary: data["salary"]?.toString() ?? "",
      jobType: data["jobType"]?.toString() ?? "",
      workStyle: data["workStyle"]?.toString() ?? "hehe",
    );
  }
}
