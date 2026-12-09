import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/notification_detail_controller.dart';
import 'desktop_notification_detail_view.dart';
import 'mobile_notification_detail_view.dart';

class NotificationDetailView extends GetView<NotificationDetailController> {
  const NotificationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<NotificationDetailController>()) {
      Get.put(NotificationDetailController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopNotificationDetailView();
    }
    return const MobileNotificationDetailView();
  }
}
