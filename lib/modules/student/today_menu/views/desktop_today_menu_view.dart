import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/today_menu_controller.dart';
import '../widgets/today_featured_meal_card.dart';
import '../widgets/today_meal_card.dart';
import '../widgets/today_menu_top_bar.dart';

class DesktopTodayMenuView extends GetView<TodayMenuController> {
  const DesktopTodayMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const TodayMenuTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column: Featured Lunch + Evening Snacks
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          TodayFeaturedMealCard(
                            meal: controller.lunchFeaturedMeal,
                          ),
                          const SizedBox(height: 18),
                          TodayMealCard(meal: controller.snacksMeal),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    // Right Column: Breakfast + Dinner
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          TodayMealCard(meal: controller.breakfastMeal),
                          const SizedBox(height: 18),
                          TodayMealCard(meal: controller.dinnerMeal),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
