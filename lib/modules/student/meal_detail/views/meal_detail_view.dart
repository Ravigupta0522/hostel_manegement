import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/meal_detail_controller.dart';
import 'desktop_meal_detail_view.dart';
import 'mobile_meal_detail_view.dart';

class MealDetailView extends GetView<MealDetailController> {
  const MealDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<MealDetailController>()) {
      Get.put(MealDetailController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopMealDetailView();
    }
    return const MobileMealDetailView();
  }
}
