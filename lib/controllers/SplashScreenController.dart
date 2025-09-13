import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:webxpertvelocity/utils/common_methods.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';
import '../apiServices/api_data_source.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';

class SplashScreenController extends GetxController{

  Rx<PackageInfo> packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  ).obs;

  void onInit(){
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      initNotification(Get.context!);
    });
    print("check next");
    CommonMethods.deleteLogFile();
    navigateScreen();
  }

  initNotification(BuildContext context) async {
    await notificationSetup(context);
  }

  notificationSetup(BuildContext context) {}

  navigateScreen() async {
    packageInfo.value = await PackageInfo.fromPlatform();
    await PreferenceUtils().setPreference(PreferenceConstant.appVersion, packageInfo.value.version.toString());
    print("App Version --> ${await PreferenceUtils().getStringPreference(PreferenceConstant.appVersion)}");
    // log("App Version --> ${await PreferenceUtils().getStringPreference(PreferenceConstant.appVersion)}");

    Future.delayed(const Duration(seconds: 5), () async {
      // Get.offAndToNamed(webxAppRouts.mobilescreen);
        if (await PreferenceUtils().getBoolPreference(PreferenceConstant.isLogIn)) {
          print("Got DashBoard");
          reCallAutherisation();

          Get.offAndToNamed(webxAppRouts.dashboardScreen);
        } else {
          print("Login Screen");
          Get.offAndToNamed(webxAppRouts.loginScreen);
          // Get.offAndToNamed(webxAppRouts.mobilescreen);
        }
    });
  }
}