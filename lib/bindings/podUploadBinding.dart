import 'package:get/get.dart';
import 'package:webxpertvelocity/controllers/podUploadController.dart';

class PodUploadBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(PodUploadController());
  }

}