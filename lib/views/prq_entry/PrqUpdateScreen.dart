import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/controllers/PrqUpdateScreenController.dart';
import 'package:webxpertvelocity/utils/app_bar_widget.dart';
import 'package:webxpertvelocity/utils/app_string.dart';
import '../../utils/progress_button.dart';
import 'PrqDetailsWidget.dart';

class PrqUpdateScreen extends GetView<PrqUpdateScreenController>{
  const PrqUpdateScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(
        titleText: AppString.prq_form,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: controller.prqformKey.value,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              PrqDetailsWidget(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: CustomProgressButton(
                    btnText: AppString.submit,
                    width: double.infinity / 1.5,
                    onTap: () async {
                      print("PRQ Book");
                      await controller.updatePRQ();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24.0),
            ],
          ),
        ),
      )
    );
  }

}