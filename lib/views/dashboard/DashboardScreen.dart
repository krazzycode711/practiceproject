import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/controllers/DashboardController.dart';
import 'package:webxpertvelocity/utils/app_string.dart';

import '../../utils/app_bar_widget.dart';
import '../../utils/my_colors.dart';
import '../drawers/drawer_widget_new.dart';
import 'OperationWidget.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey.value,
      appBar: AppBarWidget(
        showBackButton: false,
        titleText: AppString.dashboard,
        leading: GestureDetector(
          onTap: () {
            controller.scaffoldKey.value.currentState?.openDrawer();
          },
          child: Icon(
            Icons.menu,
            size: 25,
            color: MyColors.grey_3,
          ),
        ),
        actions: [
          InkWell(
            onTap: () async {
              print("call API");
              Get.offAndToNamed(webxAppRouts.docketMAPScreen);
            },
            child: Container(),
            /*child: Icon(
                Icons.location_on_outlined,
                size: 25.0,
                color: Theme.of(context).iconTheme.color,
              )*/
          ),
          const SizedBox(
            width: 10.0,
          )
        ],
      ),
      // drawer: const DrawerWidget(),
      drawer: const DrawerNewWidget(),
      body: RefreshIndicator(
        onRefresh: () async {
          print("OnRefresh..");
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: OperationWidget(controller: controller),
              ),
              const SizedBox(height: 15.0),
            ],
          ),
        ),
      ),
    );
  }
}
