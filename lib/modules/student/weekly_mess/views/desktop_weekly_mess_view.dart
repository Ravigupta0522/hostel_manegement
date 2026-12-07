import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/weekly_mess_controller.dart';
import '../widgets/weekly_day_selector_strip.dart';
import '../widgets/weekly_meal_schedule_card.dart';
import '../widgets/weekly_mess_top_bar.dart';
import '../widgets/weekly_week_switcher_bar.dart';

class DesktopWeeklyMessView extends GetView<WeeklyMessController> {
  const DesktopWeeklyMessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const WeeklyMessTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 4, child: WeeklyWeekSwitcherBar()),
                    SizedBox(width: 20),
                    Expanded(flex: 6, child: WeeklyDaySelectorStrip()),
                  ],
                ),
                const SizedBox(height: 24),
                Obx(() {
                  final day = controller.currentDay;
                  final meals = controller.filteredMeals;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            day.fullDateLabel,
                            style: AppTextStyles.titleMedium.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDarkNavy,
                            ),
                          ),
                          if (day.isToday) ...[
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0E7FF),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: const Text(
                                'Today',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1E3A8A),
                                ),
                              ),
                            ),
                          ],
                          const Spacer(),
                          const Text(
                            'Tap any meal card to view nutrition & allergen details',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSlate,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                if (meals.isNotEmpty)
                                  WeeklyMealScheduleCard(meal: meals[0]),
                                if (meals.length > 2) ...[
                                  const SizedBox(height: 16),
                                  WeeklyMealScheduleCard(meal: meals[2]),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              children: [
                                if (meals.length > 1)
                                  WeeklyMealScheduleCard(meal: meals[1]),
                                if (meals.length > 3) ...[
                                  const SizedBox(height: 16),
                                  WeeklyMealScheduleCard(meal: meals[3]),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                }),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
