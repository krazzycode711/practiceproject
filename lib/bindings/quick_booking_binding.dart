import 'package:get/get.dart';

import '../controllers/QuickBookingScreenController.dart';

class QuickBookingBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(QuickBookingScreenController());
  }
}
