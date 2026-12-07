import 'package:get/get.dart';
import '../controllers/mess_feedback_controller.dart';

class MessFeedbackBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessFeedbackController>(() => MessFeedbackController());
  }
}
