import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:get/get.dart';
import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';

class DrawerScreenController extends GetxController {
  late APIResult result;

  List<String> strMenuList = ["TEST 1","TEST 2","TEST 3","TEST 4","TEST 5","TEST 6","TEST 7","TEST 8","TEST 9","TEST 10"];
  RxBool isLoading = false.obs;
  RxBool isError = false.obs;
  RxBool isMenuLoading = false.obs;
  RxBool isMenuError = false.obs;
  RxString errorMessage = "".obs;
  RxString errorMenuMessage = "".obs;

  RxBool isDarkMode = false.obs;
  RxString uname = "".obs;
  RxString userId = "".obs;
  RxString userCode = "".obs;

  @override
  void onInit()async {
    super.onInit();
    getApisCall();
       isDarkMode.value =
      await PreferenceUtils().getBoolPreference(PreferenceConstant.isDarkMode);
    Future.delayed(const Duration(seconds: 5), () async {
      uname.value = "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}";
      userId.value = "${await PreferenceUtils().getStringPreference(PreferenceConstant.userId)}";
      userCode.value = "${await PreferenceUtils().getStringPreference(PreferenceConstant.userCode)}";
    });
    print("Check Uname :${uname.value}");
    print("Check Uname :${userId.value}");
  }

  getApisCall() async {

  }


  setSaleLeadDashbaord(resp) {
    if (resp.length == 1) {
      if (resp[0]['MenuId'] == 'ME00A') {
        // pushReplaceNamed(rtSalesLeadDashboardScreen);
      }
    }
  }
}
