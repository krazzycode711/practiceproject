import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

import '../../controllers/DocketDetailsScreenController.dart';
import '../../utils/app_bar_widget.dart';
import '../../utils/app_string.dart';
import '../../utils/progress_button.dart';
import 'DocketPrimaryDetailsWidget.dart';

class DocketetailsScreen extends GetView<DocketDetailsScreenController> {
  const DocketetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(
        titleText: AppString.docketDetails,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Form(
              key: controller.dDetailsformKey.value,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  DocketPrimaryDetailsWidget(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: CustomProgressButton(
                        btnText: AppString.deliveryBtn,
                        width: double.infinity / 1.5,
                        onTap: () async {

                          print("updateDelivery :${controller.isButtonDisable.value}");
                          if(controller.isButtonDisable.value){
                            print("updateDelivery Click");
                            controller.isButtonDisable.value = false;
                            await controller.updateDelivery(context);
                          }

                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 24.0),
                ],
              ),
            ),
          ),
          Align(
              alignment: Alignment.center,
              child: Visibility(
                  visible: controller.isUpdateDocketLoading.value,
                  child: CircularProgressIndicator()))
        ],
      ),
    );
  }
}
