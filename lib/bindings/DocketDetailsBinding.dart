import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../controllers/DocketDetailsScreenController.dart';

class DocketDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DocketDetailsScreenController());
  }
}