import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../controllers/DocketMapScreenController.dart';
import '../../utils/app_bar_widget.dart';
import '../../utils/app_string.dart';

class DocketMapScreen extends GetView<DocketMapScreenController> {
  DocketMapScreen({super.key});

  DocketMapScreenController _controller = Get.put(DocketMapScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const AppBarWidget(
          titleText: AppString.docketMap,
        ),
        body: Obx(
          () => GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: CameraPosition(
              target: LatLng(45.521563, -122.677433),
              zoom: 11.0,
            ),
            onMapCreated: (GoogleMapController controller) {},
            markers: _controller.markers.toSet(),
          ),
        ));
  }
}
