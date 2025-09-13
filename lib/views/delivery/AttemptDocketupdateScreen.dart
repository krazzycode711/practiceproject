import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/DocketDeliveryController.dart';
import '../../database/RealmDatabaseModel.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';

class AttemptDocketupdateScreen extends GetView<DocketDeliveryController> {
  AttemptDocketupdateScreen({super.key});

  DocketDeliveryController attemptController = Get.put(
      DocketDeliveryController());

  @override
  Widget build(BuildContext context) {
    return Obx(() =>
        ListView.builder(
          shrinkWrap: true,
          itemCount: controller.hdrListDB.length,
          itemBuilder: (context, index) =>
              bindDocketListView(index, controller.hdrListDB[index]),
        ),);
  }

  bindDocketListView(int index, DeliveryUpdateRM deliveryListDB) {
    return Padding(padding: EdgeInsets.all(10.0),
      child: InkWell(
        onTap: (){
          print("click Attempt docket :${deliveryListDB.dKTNO}");
          // Get.offAndToNamed(webxAppRouts.docketDeliveryDetails,arguments: deliveryListDB.dKTNO);
        },
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(
                      "${deliveryListDB.dKTNO}",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.0,
                          fontFamily: 'opensans'),
                    )),
                /*Icon(
                  Icons.arrow_forward,
                  color: Colors.blue,
                  size: 24.0,
                ),*/
              ],
            ),
            Container(height: 3),
            Row(
              children: [
                Expanded(
                    child: Text(
                      "${deliveryListDB.dRSNO}",
                      style: TextStyle(
                          fontSize: 14.0,
                          fontFamily: 'opensans'),
                    )),
                Text(
                  "${deliveryListDB.pKGS}",
                  style: TextStyle(
                      fontSize: 14.0,
                      fontFamily: 'opensans'),
                ),
              ],
            ),
            Container(height: 3),
            Row(
              children: [
                Expanded(
                    child: Text(
                      "${deliveryListDB.oRGN} > ${deliveryListDB.dEST}",
                      style: TextStyle(
                          fontSize: 14.0,
                          fontFamily: 'opensans'),
                    )),
                Text(
                  "${deliveryListDB.vEHNO}",
                  style: TextStyle(
                    fontSize: 14.0,
                    fontFamily: 'opensans',),
                ),
              ],
            ),
            Container(height: 3),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "${deliveryListDB.sTSTM}",
                    style: TextStyle(
                        fontSize: 14.0,
                        fontFamily: 'opensans'),
                  ),
                ),
                /*Text(
                "${deliveryListDB.aCTWT} > ${deliveryListDB.cHRWT}",
                style: TextStyle(
                    fontSize: 14.0,
                    fontFamily: 'opensans'),
              ),*/
              ],
            ),
            Divider(color: Colors.grey[400], height: 1),
          ],

        ),
      ),);
  }
}

