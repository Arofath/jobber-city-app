import 'package:flutter/material.dart';

class JobTypeWidget extends StatelessWidget {
  const JobTypeWidget({super.key, required this.jobType});

  final String jobType;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          width: 0.5,
          color: Color(0xff757575),
          strokeAlign: 0,
        ),
      ),
      child: Text(
        jobType,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    );
  }
}
