import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/meal_detail_controller.dart';

class MealDetailInfoFooter extends GetView<MealDetailController> {
  const MealDetailInfoFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.meal.value;
      return Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.borderLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Counter, Nutrition & Allergen Info',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDarkNavy,
                  ),
                ),
                const SizedBox(height: 8),
                _InfoLine(label: 'Serving Bay', value: data.servingHall),
                const SizedBox(height: 5),
                _InfoLine(label: 'Estimated Energy', value: data.calories),
                const SizedBox(height: 5),
                _InfoLine(label: 'Allergens', value: data.allergens),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton.icon(
              onPressed: () => Get.toNamed(AppRoutes.studentMessFeedback),
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: AppColors.borderLight),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(
                Icons.rate_review_outlined,
                size: 17,
                color: AppColors.textDarkNavy,
              ),
              label: const Text(
                'Submit Feedback for This Meal',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDarkNavy,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}

class _InfoLine extends StatelessWidget {
  final String label;
  final String value;

  const _InfoLine({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 112,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textSlate,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textDarkNavy,
            ),
          ),
        ),
      ],
    );
  }
}
