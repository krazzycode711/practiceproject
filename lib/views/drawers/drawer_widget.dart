import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';
import 'package:webxpertvelocity/utils/my_colors.dart';

import '../../../controllers/drawer_screen_controller.dart';
import '../../../utils/App_Colors.dart';
import '../../../utils/image_path.dart';
import '../../../utils/preference_utils.dart';
import '../../utils/app_string.dart';
import '../dashboard/drawer_list_widget.dart';

class DrawerWidget extends GetView<DrawerScreenController> {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          getProfileWidget(),
          Container(
            height: 6,
            width: double.infinity,
            color: AppColors.blueColor.withOpacity(0.2),
          ),
          const SizedBox(height: 4.0),
          DrawerListWidget(),
        ],
      ),
    );
  }

  Widget getProfileWidget() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20.0),
          Image.asset(
            ImagePath.logoPng,
            height: 80,
          ),
          const SizedBox(
            height: 10.0,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.isError.isTrue
                        ? "-"
                        : "WebXpress Velocity",
                        // : "${controller.userInfo.value.firstName.toString()} ${controller.userInfo.value.lastName.toString()}",
                    style: WebxStyle.blackBold18,
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    controller.isError.isTrue
                        ? "-"
                        : "EIN WebXpress Velocity",
                    style: WebxStyle.blackBold14
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              InkWell(
                onTap: () {
                  PreferenceUtils().logOut();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8.0, vertical: 4.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.0),
                    color: MyColors.primaryLight,
                    border: Border.all(
                      color: MyColors.primaryLight,
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.logout_rounded,
                        size: 22.0,
                        color: MyColors.grey_3,
                      ),
                      SizedBox(width: 4.0),
                      Text(
                        AppString.logOut,
                        style: WebxStyle.blackBold14,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
