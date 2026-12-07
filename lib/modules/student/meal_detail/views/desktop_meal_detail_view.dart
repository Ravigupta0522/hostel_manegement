import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/meal_detail_controller.dart';
import '../widgets/meal_detail_about_card.dart';
import '../widgets/meal_detail_hero_section.dart';
import '../widgets/meal_detail_included_card.dart';
import '../widgets/meal_detail_info_footer.dart';
import '../widgets/meal_detail_top_bar.dart';

class DesktopMealDetailView extends GetView<MealDetailController> {
  const DesktopMealDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const MealDetailTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: const SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column: Hero Photo + Badge + Headline
                    Expanded(
                      flex: 5,
                      child: MealDetailHeroSection(),
                    ),
                    SizedBox(width: 24),
                    // Right Column: About + Included + Counters & Feedback
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          MealDetailAboutCard(),
                          SizedBox(height: 16),
                          MealDetailIncludedCard(),
                          SizedBox(height: 16),
                          MealDetailInfoFooter(),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
