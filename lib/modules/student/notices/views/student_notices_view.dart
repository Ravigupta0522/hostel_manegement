import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/student_notices_controller.dart';
import 'desktop_student_notices_view.dart';
import 'mobile_student_notices_view.dart';

class StudentNoticesView extends GetView<StudentNoticesController> {
  const StudentNoticesView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<StudentNoticesController>()) {
      Get.put(StudentNoticesController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopStudentNoticesView();
    }
    return const MobileStudentNoticesView();
  }
}
