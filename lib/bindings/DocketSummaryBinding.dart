import 'package:get/get.dart';

import '../controllers/DocketSummaryController.dart';

class DocketSummaryBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(DocketSummaryController());
  }
}