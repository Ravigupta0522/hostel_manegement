import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/feedback_history_controller.dart';
import 'desktop_feedback_history_view.dart';
import 'mobile_feedback_history_view.dart';

class FeedbackHistoryView extends GetView<FeedbackHistoryController> {
  const FeedbackHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<FeedbackHistoryController>()) {
      Get.put(FeedbackHistoryController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopFeedbackHistoryView();
    }
    return const MobileFeedbackHistoryView();
  }
}
