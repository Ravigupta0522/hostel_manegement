import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/notification_detail_controller.dart';

class NotificationDetailTopBar extends GetView<NotificationDetailController>
    implements PreferredSizeWidget {
  const NotificationDetailTopBar({super.key});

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
        'Notification Details',
        style: AppTextStyles.titleMedium.copyWith(
          fontSize: 17.5,
          fontWeight: FontWeight.w800,
          color: const Color(0xFF1E3A8A),
          letterSpacing: -0.2,
        ),
      ),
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
