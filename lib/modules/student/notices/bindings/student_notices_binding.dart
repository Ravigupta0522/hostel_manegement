import 'package:get/get.dart';
import '../controllers/student_notices_controller.dart';

class StudentNoticesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentNoticesController>(() => StudentNoticesController());
  }
}
