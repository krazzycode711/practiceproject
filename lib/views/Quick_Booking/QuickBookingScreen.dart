import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/controllers/QuickBookingScreenController.dart';
import 'package:webxpertvelocity/utils/app_bar_widget.dart';
import 'package:webxpertvelocity/utils/app_string.dart';

import '../../utils/progress_button.dart';
import 'PrimaryDetailsWidget.dart';

class QuickBookingScreen extends GetView<QuickBookingScreenController> {
  const QuickBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(
        titleText: AppString.quickBooking,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: controller.quickformKey.value,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              PrimaryDetailsWidget(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: CustomProgressButton(
                    btnText: AppString.submit,
                    width: double.infinity / 1.5,
                    onTap: () async {
                      print("Docket Book");
                      await controller.updateQuickBooking();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24.0),
            ],
          ),
        ),
      ),
    );
  }
}
