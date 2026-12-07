import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/weekly_mess_controller.dart';

class WeeklyWeekSwitcherBar extends GetView<WeeklyMessController> {
  const WeeklyWeekSwitcherBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final weekIdx = controller.selectedWeekIndex.value;
      final canPrev = weekIdx > 0;
      final canNext = weekIdx < controller.weeks.length - 1;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: canPrev ? controller.previousWeek : null,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  Icons.chevron_left_rounded,
                  size: 20,
                  color: canPrev ? AppColors.textDarkNavy : AppColors.textMuted,
                ),
              ),
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 14.5,
                    color: AppColors.textDarkNavy,
                  ),
                  const SizedBox(width: 7),
                  Flexible(
                    child: Text(
                      controller.currentWeek.label,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDarkNavy,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: canNext ? controller.nextWeek : null,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: canNext ? AppColors.textDarkNavy : AppColors.textMuted,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
