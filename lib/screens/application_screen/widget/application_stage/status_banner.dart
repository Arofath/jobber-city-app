import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';

class StatusBanner extends StatelessWidget {
  final Applicationslist args;
  const StatusBanner({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: args.statusColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            args.status,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: args.statusColor,
            ),
          ),
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              color: args.bgColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text(
              'Active',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: args.statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
