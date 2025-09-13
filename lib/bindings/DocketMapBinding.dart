import 'package:get/get.dart';

import '../controllers/DocketMapScreenController.dart';

class DocketMapBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(DocketMapScreenController());
  }
}