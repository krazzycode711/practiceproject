import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class DocketMapScreenController extends GetxController{
  Rx<GlobalKey<FormState>> mapformKey = GlobalKey<FormState>().obs;
  RxList<Marker> markers = <Marker>[].obs;
  PermissionStatus? _permissionStatus;

  @override
  void onInit() {
    super.onInit();
    _checkPermission();
    loadMap();
  }

  loadMap() {
    markers = [
      Marker(
        markerId: MarkerId('marker1'),
        position: LatLng(45.522585, -122.685699),
        infoWindow: InfoWindow(title: 'Marker 1'),
      ),
      Marker(
        markerId: MarkerId('marker2'),
        position: LatLng(45.521563, -122.677433),
        infoWindow: InfoWindow(title: 'Marker 2'),
      ),
      Marker(
        markerId: MarkerId('marker3'),
        position: LatLng(45.528270, -122.662026),
        infoWindow: InfoWindow(title: 'Marker 3'),
      ),
    ].obs;
  }

  Future<void> _checkPermission() async {
    _permissionStatus = await Permission.locationWhenInUse.status;
    if (!_permissionStatus!.isGranted) {
      _requestPermission();
    }
  }

  Future<void> _requestPermission() async {
    final status = await Permission.locationWhenInUse.request();
    _permissionStatus = status;
  }
}