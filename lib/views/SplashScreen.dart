import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/controllers/SplashScreenController.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';

import '../utils/app_colors.dart';
import '../utils/image_path.dart';

class SplashScreen extends GetView<SplashScreenController> {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                ImagePath.splashscreenimg,
                width: 200.0,
                color: Get.isDarkMode
                    ? AppColors.whiteColor
                    : AppColors.blackColor,
              ).animate().fade(duration: 2000.ms, begin: 0, end: 1).scale(),
          /*    const Text(
                "LogicApp",
                style: WebxStyle.blackBold24,
              )
                  .animate(delay: const Duration(seconds: 3))
                  .fade(
                duration: 2500.ms,
                begin: 0,
                end: 1,
              ).slideY(
                curve: Curves.easeIn,
                begin: 3,
                end: 0,
              ),const SizedBox(height: 14.0),
              Text(
                "TrancePort App",
                style: WebxStyle.blackRegular16.copyWith(height: 1.4),
                textAlign: TextAlign.center,
              )
                  .animate(delay: const Duration(seconds: 3))
                  .fade(
                duration: 3000.ms,
                begin: 0,
                end: 1,
              ).slideY(
                curve: Curves.easeIn,
                begin: 2,
                end: 0,
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}
