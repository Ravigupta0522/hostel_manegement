import 'package:get/get.dart';
import '../controllers/weekly_mess_controller.dart';

class WeeklyMessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WeeklyMessController>(() => WeeklyMessController());
  }
}
