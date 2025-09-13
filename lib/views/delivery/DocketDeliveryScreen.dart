import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:webxpertvelocity/controllers/DocketDeliveryController.dart';
import 'package:webxpertvelocity/utils/app_bar_widget.dart';
import '../../utils/App_Colors.dart';
import '../../utils/app_string.dart';
import '../../utils/my_colors.dart';
import 'AttemptDocketupdateScreen.dart';
import 'PendingDocketupdateScreen.dart';
import 'UpdateDocketDelivery.dart';

class DocketDeliveryScreen extends GetView<DocketDeliveryController> {
  DocketDeliveryScreen({super.key});

  DocketDeliveryController controller = Get.put(DocketDeliveryController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
          appBar: const AppBarWidget(
            titleText: AppString.delivery,
          ),
          body: controller.isdocketLoding.value
                ? Center(child: CircularProgressIndicator())
              : controller.responseData.value.isNotEmpty
                ? SizedBox()
              : Stack(
            children: [
              Positioned(
                top: -60,
                right: 0,
                left: 0,
                child: SizedBox(
                  height: 400,
                  child: SfCircularChart(
                    annotations: <CircularChartAnnotation>[
                      CircularChartAnnotation(
                        widget: Padding(
                          padding: EdgeInsets.only(bottom: 35.0),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text(
                                  '${controller.totalDocket.value}',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Total Dockets',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                    series: [
                      DoughnutSeries<ChartData, String>(
                        dataSource: controller.dataChartList,
                        xValueMapper: (ChartData data, _) => data.x,
                        yValueMapper: (ChartData data, _) => data.y,
                        pointColorMapper: (ChartData data, _) => data.color,
                        startAngle: 270,
                        endAngle: 90,
                        dataLabelSettings: const DataLabelSettings(
                          labelIntersectAction: LabelIntersectAction.hide,
                          isVisible: true,
                          labelPosition: ChartDataLabelPosition.inside,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 170,
                left: 0,
                right: 0,
                child: DefaultTabController(
                  length: 2,
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10.0)),
                    child: TabBar(
                        controller: controller.tabController,
                        // indicatorSize: TabBarIndicatorSize.tab, isScrollable: true,
                        // indicatorPadding: EdgeInsets.symmetric(vertical: 6),
                        labelColor: Colors.white,
                        unselectedLabelColor: MyColors.grey_60,
                        indicator: BoxDecoration(
                            color: MyColors.darkColor2,
                            borderRadius: BorderRadius.circular(20)),
                        // unselectedLabelColor: Colors.black,
                        tabs: [
                          Container(
                            width: (MediaQuery.of(context).size.width / 2) - 1,
                            child: Tab(text: "Pending"),
                          ),
                          Container(
                            width: (MediaQuery.of(context).size.width / 2) - 1,
                            child: Tab(text: "Attempted"),
                          ),
                        ]),
                  ),
                ),
              ),
              Positioned(
                top: 220,
                left: 0,
                right: 0,
                bottom: 30,
                child: TabBarView(
                  controller: controller.tabController,
                  children: [
                    PendingDocketupdateScreen(),
                    AttemptDocketupdateScreen()
                  ],
                ),
              ),
            ],
          )
      ),
    );
  }
}
