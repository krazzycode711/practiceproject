import 'package:get/get.dart';

import '../controllers/ebBookController.dart';

class EbBookBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(EbBookController());
  }
}