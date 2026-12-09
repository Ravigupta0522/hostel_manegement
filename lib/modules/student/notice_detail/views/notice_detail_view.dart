import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/notice_detail_controller.dart';
import 'desktop_notice_detail_view.dart';
import 'mobile_notice_detail_view.dart';

class NoticeDetailView extends GetView<NoticeDetailController> {
  const NoticeDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<NoticeDetailController>()) {
      Get.put(NoticeDetailController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopNoticeDetailView();
    }
    return const MobileNoticeDetailView();
  }
}
