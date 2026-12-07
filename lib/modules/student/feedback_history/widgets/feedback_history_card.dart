import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/feedback_history_controller.dart';

class FeedbackHistoryCard extends GetView<FeedbackHistoryController> {
  final FeedbackHistoryRecord record;

  const FeedbackHistoryCard({
    super.key,
    required this.record,
  });

  @override
  Widget build(BuildContext context) {
    final badgeBg = record.isReviewed
        ? const Color(0xFFDBEAFE)
        : AppColors.badgeMintBg;
    final badgeFg = record.isReviewed
        ? const Color(0xFF1D4ED8)
        : AppColors.badgeGreenText;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => controller.showRecordDetails(record),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderLight),
            boxShadow: const [
              BoxShadow(
                color: Color(0x05000000),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date + Meal & Status Pill
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '${record.dateLabel} • ${record.mealType}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSlate,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      record.status,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: badgeFg,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Stars + Numeric Rating
              Row(
                children: [
                  ...List.generate(5, (idx) {
                    final pos = idx + 1;
                    IconData icon;
                    Color color;
                    if (record.rating >= pos) {
                      icon = Icons.star_rounded;
                      color = const Color(0xFF1E3A8A);
                    } else if (record.rating >= pos - 0.5) {
                      icon = Icons.star_half_rounded;
                      color = const Color(0xFF1E3A8A);
                    } else {
                      icon = Icons.star_outline_rounded;
                      color = const Color(0xFFCBD5E1);
                    }
                    return Padding(
                      padding: const EdgeInsets.only(right: 3),
                      child: Icon(icon, size: 19, color: color),
                    );
                  }),
                  const SizedBox(width: 6),
                  Text(
                    '${record.rating.toStringAsFixed(1)} / 5.0',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDarkNavy,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Review Comment
              Text(
                record.comment.isNotEmpty
                    ? record.comment
                    : 'Rated ${record.rating.toStringAsFixed(1)} out of 5 stars.',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF334155),
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
