import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/student_notifications_controller.dart';
import 'desktop_notifications_view.dart';
import 'mobile_notifications_view.dart';

class NotificationsView extends GetView<StudentNotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<StudentNotificationsController>()) {
      Get.put(StudentNotificationsController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopNotificationsView();
    }
    return const MobileNotificationsView();
  }
}
