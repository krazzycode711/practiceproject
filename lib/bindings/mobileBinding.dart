import 'package:get/get.dart';

import '../controllers/mobileController.dart';

class MobileBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(MobileController());
  }
}