import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/student_notices_controller.dart';

class NoticesFilterSection extends GetView<StudentNoticesController> {
  const NoticesFilterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search Input
        Container(
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Obx(() {
            final hasQuery = controller.searchQuery.value.isNotEmpty;
            return TextField(
              controller: controller.searchController,
              onChanged: controller.updateSearch,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppColors.textDarkNavy,
              ),
              decoration: InputDecoration(
                hintText: 'Search notices...',
                hintStyle: const TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textMuted,
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  size: 19,
                  color: AppColors.textSlate,
                ),
                suffixIcon: hasQuery
                    ? IconButton(
                        onPressed: controller.clearSearch,
                        icon: const Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: AppColors.textSlate,
                        ),
                      )
                    : null,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            );
          }),
        ),
        const SizedBox(height: 12),

        // Category Chips Strip
        SizedBox(
          height: 36,
          child: Obx(() {
            final selectedCat = controller.selectedCategory.value;
            return ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: StudentNoticesController.categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, idx) {
                final cat = StudentNoticesController.categories[idx];
                final isSelected = selectedCat == cat;
                return InkWell(
                  onTap: () => controller.setCategory(cat),
                  borderRadius: BorderRadius.circular(100),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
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
                        cat,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textDarkNavy,
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ),
        const SizedBox(height: 12),

        // Priority & Read-Filter Dropdown Row
        Row(
          children: [
            Expanded(
              child: Obx(
                () => _FilterDropdownBox(
                  value: controller.selectedPriority.value,
                  items: StudentNoticesController.priorities,
                  onChanged: (val) {
                    if (val != null) controller.setPriority(val);
                  },
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Obx(
                () => _FilterDropdownBox(
                  value: controller.selectedReadFilter.value,
                  items: StudentNoticesController.readFilters,
                  onChanged: (val) {
                    if (val != null) controller.setReadFilter(val);
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FilterDropdownBox extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _FilterDropdownBox({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 18,
            color: AppColors.textSlate,
          ),
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: AppColors.textDarkNavy,
          ),
          dropdownColor: AppColors.backgroundWhite,
          borderRadius: BorderRadius.circular(12),
          items: items
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
