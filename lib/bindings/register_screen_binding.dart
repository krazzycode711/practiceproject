import 'package:get/get.dart';
import '../controllers/RegisterScreenController.dart';

class RegisterScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(RegisterScreenController());
  }
}
