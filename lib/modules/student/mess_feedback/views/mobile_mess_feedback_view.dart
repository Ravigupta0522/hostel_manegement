import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/mess_feedback_controller.dart';
import '../widgets/mess_feedback_categories_card.dart';
import '../widgets/mess_feedback_comment_and_submit.dart';
import '../widgets/mess_feedback_meal_date_section.dart';
import '../widgets/mess_feedback_overall_rating_card.dart';
import '../widgets/mess_feedback_top_bar.dart';

class MobileMessFeedbackView extends GetView<MessFeedbackController> {
  const MobileMessFeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: MessFeedbackTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Select Meal & Select Date
              MessFeedbackMealDateSection(),
              SizedBox(height: 16),

              // 2. Overall Food Rating Card
              MessFeedbackOverallRatingCard(),
              SizedBox(height: 16),

              // 3. Feedback Categories Card
              MessFeedbackCategoriesCard(),
              SizedBox(height: 18),

              // 4. Written Feedback & Submit Button
              MessFeedbackCommentAndSubmit(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
