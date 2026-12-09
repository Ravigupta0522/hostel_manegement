import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/student_notifications_controller.dart';
import '../widgets/notification_list_tile.dart';
import '../widgets/notifications_filter_header.dart';
import '../widgets/notifications_top_bar.dart';

class DesktopNotificationsView
    extends GetView<StudentNotificationsController> {
  const DesktopNotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const NotificationsTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 920),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.backgroundWhite,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const NotificationsFilterHeader(),
                    const Divider(height: 1, color: AppColors.borderLight),
                    Obx(() {
                      final filtered = controller.filteredNotifications;
                      if (filtered.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.all(36),
                          child: Center(
                            child: Text(
                              'No notifications match your current filter.',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: AppColors.textSlate,
                              ),
                            ),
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
                                padding:
                                    const EdgeInsets.fromLTRB(16, 12, 16, 8),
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
                              ...groupItems.map(
                                (item) => NotificationListTile(item: item),
                              ),
                            ],
                          );
                        }).toList(),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
