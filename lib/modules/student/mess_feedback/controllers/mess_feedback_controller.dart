import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/app_routes.dart';
import '../../feedback_history/controllers/feedback_history_controller.dart';

class MessFeedbackEntry {
  final String meal;
  final String dateLabel;
  final int overallRating;
  final Map<String, int> categoryRatings;
  final String comment;

  const MessFeedbackEntry({
    required this.meal,
    required this.dateLabel,
    required this.overallRating,
    required this.categoryRatings,
    required this.comment,
  });
}

class MessFeedbackController extends GetxController {
  static const List<String> meals = [
    'Breakfast',
    'Lunch',
    'Evening Snacks',
    'Dinner',
  ];

  static const List<String> categoryNames = [
    'Food Quality',
    'Taste',
    'Food Quantity',
    'Cleanliness',
    'Serving Experience',
  ];

  final RxString selectedMeal = 'Lunch'.obs;
  final Rx<DateTime> selectedDate = DateTime(2026, 10, 11).obs;
  final RxString selectedDateLabel = 'Friday, 11 Oct 2026'.obs;
  final RxInt overallRating = 4.obs;

  final RxMap<String, int> categoryRatings = <String, int>{
    'Food Quality': 4,
    'Taste': 5,
    'Food Quantity': 4,
    'Cleanliness': 4,
    'Serving Experience': 5,
  }.obs;

  final TextEditingController commentController = TextEditingController();

  final RxList<MessFeedbackEntry> feedbackHistory = <MessFeedbackEntry>[
    const MessFeedbackEntry(
      meal: 'Dinner',
      dateLabel: 'Thursday, 10 Oct 2026',
      overallRating: 5,
      categoryRatings: {
        'Food Quality': 5,
        'Taste': 5,
        'Food Quantity': 4,
        'Cleanliness': 5,
        'Serving Experience': 5,
      },
      comment: 'Palak Paneer and yellow dal were freshly prepared and served hot.',
    ),
    const MessFeedbackEntry(
      meal: 'Lunch',
      dateLabel: 'Wednesday, 9 Oct 2026',
      overallRating: 4,
      categoryRatings: {
        'Food Quality': 4,
        'Taste': 4,
        'Food Quantity': 4,
        'Cleanliness': 5,
        'Serving Experience': 4,
      },
      comment: 'Good portion sizes and clean dining tables.',
    ),
  ].obs;

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }

  void selectMeal(String meal) {
    selectedMeal.value = meal;
  }

  void setOverallRating(int rating) {
    overallRating.value = rating;
  }

  void setCategoryRating(String category, int rating) {
    categoryRatings[category] = rating;
  }

  String get ratingBadgeText {
    final score = overallRating.value;
    final label = switch (score) {
      5 => 'Excellent',
      4 => 'Good',
      3 => 'Average',
      2 => 'Fair',
      _ => 'Needs Improvement',
    };
    return '$score.0 / 5.0 • $label';
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2025, 1, 1),
      lastDate: DateTime(2027, 12, 31),
      builder: (ctx, child) {
        return Theme(
          data: Theme.of(ctx).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryBlue,
              onPrimary: Colors.white,
              onSurface: AppColors.textDarkNavy,
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );

    if (picked != null) {
      selectedDate.value = picked;
      selectedDateLabel.value = _formatDate(picked);
    }
  }

  String _formatDate(DateTime date) {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final weekday = weekdays[date.weekday - 1];
    final month = months[date.month - 1];
    return '$weekday, ${date.day} $month ${date.year}';
  }

  void showHistorySheet() {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.78),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
        decoration: const BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFCBD5E1),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Feedback History',
                        style: AppTextStyles.titleMedium.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Obx(
                        () => Text(
                          '${feedbackHistory.length} submitted reviews',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.textSlate,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Flexible(
              child: Obx(
                () => ListView.separated(
                  shrinkWrap: true,
                  itemCount: feedbackHistory.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, idx) {
                    final item = feedbackHistory[idx];
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.fieldBgLight,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.softBlue,
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Text(
                                  item.meal,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryBlue,
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    size: 16,
                                    color: AppColors.primaryBlue,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${item.overallRating}.0 / 5.0',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textDarkNavy,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.dateLabel,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSlate,
                            ),
                          ),
                          if (item.comment.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              item.comment,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textDarkNavy,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void submitFeedback() {
    final comment = commentController.text.trim();
    final entry = MessFeedbackEntry(
      meal: selectedMeal.value,
      dateLabel: selectedDateLabel.value,
      overallRating: overallRating.value,
      categoryRatings: Map<String, int>.from(categoryRatings),
      comment: comment,
    );

    feedbackHistory.insert(0, entry);
    final shortDate = entry.dateLabel.contains(', ')
        ? entry.dateLabel.split(', ').last
        : entry.dateLabel;
    FeedbackHistoryController.addRecord(
      FeedbackHistoryRecord(
        dateLabel: shortDate,
        mealType: entry.meal == 'Evening Snacks' ? 'Snacks' : entry.meal,
        rating: entry.overallRating.toDouble(),
        comment: entry.comment.isNotEmpty
            ? entry.comment
            : 'Submitted rating for ${entry.meal}.',
        status: 'Submitted',
        categoryRatings: entry.categoryRatings,
      ),
    );
    commentController.clear();

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
        decoration: const BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFCBD5E1),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: 54,
                height: 54,
                decoration: const BoxDecoration(
                  color: AppColors.badgeMintBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 30,
                  color: AppColors.badgeGreenText,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Feedback Submitted!',
                style: AppTextStyles.titleMedium.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDarkNavy,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Thank you for sharing your review for ${entry.meal} on ${entry.dateLabel} ($ratingBadgeText).',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textSlate,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.back();
                        Get.offNamed(AppRoutes.studentFeedbackHistory);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        side: const BorderSide(color: AppColors.borderLight),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'View History',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Done',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }
}
