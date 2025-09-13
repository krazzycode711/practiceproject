import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';
import '../../common_widget/custom_text_field.dart';
import '../../controllers/RegisterScreenController.dart';
import '../../utils/app_string.dart';
import '../../utils/common_methods.dart';
import '../../utils/progress_button.dart';

class RegisterBottomWidget extends GetView<RegisterScreenController> {
  const RegisterBottomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Form(
        key: controller.formKey.value,
        child: Column(
          children: [
            CustomTextField(
              headingTitle: AppString.enterTenantAlias,
              hintText: AppString.enterTenantAlias,
              controller: controller.tenantController.value,
              validator: (value) {
                return Validators.validateFields(
                    value, AppString.pleaseEnterYourTenantAlias);
              },
            ),
            const SizedBox(height: 24.0),
            CustomProgressButton(
              btnText: AppString.registerTenant,
              width: double.infinity / 1.5,
              onTap: () async {
                await controller.registerApi();
              },
            ),
            const SizedBox(height: 24.0),
            const Text(
              AppString.ifYouDontHaveYourAlias,
              style: WebxStyle.blackRegular16,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
