import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/feedback_history_controller.dart';

class FeedbackHistoryFilterStrip extends GetView<FeedbackHistoryController> {
  const FeedbackHistoryFilterStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: Obx(() {
        final selected = controller.selectedFilter.value;
        // Touch records.length to keep All (N) reactive
        controller.records.length;

        return ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: FeedbackHistoryController.filters.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, idx) {
            final filter = FeedbackHistoryController.filters[idx];
            final isSelected = selected == filter;
            return InkWell(
              onTap: () => controller.setFilter(filter),
              borderRadius: BorderRadius.circular(100),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF1E3A8A)
                      : AppColors.backgroundWhite,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF1E3A8A)
                        : AppColors.borderLight,
                  ),
                ),
                child: Center(
                  child: Text(
                    controller.filterLabel(filter),
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                      color:
                          isSelected ? Colors.white : AppColors.textDarkNavy,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
