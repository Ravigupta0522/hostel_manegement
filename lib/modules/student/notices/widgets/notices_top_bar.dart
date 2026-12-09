import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/student_notices_controller.dart';

class NoticesTopBar extends GetView<StudentNoticesController>
    implements PreferredSizeWidget {
  const NoticesTopBar({super.key});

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
        'Notice Board',
        style: AppTextStyles.titleMedium.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: AppColors.textDarkNavy,
          letterSpacing: -0.2,
        ),
      ),
      actions: [
        IconButton(
          onPressed: controller.showUnreadAlertSheet,
          icon: Obx(() {
            final hasUnread = controller.unreadCount > 0;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  color: AppColors.textDarkNavy,
                  size: 22,
                ),
                if (hasUnread)
                  Positioned(
                    top: 1,
                    right: 1,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1D4ED8),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            );
          }),
          tooltip: 'Unread notifications',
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
