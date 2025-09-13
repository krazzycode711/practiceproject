import 'package:get/get.dart';

import '../controllers/DocketDeliveryController.dart';

class DocketDeliveryUpdateBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DocketDeliveryController());
  }
}