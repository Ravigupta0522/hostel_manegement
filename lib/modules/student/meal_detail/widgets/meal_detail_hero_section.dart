import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/meal_detail_controller.dart';

class MealDetailHeroSection extends GetView<MealDetailController> {
  const MealDetailHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.meal.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Large Rounded Meal Photo
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              width: double.infinity,
              height: 218,
              child: Image.asset(
                data.imageAsset,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFE0E7FF),
                  child: const Center(
                    child: Icon(
                      Icons.restaurant_menu_rounded,
                      size: 48,
                      color: Color(0xFF1E40AF),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Meal Type Pill Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFE0E7FF),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              data.badgeLabel,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E40AF),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Prominent Headline
          Text(
            data.title,
            style: AppTextStyles.titleLarge.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textDarkNavy,
              height: 1.22,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),

          // Date & Time Row
          Row(
            children: [
              const Icon(
                Icons.access_time_rounded,
                size: 15,
                color: AppColors.textSlate,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  data.dateAndTime,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSlate,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
