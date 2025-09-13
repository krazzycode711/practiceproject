import 'package:get/get.dart';

import '../controllers/PrqUpdateScreenController.dart';

class PRQ_updateBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(PrqUpdateScreenController());
  }

}