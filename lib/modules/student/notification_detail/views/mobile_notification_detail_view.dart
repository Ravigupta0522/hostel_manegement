import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/notification_detail_controller.dart';
import '../widgets/notification_detail_actions.dart';
import '../widgets/notification_detail_body_section.dart';
import '../widgets/notification_detail_token_card.dart';
import '../widgets/notification_detail_top_bar.dart';

class MobileNotificationDetailView
    extends GetView<NotificationDetailController> {
  const MobileNotificationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: const NotificationDetailTopBar(),
      body: const SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NotificationDetailBodySection(),
              SizedBox(height: 20),
              NotificationDetailTokenCard(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
          color: AppColors.backgroundWhite,
          child: const NotificationDetailActions(),
        ),
      ),
    );
  }
}
