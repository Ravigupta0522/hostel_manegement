import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/weekly_mess_controller.dart';
import '../widgets/weekly_day_selector_strip.dart';
import '../widgets/weekly_meal_schedule_card.dart';
import '../widgets/weekly_mess_top_bar.dart';
import '../widgets/weekly_week_switcher_bar.dart';

class MobileWeeklyMessView extends GetView<WeeklyMessController> {
  const MobileWeeklyMessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: const WeeklyMessTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Week Range Switcher Bar
              const WeeklyWeekSwitcherBar(),
              const SizedBox(height: 14),

              // 2. Day Selector Strip (Mon 07 .. Sun 13)
              const WeeklyDaySelectorStrip(),
              const SizedBox(height: 18),

              // 3. Selected Date Heading + Helper Text
              Obx(() {
                final day = controller.currentDay;
                final meals = controller.filteredMeals;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            day.fullDateLabel,
                            style: AppTextStyles.titleSmall.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDarkNavy,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (day.isToday) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE0E7FF),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: const Text(
                              'Today',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E3A8A),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Tap any meal card to view nutrition & allergen details',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSlate,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 4. Meal Schedule Cards
                    ...meals.map(
                      (meal) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: WeeklyMealScheduleCard(meal: meal),
                      ),
                    ),
                  ],
                );
              }),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
