import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/student_notifications_controller.dart';

class NotificationListTile extends GetView<StudentNotificationsController> {
  final AppNotificationItem item;

  const NotificationListTile({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final (Color iconBg, Color iconFg, IconData iconData) = switch (item.category) {
      'Leave' => (
          const Color(0xFFCCFBF1),
          const Color(0xFF047857),
          Icons.event_available_outlined,
        ),
      'Fees' => (
          const Color(0xFFFEE2E2),
          const Color(0xFFDC2626),
          Icons.account_balance_wallet_outlined,
        ),
      'Notices' => item.isUrgent
          ? (
              const Color(0xFFE0E7FF),
              const Color(0xFF1D4ED8),
              Icons.campaign_outlined,
            )
          : (
              const Color(0xFFF1F5F9),
              const Color(0xFF475569),
              Icons.campaign_outlined,
            ),
      'Mess' => (
          const Color(0xFFDBEAFE),
          const Color(0xFF1D4ED8),
          Icons.restaurant_rounded,
        ),
      'Attendance' => (
          const Color(0xFFF1F5F9),
          const Color(0xFF475569),
          Icons.check_circle_outline_rounded,
        ),
      'Room' => (
          const Color(0xFFF1F5F9),
          const Color(0xFF475569),
          Icons.meeting_room_outlined,
        ),
      _ => (
          const Color(0xFFF1F5F9),
          const Color(0xFF475569),
          Icons.notifications_none_rounded,
        ),
    };

    return Material(
      color: AppColors.backgroundWhite,
      child: InkWell(
        onTap: () => controller.openNotification(item),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.divider),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Category Icon Container
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(iconData, size: 20, color: iconFg),
              ),
              const SizedBox(width: 12),

              // Center Title, Urgent Tag, Body, Category & Timestamp
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDarkNavy,
                              height: 1.3,
                            ),
                          ),
                        ),
                        if (item.isUrgent) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEE2E2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'URGENT',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFFDC2626),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ],
                        if (item.isUnread) ...[
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                color: Color(0xFF1E3A8A),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.body,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF475569),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${item.category}  •  ${item.timeLabel}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSlate,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
