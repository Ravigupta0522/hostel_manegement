import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class AttendanceRegulationBanner extends StatelessWidget {
  const AttendanceRegulationBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF2FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFC7D2FE)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.verified_user_outlined,
            size: 18,
            color: Color(0xFF1E3A8A),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hostel Attendance Regulation',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDarkNavy,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Hostel Regulation: Minimum 75% biometric attendance is required per semester to retain room allocation and eligibility for room transfer petitions.',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSlate,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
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
