import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class MessTimingsInfoCard extends StatelessWidget {
  const MessTimingsInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                size: 16,
                color: AppColors.textSlate,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Mess Timings & Information',
                  style: AppTextStyles.titleSmall.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDarkNavy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildTimingPair('Breakfast', '7:30 – 9:30 AM'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTimingPair('Lunch', '12:30 – 2:30 PM'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildTimingPair('Evening Snacks', '5:00 – 6:15 PM'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTimingPair('Dinner', '8:00 – 10:00 PM'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          const SizedBox(height: 10),
          const Text(
            'Actual timings are configured by the hostel admin.',
            style: TextStyle(
              fontSize: 10.5,
              color: AppColors.textSlate,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimingPair(String label, String time) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSlate,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          flex: 6,
          child: Text(
            time,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textDarkNavy,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
