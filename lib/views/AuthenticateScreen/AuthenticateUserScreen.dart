import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';
import '../../controllers/SplashScreenController.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/preference_constant.dart';
import '../../utils/preference_utils.dart';
import 'LoginBottomWidget.dart';
import 'login_heading_widget.dart';

class AuthenticateUserScreen extends StatelessWidget {
  const AuthenticateUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      bottomNavigationBar: bottomNavViewWidget(),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                login_heading_widget(),
                LoginBottomWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget bottomNavViewWidget() {
    final SplashScreenController controller = Get.find();
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 0.0, right: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(
            Icons.copyright,
            size: 18.0,
            color: AppColors.blackColor.withOpacity(0.6),
          ),
          Text(
            AppString.byWebXpressVersion,
            style: WebxStyle.blackRegular16.copyWith(
              color: Get.isDarkMode
                  ? AppColors.whiteColor.withOpacity(0.6)
                  : AppColors.blackColor.withOpacity(0.6),
            ),
          ),
          Text(
            controller.packageInfo.value.version,
            style: WebxStyle.blackRegular16.copyWith(
              color: Get.isDarkMode
                  ? AppColors.whiteColor.withOpacity(0.6)
                  : AppColors.blackColor.withOpacity(0.6),
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: () async {
              print("Click Reg");
              await PreferenceUtils()
                  .setPreference(PreferenceConstant.isRegister, false);
              /* await PreferenceUtils().setPreference(
                  PreferenceConstant.registerTenantModel,
                  RegisterTenantAliasModel());*/
              // Get.offAndToNamed(webxAppRouts.registerScreen);
            },
            child: Icon(
              Icons.refresh_rounded,
              size: 18.0,
              color: Get.isDarkMode
                  ? AppColors.whiteColor.withOpacity(0.6)
                  : AppColors.blackColor.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 10.0)
        ],
      ),
    );
  }
}
