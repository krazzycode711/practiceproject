import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/database/RealmDatabaseModel.dart';
import '../../controllers/DocketSummaryController.dart';
import '../../utils/app_bar_widget.dart';
import '../../utils/app_string.dart';

class DocketSummaryScreen extends GetView<DocketSummaryController>{

  DocketSummaryController controller = Get.put(DocketSummaryController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      appBar: const AppBarWidget(
        titleText: AppString.deliverySummary,
      ),
      body: controller.docketsList.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/no_data.jpg', // Adjust the path to your image
              width: 200,
              height: 200,
            ),
            const SizedBox(height: 16),
            const Text(
              'No Data Available',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      )
          : ListView.builder(
        shrinkWrap: true,
        itemCount: controller.docketsList.length,
        itemBuilder: (context, index) => bindDocketSumamryListView(
          index,
          controller.docketsList[index],
        ),
      ),
    ));
  }

  Widget bindDocketSumamryListView(int index, DocketsBookRM docketsList) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 10.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6.0,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Docket No: ${docketsList.docketNo}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.0,
                    fontFamily: 'opensans',
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4.0),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 14.0, color: Colors.grey),
                    const SizedBox(width: 6.0),
                    Text(
                      docketsList.dktDate ?? "",
                      style: TextStyle(
                        fontSize: 13.0,
                        fontFamily: 'opensans',
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          Expanded(
            flex: 1,
            child: Icon(
              Icons.arrow_forward_ios,
              size: 16.0,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }


}