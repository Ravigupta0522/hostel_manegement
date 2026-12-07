import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/mess_feedback_controller.dart';
import '../widgets/mess_feedback_categories_card.dart';
import '../widgets/mess_feedback_comment_and_submit.dart';
import '../widgets/mess_feedback_meal_date_section.dart';
import '../widgets/mess_feedback_overall_rating_card.dart';
import '../widgets/mess_feedback_top_bar.dart';

class DesktopMessFeedbackView extends GetView<MessFeedbackController> {
  const DesktopMessFeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const MessFeedbackTopBar(),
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
                    // Left Column: Meal/Date & Overall Rating
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MessFeedbackMealDateSection(),
                          SizedBox(height: 18),
                          MessFeedbackOverallRatingCard(),
                        ],
                      ),
                    ),
                    SizedBox(width: 24),
                    // Right Column: Categories & Written Feedback + Submit
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MessFeedbackCategoriesCard(),
                          SizedBox(height: 18),
                          MessFeedbackCommentAndSubmit(),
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
