import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/student_mess_controller.dart';
import 'desktop_student_mess_view.dart';
import 'mobile_student_mess_view.dart';

class StudentMessView extends GetView<StudentMessController> {
  const StudentMessView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<StudentMessController>()) {
      Get.put(StudentMessController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopStudentMessView();
    }
    return const MobileStudentMessView();
  }
}
