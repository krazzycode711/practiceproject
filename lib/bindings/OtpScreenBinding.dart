import 'package:get/get.dart';

import '../controllers/OtpScreenController.dart';

class OtpScreenbinding extends Bindings{
  @override
  void dependencies() {
    Get.put(OtpScreenController());
  }
}