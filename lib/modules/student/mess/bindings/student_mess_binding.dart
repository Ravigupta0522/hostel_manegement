import 'package:get/get.dart';
import '../controllers/student_mess_controller.dart';

class StudentMessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentMessController>(() => StudentMessController());
  }
}
