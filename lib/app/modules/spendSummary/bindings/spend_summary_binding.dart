import 'package:get/get.dart';

import '../controllers/spend_summary_controller.dart';

class SpendSummaryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SpendSummaryController>(() => SpendSummaryController());
  }
}
