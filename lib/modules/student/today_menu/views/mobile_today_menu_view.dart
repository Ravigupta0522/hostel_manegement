import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/today_menu_controller.dart';
import '../widgets/today_featured_meal_card.dart';
import '../widgets/today_meal_card.dart';
import '../widgets/today_menu_top_bar.dart';

class MobileTodayMenuView extends GetView<TodayMenuController> {
  const MobileTodayMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: const TodayMenuTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Breakfast
              TodayMealCard(meal: controller.breakfastMeal),
              const SizedBox(height: 16),

              // 2. Chef's Featured Selection (Lunch • Today's Special)
              TodayFeaturedMealCard(meal: controller.lunchFeaturedMeal),
              const SizedBox(height: 16),

              // 3. Evening Snacks
              TodayMealCard(meal: controller.snacksMeal),
              const SizedBox(height: 16),

              // 4. Dinner
              TodayMealCard(meal: controller.dinnerMeal),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
