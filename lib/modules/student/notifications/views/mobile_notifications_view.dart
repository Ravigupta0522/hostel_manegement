import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/student_notifications_controller.dart';
import '../widgets/notification_list_tile.dart';
import '../widgets/notifications_filter_header.dart';
import '../widgets/notifications_top_bar.dart';

class MobileNotificationsView extends GetView<StudentNotificationsController> {
  const MobileNotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: const NotificationsTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Summary Bar & Horizontal Filter Strip
              const NotificationsFilterHeader(),

              // Time-Grouped Notifications
              Obx(() {
                final filtered = controller.filteredNotifications;
                if (filtered.isEmpty) {
                  return Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundWhite,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.notifications_off_outlined,
                          size: 36,
                          color: AppColors.textMuted,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No notifications here',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDarkNavy,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Try switching filters or clearing search.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSlate,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: NotificationTimeGroup.values.map((group) {
                    final groupItems = controller.itemsForGroup(group);
                    if (groupItems.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                          color: AppColors.scaffoldLight,
                          child: Text(
                            group.headerLabel,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textSlate,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                        ...groupItems
                            .map((item) => NotificationListTile(item: item)),
                      ],
                    );
                  }).toList(),
                );
              }),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
