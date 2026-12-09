import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/notification_detail_controller.dart';
import '../widgets/notification_detail_actions.dart';
import '../widgets/notification_detail_body_section.dart';
import '../widgets/notification_detail_token_card.dart';
import '../widgets/notification_detail_top_bar.dart';

class DesktopNotificationDetailView
    extends GetView<NotificationDetailController> {
  const DesktopNotificationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const NotificationDetailTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppColors.backgroundWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: NotificationDetailBodySection(),
                  ),
                  SizedBox(width: 28),
                  Expanded(
                    flex: 4,
                    child: Column(
                      children: [
                        NotificationDetailTokenCard(),
                        SizedBox(height: 20),
                        NotificationDetailActions(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
