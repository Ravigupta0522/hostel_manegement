import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/weekly_mess_controller.dart';

class WeeklyMealScheduleCard extends GetView<WeeklyMessController> {
  final WeeklyMealSlot meal;

  const WeeklyMealScheduleCard({
    super.key,
    required this.meal,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isPureVegFilter = controller.activeFilter.value == 'Pure Veg';
      final dishes = isPureVegFilter
          ? meal.dishes.where((d) => d.isPureVeg).toList()
          : meal.dishes;

      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => controller.openMealDetails(meal),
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
                // Meal Header Row
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF6FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        meal.icon,
                        size: 20,
                        color: const Color(0xFF1D4ED8),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  meal.mealType,
                                  style: AppTextStyles.titleSmall.copyWith(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textDarkNavy,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (meal.specialBadge != null) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.badgeMintBg,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Text(
                                    meal.specialBadge!,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.badgeGreenText,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            meal.timing,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSlate,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 20,
                      color: AppColors.textSlate,
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Dish Chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: dishes.map((dish) {
                    final bgColor = dish.isHighlightGreen
                        ? AppColors.badgeMintBg
                        : const Color(0xFFF1F5F9);
                    final fgColor = dish.isHighlightGreen
                        ? AppColors.badgeGreenText
                        : const Color(0xFF1E293B);

                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        dish.label,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: fgColor,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
