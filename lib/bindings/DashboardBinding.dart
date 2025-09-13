import 'package:get/get.dart';
import '../controllers/DashboardController.dart';
import '../controllers/drawer_screen_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DashboardController());
    Get.put(DrawerScreenController());
  }
}
