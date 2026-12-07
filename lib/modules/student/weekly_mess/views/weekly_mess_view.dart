import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/weekly_mess_controller.dart';
import 'desktop_weekly_mess_view.dart';
import 'mobile_weekly_mess_view.dart';

class WeeklyMessView extends GetView<WeeklyMessController> {
  const WeeklyMessView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<WeeklyMessController>()) {
      Get.put(WeeklyMessController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopWeeklyMessView();
    }
    return const MobileWeeklyMessView();
  }
}
