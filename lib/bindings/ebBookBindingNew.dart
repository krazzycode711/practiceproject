import 'package:get/get.dart';

import '../controllers/ebBookControllerNew.dart';

class EbBookBindingNew extends Bindings{
  @override
  void dependencies() {
    Get.put(EbBookControllerNew());
  }

}