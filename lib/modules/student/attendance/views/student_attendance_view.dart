import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/layout_widgets.dart';
import '../controllers/student_attendance_controller.dart';
import 'desktop_student_attendance_view.dart';
import 'mobile_student_attendance_view.dart';

class StudentAttendanceView extends GetView<StudentAttendanceController> {
  const StudentAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<StudentAttendanceController>()) {
      Get.put(StudentAttendanceController());
    }

    if (Responsive.isDesktop(context)) {
      return const DesktopStudentAttendanceView();
    }
    return const MobileStudentAttendanceView();
  }
}
