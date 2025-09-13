import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/controllers/AuthenticateScreenController.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';

import '../../common_widget/custom_text_field.dart';
import '../../utils/App_Colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_methods.dart';
import '../../utils/progress_button.dart';

class LoginBottomWidget extends GetView<AuthenticateScreenController> {
  const LoginBottomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Form(
        key: controller.formKey.value,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(
              headingTitle: AppString.userId,
              hintText: AppString.enterUserId,
              controller: controller.userIDController.value,
              validator: (value) {
                return Validators.validateFields(
                    value, AppString.pleaseEnteruserId);
              },
            ),
            const SizedBox(height: 18.0),
            CustomTextField(
              headingTitle: AppString.password,
              hintText: AppString.enterPassword,
              controller: controller.passwordController.value,
              obscureText: controller.obscureText.value,
              obscureTextTap: () {
                controller.obscureText.value = !controller.obscureText.value;
              },
              isObscureText: true,
              validator: (value) {
                return Validators.validateFields(
                    value, AppString.pleaseEnterPassword);
              },
            ),
            const SizedBox(height: 18.0),
            rememberMeWidget(),
            const SizedBox(height: 20.0),
            CustomProgressButton(
              btnText: AppString.login,
              width: double.infinity / 1.5,
              onTap: () async {
                await controller.loginAPI(context);
              },
            ),
            const SizedBox(height: 40.0),
          ],
        )));
  }

  Widget rememberMeWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            controller.isRemember.value = !controller.isRemember.value;
          },
          child: Container(
            height: 20.0,
            width: 20.0,
            decoration: BoxDecoration(
              color: controller.isRemember.isTrue
                  ? AppColors.blueColor
                  : AppColors.whiteColor,
              border: Border.all(
                width: 1.6,
                color: controller.isRemember.isTrue
                    ? AppColors.blueColor
                    : AppColors.blackColor.withOpacity(
                        0.4,
                      ),
              ),
              borderRadius: BorderRadius.circular(2.0),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.check,
              color: AppColors.whiteColor,
              size: 16.0,
            ),
          ),
        ),
        const SizedBox(width: 10.0),
        Text(
          AppString.rememberMe,
          style: WebxStyle.blackRegular16.copyWith(fontWeight: FontWeight.w500),
        )
      ],
    );
  }
}
