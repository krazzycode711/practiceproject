import 'package:get/get.dart';
import '../controllers/SplashScreenController.dart';

class SplashScreenBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(SplashScreenController());
  }

}