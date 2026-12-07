import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/weekly_mess_controller.dart';

class WeeklyMessTopBar extends GetView<WeeklyMessController>
    implements PreferredSizeWidget {
  const WeeklyMessTopBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.backgroundWhite,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_rounded,
          color: AppColors.textDarkNavy,
          size: 22,
        ),
        onPressed: () => Get.back(),
        tooltip: 'Back',
      ),
      titleSpacing: 0,
      title: Text(
        'Weekly Mess Schedule',
        style: AppTextStyles.titleMedium.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: AppColors.textDarkNavy,
          letterSpacing: -0.2,
        ),
      ),
      actions: [
        IconButton(
          onPressed: controller.showFilterSheet,
          icon: const Icon(
            Icons.tune_rounded,
            color: AppColors.textDarkNavy,
            size: 21,
          ),
          tooltip: 'Filter schedule',
        ),
        const SizedBox(width: 4),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          color: AppColors.borderLight,
          height: 1,
        ),
      ),
    );
  }
}
