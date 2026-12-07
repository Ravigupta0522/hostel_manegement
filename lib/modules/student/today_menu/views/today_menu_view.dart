import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/today_menu_controller.dart';
import 'desktop_today_menu_view.dart';
import 'mobile_today_menu_view.dart';

class TodayMenuView extends GetView<TodayMenuController> {
  const TodayMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<TodayMenuController>()) {
      Get.put(TodayMenuController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopTodayMenuView();
    }
    return const MobileTodayMenuView();
  }
}
