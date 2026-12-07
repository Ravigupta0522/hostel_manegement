import 'package:get/get.dart';
import '../controllers/today_menu_controller.dart';

class TodayMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TodayMenuController>(() => TodayMenuController());
  }
}
