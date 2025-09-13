// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';
import '../../../controllers/drawer_screen_controller.dart';
import '../../../utils/App_Colors.dart';
import '../../../utils/preference_constant.dart';
import '../../../utils/preference_utils.dart';
import '../../utils/app_string.dart';

class DrawerListWidget extends GetView<DrawerScreenController> {
  DrawerListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.strMenuList.length,
              itemBuilder: (context, index) {
                return getListTile(
                  menuItem: controller.strMenuList[index],
                  menuId: controller.strMenuList[index],
                  isBottomLine: true,
                  onTap: () {
                    print("Menu click");
                    /*navigateToScreen(
                        keyName: controller.menuList[index].menuId);*/
                  },
                );
              },
            ),
            getListTile(
              menuItem: AppString.darkMode,
              menuId: 'Theme',
              isBottomLine: true,
              onTap: () {},
            ),
            getListTile(
              menuItem: AppString.connectBluetooth,
              menuId: 'Bluetooth',
              isBottomLine: true,
              onTap: () {},
            ),
            getListTile(
              menuItem: AppString.setting,
              menuId: 'Setting',
              isBottomLine: false,
              onTap: () {
                Get.toNamed(webxAppRouts.settingScreen);
              },
            ),
          ],
        ),
      ),
    );
  }

  getListTile(
      {required String menuItem,
      required String menuId,
      required bool isBottomLine,
      required void Function() onTap}) {
    return Column(
      children: [
        InkWell(
          onTap: menuId != "Theme" ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  drawerIcon[menuId],
                  size: 26.0,
                ),
                const SizedBox(width: 14.0),
                Expanded(
                  child: Text(
                    menuItem.toString(),
                    style: WebxStyle.blackBold18
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                ),
                if (menuId == "Theme")
                  SizedBox(
                    height: 20.0,
                    child: Obx(
                      () => Switch.adaptive(
                        value: controller.isDarkMode.value,
                        onChanged: (value) async {
                          if (value == true) {
                            Get.changeThemeMode(ThemeMode.dark);
                          } else if (value == false) {
                            Get.changeThemeMode(ThemeMode.light);
                          }
                          controller.isDarkMode.value = value;
                          await PreferenceUtils().setPreference(
                              PreferenceConstant.isDarkMode, value);
                        },
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (isBottomLine)
          Container(
            height: 1.0,
            width: double.infinity,
            color: AppColors.blackColor.withOpacity(0.1),
          ),
      ],
    );
  }

  var drawerIcon = {
    'ME001': Icons.gps_fixed,
    'ME002': Icons.upload_file,
    'ME003': Icons.update,
    'ME004': Icons.hourglass_bottom_sharp,
    'ME005': Icons.menu_book,
    'ME006': Icons.add_location_alt_outlined,
    'ME007': Icons.details,
    'ME008': Icons.update,
    'ME009': Icons.qr_code_scanner,
    'ME00A': Icons.business_center_outlined,
    'Bluetooth': Icons.bluetooth_audio_sharp,
    'Setting': Icons.settings,
    'Theme': Icons.dark_mode_rounded
  };

  navigateToScreen({required String keyName}) {
    switch (keyName) {
      case "ME001":
        // return Get.toNamed(AppRoutes.trackDocketScreen);
      case "ME002":
        // return Get.toNamed(AppRoutes.invoiceSubmissionScreen);
      case "ME003":
        // return Get.toNamed(AppRoutes.tripExpenseScreen);
      case "ME004":
        // return Get.toNamed(AppRoutes.breakHoursScreen);
      case "ME005":
        return Get.toNamed(webxAppRouts.quickBookingScreen);
      case "ME006":
        // return Get.toNamed(AppRoutes.quickUpdateScreen);
      case "ME007":
        // return Get.toNamed(AppRoutes.dashboardScreen);
      case "ME008":
        // return Get.toNamed(AppRoutes.quickUpdateScreen);
      case "ME009":
        // return Get.toNamed(AppRoutes.scanDocumentScreen);
      case "ME00A":
        // return Get.toNamed(AppRoutes.salesLeadDashboardScreen);
    }
  }
}
