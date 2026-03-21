import 'package:flutter/material.dart';

class StatusHelper {
  // ១. យកពណ៌អក្សរ
  static Color getTextColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
      case 'application send':
        return const Color(0xff6799fd); // ពណ៌ខៀវ
      case 'accepted':
      case 'application accepted':
        return const Color(0xff50d09b); // ពណ៌បៃតង
      case 'rejected':
      case 'application rejected':
        return const Color(0xfff76b6e); // ពណ៌ក្រហម
      default:
        return Colors.grey;
    }
  }

  // ២. យកពណ៌ Background (ផ្ទៃខាងក្រោយ)
  static Color getBgColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
      case 'application send':
        return const Color(0xffb4ccfe); // ផ្ទៃខៀវខ្ចី
      case 'accepted':
      case 'application accepted':
        return const Color(0xffe9fbef); // ផ្ទៃបៃតងខ្ចី
      case 'rejected':
      case 'application rejected':
        return const Color(0xfffeeaea); // ផ្ទៃក្រហមខ្ចី
      default:
        return Colors.grey.shade200;
    }
  }
}
