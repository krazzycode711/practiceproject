import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';

import '../../common_widget/shimmer_widget.dart';
import '../../controllers/DashboardController.dart';
import '../../utils/App_Colors.dart';
import '../../utils/app_string.dart';
import '../../utils/image_path.dart';
import 'dashboard_counter_tile.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';

class OperationWidget extends StatelessWidget {
  const OperationWidget({required this.controller, super.key});

  final DashboardController controller;

  Widget _operationsStatusLoader() {
    return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10),
        itemCount: 7,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) =>
        const ShimmerWidget(
          radius: 10.0,
          child: DashboardCounterTile(
              color: AppColors.greenColor,
              count: 7,
              svgPath: ImagePath.openShipmentSvg,
              title: 'Open Shipment'),
        ));
  }

  @override
  Widget build(BuildContext context) {
    /*controller.isLoading.isTrue || controller.isLoading.isTrue
          ? _operationsStatusLoader()
          : */
    return InkWell(
      onTap: (){
        print("Click Module :${controller.operationList.obs.value}");
        // Get.offAndToNamed(webxAppRouts.quickBookingScreen);
        Get.toNamed(webxAppRouts.quickBookingScreen);
      },
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Text(AppString.operationStatus,
                style: WebxStyle.blackBold20.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.darkGreyColor,
                )),
            const SizedBox(height: 10),
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10),
              itemCount: controller.operationList.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final captionItem = controller.operationList[index];
                final title = controller.allMasterFielList;
                return GestureDetector(
                  onTap: () {
                    // Handle click event here
                    print('Item clicked: ${controller.operationList[index]}');
                    if(controller.operationList[index] == "Booking"){
                      Get.toNamed(webxAppRouts.quickBookingScreen);
                    }else if(controller.operationList[index] == "Delivery"){
                      Get.toNamed(webxAppRouts.deliveryUpdateScreen);
                    }else if(controller.operationList[index] == "PRQ Entry"){
                      Get.toNamed(webxAppRouts.prqUpdateScreen);
                    }else if(controller.operationList[index] == "InScan"){

                    }else if(controller.operationList[index] == "OutScan"){

                    }else if(controller.operationList[index] == "Docket Summury"){
                      Get.toNamed(webxAppRouts.docketSummany);
                    }else if(controller.operationList[index] == "POD Upload"){
                      Get.toNamed(webxAppRouts.podUpload);
                    }else if(controller.operationList[index] == "EwayBill Booking"){
                      // Get.toNamed(webxAppRouts.ebBooking);
                      Get.toNamed(webxAppRouts.ebBookingnew);
                    }
                  },
                  child: DashboardCounterTile(
                    color: controller.colorsList[index],
                    count: captionItem.length,
                    svgPath: controller.iconList[5] ?? '',
                    title: controller.operationList[index],
                  ).animate().fade(duration: 1000.ms, begin: 0, end: 1).scale(),
                );
                /*return DashboardCounterTile(
                    color: controller.colorsList[index],
                    count: captionItem.length,
                    svgPath: controller.iconList[4] ?? '',
                    title: controller.operationList[index]).animate()
                    .fade(duration: 1000.ms, begin: 0, end: 1)
                    .scale();*/
              },
            ),
          ],
        ),
    );
  }
}
