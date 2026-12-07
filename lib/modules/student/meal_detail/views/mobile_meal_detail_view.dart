import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/meal_detail_controller.dart';
import '../widgets/meal_detail_about_card.dart';
import '../widgets/meal_detail_hero_section.dart';
import '../widgets/meal_detail_included_card.dart';
import '../widgets/meal_detail_info_footer.dart';
import '../widgets/meal_detail_top_bar.dart';

class MobileMealDetailView extends GetView<MealDetailController> {
  const MobileMealDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: MealDetailTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Hero Photo, Pill, Title & Timing
              MealDetailHeroSection(),
              SizedBox(height: 18),

              // 2. About This Meal
              MealDetailAboutCard(),
              SizedBox(height: 14),

              // 3. Included in This Meal
              MealDetailIncludedCard(),
              SizedBox(height: 14),

              // 4. Counter, Nutrition, Allergens & Feedback shortcut
              MealDetailInfoFooter(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
