import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/feedback_history_controller.dart';
import '../widgets/feedback_history_card.dart';
import '../widgets/feedback_history_filter_strip.dart';
import '../widgets/feedback_history_top_bar.dart';

class DesktopFeedbackHistoryView extends GetView<FeedbackHistoryController> {
  const DesktopFeedbackHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const FeedbackHistoryTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(child: FeedbackHistoryFilterStrip()),
                    const SizedBox(width: 16),
                    SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: controller.submitNewFeedback,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E3A8A),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.rate_review_outlined, size: 17),
                        label: const Text(
                          'Submit New Feedback',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Obx(() {
                    final list = controller.filteredRecords;
                    if (list.isEmpty) {
                      return Center(
                        child: Text(
                          'No feedback entries found for ${controller.selectedFilter.value}.',
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: AppColors.textSlate,
                          ),
                        ),
                      );
                    }

                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: list
                            .map(
                              (record) => SizedBox(
                                width: 488,
                                child: FeedbackHistoryCard(record: record),
                              ),
                            )
                            .toList(),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
