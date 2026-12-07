import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/app_routes.dart';

class FeedbackHistoryRecord {
  final String dateLabel;
  final String mealType;
  final double rating;
  final String comment;
  final String status;
  final Map<String, int> categoryRatings;
  final String? adminReply;

  const FeedbackHistoryRecord({
    required this.dateLabel,
    required this.mealType,
    required this.rating,
    required this.comment,
    required this.status,
    required this.categoryRatings,
    this.adminReply,
  });

  bool get isReviewed => status.toLowerCase().contains('reviewed');
}

class FeedbackHistoryController extends GetxController {
  static const List<String> filters = [
    'All',
    'Breakfast',
    'Lunch',
    'Snacks',
    'Dinner',
  ];

  static final List<FeedbackHistoryRecord> _defaultRecords = [
    const FeedbackHistoryRecord(
      dateLabel: '11 Oct 2026',
      mealType: 'Lunch',
      rating: 4.5,
      comment:
          'The Friday Special Biryani was well-cooked and flavorful. Raita was fresh and chilled.',
      status: 'Submitted',
      categoryRatings: {
        'Food Quality': 5,
        'Taste': 5,
        'Food Quantity': 4,
        'Cleanliness': 4,
        'Serving Experience': 5,
      },
    ),
    const FeedbackHistoryRecord(
      dateLabel: '09 Oct 2026',
      mealType: 'Dinner',
      rating: 3.0,
      comment:
          'Phulkas were slightly dry today, though the Dal Tadka tasted great.',
      status: 'Reviewed by Mess Admin',
      categoryRatings: {
        'Food Quality': 3,
        'Taste': 4,
        'Food Quantity': 3,
        'Cleanliness': 4,
        'Serving Experience': 3,
      },
      adminReply:
          'Thank you for letting us know. Hot-case foil covers & extra ghee brushing have been added at the evening tawa counter.',
    ),
    const FeedbackHistoryRecord(
      dateLabel: '06 Oct 2026',
      mealType: 'Breakfast',
      rating: 5.0,
      comment:
          'Masala Dosa and sambar were hot and crispy. Very good morning service.',
      status: 'Submitted',
      categoryRatings: {
        'Food Quality': 5,
        'Taste': 5,
        'Food Quantity': 5,
        'Cleanliness': 5,
        'Serving Experience': 5,
      },
    ),
    const FeedbackHistoryRecord(
      dateLabel: '03 Oct 2026',
      mealType: 'Snacks',
      rating: 4.0,
      comment:
          'Crispy samosas with mint chutney were served warm and fresh on time.',
      status: 'Reviewed by Mess Admin',
      categoryRatings: {
        'Food Quality': 4,
        'Taste': 4,
        'Food Quantity': 4,
        'Cleanliness': 4,
        'Serving Experience': 4,
      },
      adminReply: 'Glad you enjoyed the evening tea-time batch!',
    ),
  ];

  // Shared reactive store so newly submitted reviews in MessFeedback appear here immediately
  static final RxList<FeedbackHistoryRecord> sharedRecords =
      <FeedbackHistoryRecord>[..._defaultRecords].obs;

  static void resetDefaults() {
    sharedRecords.assignAll(_defaultRecords);
  }

  static void addRecord(FeedbackHistoryRecord record) {
    sharedRecords.insert(0, record);
  }

  final RxString selectedFilter = 'All'.obs;

  RxList<FeedbackHistoryRecord> get records => sharedRecords;

  List<FeedbackHistoryRecord> get filteredRecords {
    final filter = selectedFilter.value;
    if (filter == 'All') {
      return sharedRecords.toList();
    }
    return sharedRecords.where((item) {
      if (filter == 'Snacks') {
        return item.mealType.toLowerCase().contains('snack');
      }
      return item.mealType.toLowerCase() == filter.toLowerCase();
    }).toList();
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  String filterLabel(String filter) {
    if (filter == 'All') {
      return 'All (${sharedRecords.length})';
    }
    return filter;
  }

  void submitNewFeedback() {
    if (Get.previousRoute == AppRoutes.studentMessFeedback) {
      Get.back();
      return;
    }
    Get.toNamed(AppRoutes.studentMessFeedback);
  }

  void showRecordDetails(FeedbackHistoryRecord record) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        decoration: const BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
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
                      child: Text(
                        '${record.dateLabel} • ${record.mealType}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSlate,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: record.isReviewed
                            ? const Color(0xFFDBEAFE)
                            : AppColors.badgeMintBg,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        record.status,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: record.isReviewed
                              ? const Color(0xFF1D4ED8)
                              : AppColors.badgeGreenText,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Rated ${record.rating.toStringAsFixed(1)} / 5.0',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDarkNavy,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  record.comment,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF334155),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.fieldBgLight,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Category Breakdown',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...record.categoryRatings.entries.map(
                        (entry) => Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                entry.key,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSlate,
                                ),
                              ),
                              Text(
                                '${entry.value}.0 / 5',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (record.adminReply != null &&
                    record.adminReply!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFDBEAFE)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Mess Admin Response',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1E3A8A),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          record.adminReply!,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF1E40AF),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.back(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3A8A),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }
}
