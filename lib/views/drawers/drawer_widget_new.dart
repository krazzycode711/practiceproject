import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webxpertvelocity/utils/Img.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';
import '../../controllers/drawer_screen_controller.dart';
import '../../utils/App_Colors.dart';
import '../../utils/WebxStyle.dart';
import '../../utils/app_string.dart';
import '../../utils/common_methods.dart';
import '../../utils/my_text.dart';
import '../../utils/preference_constant.dart';
import '../../utils/preference_utils.dart';

class DrawerNewWidget extends GetView<DrawerScreenController> {
  const DrawerNewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              height: 190,
              child: Stack(
                children: <Widget>[
                  Image.asset(
                    Img.get('material_bg_1.png'),
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 40, horizontal: 14),
                    child: CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.grey[100],
                      child: CircleAvatar(
                        radius: 33,
                        backgroundImage:
                        AssetImage(Img.get("infinity.png")),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("${controller.userCode} ( ${controller.userId} )",
                              style: MyText.body2(context)!.copyWith(
                                  color: Colors.grey[100],
                                  fontWeight: FontWeight.bold)),
                          Container(height: 5),
                          Text("${controller.uname}",
                              style: MyText.body2(context)!
                                  .copyWith(color: Colors.grey[100]))
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              title: Text("Home",
                  style: MyText.subhead(context)!.copyWith(
                      color: Colors.black, fontWeight: FontWeight.w500)),
              leading: Icon(Icons.home, size: 25.0, color: Colors.grey),
              onTap: () {
                // onDrawerItemClicked("Home");
                print("Home");
              },
            ),
            ListTile(
              title: Text("Quick Booking",
                  style: MyText.subhead(context)!.copyWith(
                      color: Colors.black, fontWeight: FontWeight.w500)),
              leading: Icon(Icons.whatshot, size: 25.0, color: Colors.grey),
              onTap: () {
                // onDrawerItemClicked("Trending");
                Get.offAndToNamed(webxAppRouts.quickBookingScreen);
                print("Quick Booking");
              },
            ),
            ListTile(
              title: Text("Docket Delivery",
                  style: MyText.subhead(context)!.copyWith(
                      color: Colors.black, fontWeight: FontWeight.w500)),
              leading: Icon(Icons.access_time, size: 25.0, color: Colors.grey),
              onTap: () {
                // onDrawerItemClicked("Latest");
                print("Latest");
              },
            ),
            Visibility(
              visible: false,
              child: ListTile(
                title: Text("InScan",
                    style: MyText.subhead(context)!.copyWith(
                        color: Colors.black, fontWeight: FontWeight.w500)),
                leading: Icon(
                    Icons.document_scanner_outlined, size: 25.0, color: Colors.grey),
                onTap: () {
                  // onDrawerItemClicked("Highlight");
                  print("Inscan");
                },
              ),
            ),
            Visibility(
              visible: false,
              child: ListTile(
                title: Text("OutScan",
                    style: MyText.subhead(context)!.copyWith(
                        color: Colors.black, fontWeight: FontWeight.w500)),
                leading: Icon(
                    Icons.qr_code_scanner_outlined, size: 25.0, color: Colors.grey),
                onTap: () {
                  // onDrawerItemClicked("Highlight");
                  print("OutScan");
                },
              ),
            ),
            ListTile(
              title: Text("ShareLog",
                  style: MyText.subhead(context)!.copyWith(
                      color: Colors.black, fontWeight: FontWeight.w500)),
              leading: Icon(Icons.mail_outline, size: 25.0, color: Colors.grey),
              onTap: () async {
                print("ShareLog");
                await CommonMethods.shareLogFile();
              },
            ),
            Divider(),
            ListTile(
              title: Text(AppString.logOut,
                  style: MyText.subhead(context)!.copyWith(
                      color: Colors.black, fontWeight: FontWeight.w500)),
              leading: Icon(
                  Icons.logout_outlined, size: 25.0, color: Colors.grey),
              onTap: () {
                PreferenceUtils().logOut();
                print("Logout");
              },
            ),
            getListTile(
              menuItem: AppString.darkMode,
              menuId: 'Theme',
              isBottomLine: true,
              context,
              onTap: () {},
            ),
            ListTile(
              title: Text("Help",
                  style: MyText.subhead(context)!.copyWith(
                      color: Colors.black, fontWeight: FontWeight.w500)),
              leading: Icon(Icons.help_outline, size: 25.0, color: Colors.grey),
              onTap: () async {
                print("Help");
                await CommonMethods.launchURL();
              },
            ),
          ],
        ),
      ),
    );
  }

  getListTile(BuildContext context,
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
                Icon(Icons.dark_mode_rounded, size: 25.0, color: Colors.grey),
                const SizedBox(width: 14.0),
                Expanded(
                  child: Text(
                    menuItem.toString(),
                      style: MyText.subhead(context)!.copyWith(
                          color: Colors.black, fontWeight: FontWeight.w500)),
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
}

