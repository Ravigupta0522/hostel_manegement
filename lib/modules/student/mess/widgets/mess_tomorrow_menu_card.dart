import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/app_routes.dart';
import '../../meal_detail/controllers/meal_detail_controller.dart';
import '../controllers/student_mess_controller.dart';

class MessTomorrowMenuCard extends GetView<StudentMessController> {
  const MessTomorrowMenuCard({super.key});

  @override
  Widget build(BuildContext context) {
    final items = controller.tomorrowMenuItems;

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
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Tomorrow's Menu",
                      style: AppTextStyles.titleSmall.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDarkNavy,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Obx(
                      () => Text(
                        controller.tomorrowDateLabel.value,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textSlate,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () => controller.showFullMenuSheet(isTomorrow: true),
                borderRadius: BorderRadius.circular(6),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View Full Menu',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 13,
                        color: AppColors.textDarkNavy,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 12),

          // Meal Rows
          ...List.generate(items.length, (idx) {
            final m = items[idx];
            final isLast = idx == items.length - 1;
            final mealName = m['meal'] ?? '';
            final timing = m['time'] ?? '';
            final dishesText = m['items'] ?? '';
            final dishList = dishesText
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () => Get.toNamed(
                    AppRoutes.studentMealDetail,
                    arguments: MealDetailData(
                      badgeLabel: '$mealName • Tomorrow',
                      title: dishList.isNotEmpty ? dishList.first : mealName,
                      dateAndTime:
                          '${controller.tomorrowDateLabel.value} • $timing',
                      imageAsset: MealDetailData.imageForMealType(mealName),
                      aboutText:
                          'Scheduled $mealName menu at ${controller.hallName.value}: $dishesText.',
                      includedItems: dishList,
                      calories: '~600 kcal',
                      servingHall: controller.hallName.value,
                      allergens: 'Check counter signage for allergen notices',
                    ),
                  ),
                  borderRadius: BorderRadius.circular(10),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                mealName,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textDarkNavy,
                                ),
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  timing,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textSlate,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  size: 16,
                                  color: AppColors.textSlate,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          dishesText,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.textSlate,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (!isLast) ...[
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: AppColors.divider),
                  const SizedBox(height: 12),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }
}
