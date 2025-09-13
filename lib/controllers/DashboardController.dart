import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../apiServices/api_data_source.dart';
import '../utils/image_path.dart';
import '../utils/my_colors.dart';

class DashboardController extends GetxController {
  Rx<GlobalKey<ScaffoldState>> scaffoldKey = GlobalKey<ScaffoldState>().obs;
  Rx<DateTime> fromDate = DateTime.now().obs;
  Rx<DateTime> toDate = DateTime.now().obs;
  RxBool isLoading = true.obs;
  List<String> operationList = [
    "Booking",
    "Delivery",
    "PRQ Entry",
    // "InScan",
    // "OutScan",
    "Docket Summury",
    "POD Upload",
    "EwayBill Booking",
  ];
  List<String> allMasterFielList = [
    "D-1",
    "D-2",
    "D-3",
    // "D-4",
    // "D-5",
    "D-6",
    "D-7",
    "D-8",
  ];
  RxList<Color> colorsList = [
    MyColors.pistaColorDark,
    MyColors.grad1Color,
    MyColors.fontColor,
    // MyColors.grad2Color,
    // MyColors.primaryLight,
    MyColors.darkColor2,
    MyColors.darkColorTeal,
    MyColors.grad2Color,
  ].obs;

  Map<String, String> iconList = {
    'DS-OP-01': ImagePath.openShipmentSvg,
    'DS-OP-02': ImagePath.openShipmentSvg,
    'DS-OP-03': ImagePath.openShipmentSvg,
    // 'DS-OP-04': ImagePath.openShipmentSvg,
    // 'DS-OP-05': ImagePath.openShipmentSvg,
    'DS-OP-06': ImagePath.openShipmentSvg,
    'DS-OP-07': ImagePath.cameraSvg,
    'DS-OP-08': ImagePath.cameraSvg,
  };
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    // reCallAutherisation();
  }
}
