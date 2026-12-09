import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/student_notifications_controller.dart';

class NotificationsTopBar extends GetView<StudentNotificationsController>
    implements PreferredSizeWidget {
  const NotificationsTopBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(64);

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
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Notifications',
            style: AppTextStyles.titleMedium.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textDarkNavy,
              letterSpacing: -0.2,
            ),
          ),
          const Text(
            'Stay updated with your hostel activities.',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w400,
              color: AppColors.textSlate,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
      actions: [
        Obx(
          () => IconButton(
            onPressed: controller.toggleSearch,
            icon: Icon(
              controller.isSearchVisible.value
                  ? Icons.search_off_rounded
                  : Icons.search_rounded,
              color: AppColors.textDarkNavy,
              size: 22,
            ),
            tooltip: 'Search notifications',
          ),
        ),
        PopupMenuButton<String>(
          icon: const Icon(
            Icons.more_vert_rounded,
            color: AppColors.textDarkNavy,
            size: 21,
          ),
          color: AppColors.backgroundWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          onSelected: (value) {
            if (value == 'mark_all') {
              controller.markAllAsRead();
            } else if (value == 'clear_read') {
              controller.clearReadNotifications();
            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem<String>(
              value: 'mark_all',
              child: Text(
                'Mark all as read',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDarkNavy,
                ),
              ),
            ),
            PopupMenuItem<String>(
              value: 'clear_read',
              child: Text(
                'Clear read items',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDarkNavy,
                ),
              ),
            ),
          ],
        ),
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
