import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/mess_feedback_controller.dart';

class MessFeedbackTopBar extends GetView<MessFeedbackController>
    implements PreferredSizeWidget {
  const MessFeedbackTopBar({super.key});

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
        'Mess Feedback',
        style: AppTextStyles.titleMedium.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: AppColors.textDarkNavy,
          letterSpacing: -0.2,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.toNamed(AppRoutes.studentFeedbackHistory),
          child: const Text(
            'History',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textSlate,
            ),
          ),
        ),
        const SizedBox(width: 6),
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
