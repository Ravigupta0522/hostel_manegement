import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/mess_feedback_controller.dart';
import 'desktop_mess_feedback_view.dart';
import 'mobile_mess_feedback_view.dart';

class MessFeedbackView extends GetView<MessFeedbackController> {
  const MessFeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<MessFeedbackController>()) {
      Get.put(MessFeedbackController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopMessFeedbackView();
    }
    return const MobileMessFeedbackView();
  }
}
