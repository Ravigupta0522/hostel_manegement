import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/mess_feedback_controller.dart';

class MessFeedbackCategoriesCard extends GetView<MessFeedbackController> {
  const MessFeedbackCategoriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Text(
            'Feedback Categories',
            style: AppTextStyles.titleSmall.copyWith(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: AppColors.textDarkNavy,
            ),
          ),
          const SizedBox(height: 8),
          Obx(() {
            const categories = MessFeedbackController.categoryNames;
            return Column(
              children: List.generate(categories.length, (idx) {
                final category = categories[idx];
                final currentRating = controller.categoryRatings[category] ?? 4;
                final isLast = idx == categories.length - 1;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              category,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textDarkNavy,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(5, (starIdx) {
                              final star = starIdx + 1;
                              final filled = star <= currentRating;
                              return InkWell(
                                onTap: () => controller.setCategoryRating(
                                  category,
                                  star,
                                ),
                                borderRadius: BorderRadius.circular(14),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                    vertical: 2,
                                  ),
                                  child: Icon(
                                    filled
                                        ? Icons.star_rounded
                                        : Icons.star_outline_rounded,
                                    size: 20,
                                    color: filled
                                        ? const Color(0xFF1D4ED8)
                                        : const Color(0xFFCBD5E1),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                    if (!isLast)
                      const Divider(height: 1, color: AppColors.divider),
                  ],
                );
              }),
            );
          }),
        ],
      ),
    );
  }
}
