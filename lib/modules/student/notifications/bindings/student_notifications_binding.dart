import 'package:get/get.dart';
import '../controllers/student_notifications_controller.dart';

class StudentNotificationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentNotificationsController>(
      () => StudentNotificationsController(),
    );
  }
}
