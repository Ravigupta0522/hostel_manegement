import 'package:get/get.dart';
import '../controllers/feedback_history_controller.dart';

class FeedbackHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FeedbackHistoryController>(() => FeedbackHistoryController());
  }
}
