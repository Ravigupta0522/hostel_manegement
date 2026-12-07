import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class MessTopBar extends StatelessWidget implements PreferredSizeWidget {
  const MessTopBar({super.key});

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
        'Mess & Food',
        style: AppTextStyles.titleMedium.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: AppColors.textDarkNavy,
          letterSpacing: -0.2,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            Get.snackbar(
              'Mess Alerts',
              'Friday Special Lunch starts at 12:30 PM in Central Dining Hall A.',
              snackPosition: SnackPosition.TOP,
              backgroundColor: const Color(0xFFEFF6FF),
              colorText: AppColors.portalNavy,
              margin: const EdgeInsets.all(16),
              borderRadius: 12,
            );
          },
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(
                Icons.notifications_none_rounded,
                color: AppColors.textDarkNavy,
                size: 22,
              ),
              Positioned(
                top: 1,
                right: 1,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 14),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFF1F5F9),
              border: Border.all(color: AppColors.borderLight),
            ),
            child: const Icon(
              Icons.person_outline_rounded,
              size: 18,
              color: AppColors.textSlate,
            ),
          ),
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
