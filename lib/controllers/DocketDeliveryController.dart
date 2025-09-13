import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:realm/realm.dart';

import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../database/RealmDatabaseModel.dart';
import '../model/DocketDeliveryModel.dart';
import '../model/DocketDeliveryModel.dart';
import '../requestModel/DeliveryUpdateRequest.dart';
import '../utils/AppUrls.dart';
import '../utils/app_string.dart';
import '../utils/common_methods.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';

import '../views/delivery/DocketDeliveryScreen.dart';

class DocketDeliveryController extends GetxController with GetSingleTickerProviderStateMixin {
  late APIResult result;
  late Realm realm;
  RxBool isLoading = false.obs;
  RxBool isdocketLoding = false.obs;
  TabController? tabController;
  RxInt pendingCount = 0.obs, attemptedCount = 0.obs, totalDocket = 0.obs;

  Rx<GlobalKey<FormState>> deliveryformKey = GlobalKey<FormState>().obs;
  RxList<DeliveryUpdateData> deliveryList = <DeliveryUpdateData>[].obs;
  RxList<Dockets> docketsList = <Dockets>[].obs;

  RxList<DeliveryUpdateRM> deliveryListDB = <DeliveryUpdateRM>[].obs;
  RxList<DocketsRM> docketsListDB = <DocketsRM>[].obs;
  RxList<DeliveryUpdateRM> hdrListDB = <DeliveryUpdateRM>[].obs;
  RxList<DocketsRM> dktListDB = <DocketsRM>[].obs;
  RxList<DocketsRM> setDatadktList = <DocketsRM>[].obs;
  RxList<ChartData> dataChartList = <ChartData>[].obs;
  var responseData = "".obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
    loadDocketApi();
  }

  loadDocketApi() async {
    databaseConfig();
    await getDocketList();
    await chartSetData();
  }

  getDocketList() async {
    int cCode = await PreferenceUtils()
        .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    String locationCode = await PreferenceUtils()
        .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    print("Get Location Code :${locationCode}");
    Map<String, dynamic> reqBody = {
      "Action": "DocketDeliveryUpdate",
      "Data": {"companyCode": cCode, "locationcode": "${locationCode}"}
    };
    print("Docket req :${reqBody}");
    deliveryList.clear();
    await deliveryUpdateApiCall(
      DeliveryReq(request: reqBody),
      ApiDataSource(),
      false,
      AppString.deliveryupdate,
    );
  }

  deliveryUpdateApiCall(RemoteRequest remoteRequest,
      ApiDataSource apiDataSource, bool? isFormData, String? apiName) async {
    print("Api Name :${apiName}");

    apiName == AppString.deliveryupdate
        ? isdocketLoding(true)
        : isLoading(true);

    try {
      result = await apiDataSource.makeRequest(remoteRequest, apiName!,
          isFormData: isFormData!);

      if (result.statusCode == 200) {
        if (apiName == AppString.deliveryupdate) {
          // responseData("${result.statusCode}");
          dktDeliveryResponse(result: result);
        }
      } else {
        CommonMethods.errorSnackBar(await response(result));
      }

      apiName == AppString.deliveryupdate
          ? isdocketLoding(false)
          : isLoading(false);
    } on SocketException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } catch (e) {
      print("Catce delivery $e");
    }
  }

  dktDeliveryResponse({required APIResult result}) async {
    print("Get length :${result.data["data"].length}");
    Map<String, String> dpkg = HashMap();

    var dktHdr = realm
        .all<DeliveryUpdateRM>()
        .query(
        'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query("IsScan == false");

    var dktDetails = realm
        .all<DocketsRM>()
        .query(
        'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query("IsDocketScan == false");

    print("Docket header :${dktHdr.length}");
    // print("Docket Details :${dktDetails.length}");
    docketsList.clear();
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        deliveryList.add(DeliveryUpdateData.fromJson(e));
        docketsList.add(Dockets.fromJson(e["dockets"]));
      });

      if (dktHdr.length == 0) {
        RxList<DeliveryUpdateRM> tempList = <DeliveryUpdateRM>[].obs;

        for (var dkt in deliveryList) {
          String originalDateString = "${dkt.sTSTM}";
          String bookDateStr = "${dkt.bookingDate}";

          DateTime originalDate = DateTime.parse(originalDateString);
          String desiredDateFormat = 'yyyy-MM-dd HH:mm:ss';
          String formatsTSNM = DateFormat(desiredDateFormat).format(originalDate);
          // print("formatsTSNM 1 :${formatsTSNM}");

          DateTime bookDate = DateTime.parse(bookDateStr);
          String formatbDate = DateFormat(desiredDateFormat).format(bookDate);
          // print("formatsTSNM 1 :${formatbDate}");

          var dktValue = DeliveryUpdateRM(
              dkt.dKTNO,
              uId: await PreferenceUtils()
                  .getStringPreference(PreferenceConstant.userName),
              sId: dkt.sId,
              cID: dkt.cID,
              sFX: dkt.sFX,
              cLOC: dkt.cLOC,
              oRGN: dkt.oRGN,
              dEST: dkt.dEST,
              aCTWT: dkt.aCTWT,
              cHRWT: dkt.cHRWT,
              pKGS: dkt.pKGS,
              cFTTOT: dkt.cFTTOT,
              vEHNO: dkt.vEHNO,
              sTS: dkt.sTS,
              sTSNM: dkt.sTSNM,
              bookingDate: formatbDate,
              sTSTM: formatsTSNM,
              oPSSTS: dkt.oPSSTS,
              iSDEL: dkt.iSDEL,
              eNTDT: dkt.eNTDT,
              eNTLOC: dkt.eNTLOC,
              eNTBY: dkt.eNTBY,
              mODBY: dkt.mODBY,
              mODDT: dkt.mODDT,
              mODLOC: dkt.mODLOC,
              lSNO: dkt.lSNO,
              mFNO: dkt.mFNO,
              tHC: dkt.tHC,
              dRSNO: dkt.dRSNO,
              IsScan: false);
          tempList.add(dktValue);
        }
        print("tempList :${tempList.length}");
        realm.write(() {
          realm.addAll(tempList);
        });
      } else {
        List<String> dktStr = [];
        for (var d in dktHdr) {
          dktStr.add(d.dKTNO!);
        }
        RxList<DeliveryUpdateRM> dktTempList = <DeliveryUpdateRM>[].obs;

        for (var dkt in deliveryList) {
          String originalDateString = "${dkt.sTSTM}";
          String bookDateStr = "${dkt.bookingDate}";
          print("check Data :$originalDateString");
          DateTime originalDate = DateTime.parse(originalDateString);
          String desiredDateFormat = 'yyyy-MM-dd HH:mm:ss';
          String formatsTSNM = DateFormat(desiredDateFormat).format(originalDate);
          // print("formatsTSNM 1 :$formatsTSNM");

          DateTime bookDate = DateTime.parse(bookDateStr);
          String formatbDate = DateFormat(desiredDateFormat).format(bookDate);

          if (dkt.dKTNO != null && dkt.pKGS != null) {
            dpkg["${dkt.dKTNO}"] = "${dkt.pKGS}";
          }

          print("Delivery DocketNo :${dkt.dKTNO}");
            var dktValue = DeliveryUpdateRM(
                dkt.dKTNO,
                uId: await PreferenceUtils()
                    .getStringPreference(PreferenceConstant.userName),
                sId: dkt.sId,
                cID: dkt.cID,
                sFX: dkt.sFX,
                cLOC: dkt.cLOC,
                oRGN: dkt.oRGN,
                dEST: dkt.dEST,
                aCTWT: dkt.aCTWT,
                cHRWT: dkt.cHRWT,
                pKGS: dkt.pKGS,
                cFTTOT: dkt.cFTTOT,
                vEHNO: dkt.vEHNO,
                sTS: dkt.sTS,
                sTSNM: dkt.sTSNM,
                bookingDate: formatbDate,
                sTSTM: formatsTSNM,
                oPSSTS: dkt.oPSSTS,
                iSDEL: dkt.iSDEL,
                eNTDT: dkt.eNTDT,
                eNTLOC: dkt.eNTLOC,
                eNTBY: dkt.eNTBY,
                mODBY: dkt.mODBY,
                mODDT: dkt.mODDT,
                mODLOC: dkt.mODLOC,
                lSNO: dkt.lSNO,
                mFNO: dkt.mFNO,
                tHC: dkt.tHC,
                dRSNO: dkt.dRSNO,
                IsScan: false);
            dktTempList.add(dktValue);
        }

        print("Delivery update Count :${dktTempList.length}");
        realm.write(() {
          realm.addAll(dktTempList,update:true);
        });
      }

      print("Docket Details Lenght :${docketsList.length}");
      print("Docket Details Lenght :${dktDetails.length}");
        RxList<DocketsRM> dktList = <DocketsRM>[].obs;
        for (var d in docketsList) {
          print("check PKg-2 :${dpkg["${d.dKTNO}"]}");
          var dktVar = DocketsRM(
            d.dKTNO,
            uId: await PreferenceUtils()
                .getStringPreference(PreferenceConstant.userName),
            tRNMOD: d.tRNMOD,
            cID: d.cID,
            dKTDT: d.dKTDT,
            pAYTYP: d.pAYTYP,
            pAYTYPNM: d.pAYTYPNM,
            bPARTY: d.bPARTY,
            bPARTYNM: d.bPARTYNM,
            oRGN: d.oRGN,
            cLOC: d.cLOC,
            iSCOM: d.iSCOM,
            cT_E: d.cSGE?.cT,
            mOB_E: d.cSGE?.mOB,
            iSAPP: d.iSAPP,
            pKGTY: d.pKGTY,
            gST_N: d.cSGN?.gST,
            eDD: d.eDD,
            fRTRT: d.fRTRT,
            fSTSN: d.fSTSN,
            gSTAMT: d.gSTAMT,
            iSLOCAL: d.iSLOCAL,
            IsDocketScan: false,
            pKGTYN: d.pKGTYN,
            fRTRTY: d.fRTRTY,
            gROAMT: d.gROAMT,
            gSTCHAMT: d.gSTCHAMT,
            docNo: d.docNo,
            iSODA: d.iSODA,
            oTHAMT: d.oTHAMT,
            rCM: d.rCM,
            cFTRATO: d.cFTRATO,
            rSKTYN: d.rSKTYN,
            fSTS: d.fSTS,
            iSVOL: d.iSVOL,
            dEST: d.dEST,
            rSKTY: d.rSKTY,
            fCT: d.fCT,
            tOTAMT: d.tOTAMT,
            nM_N: d.cSGN?.nM,
            tRNMODNM: d.tRNMODNM,
            tCT: d.tCT,
            aPPHNO: d.aPP?.aPPHNO,
            vEHNO: d.vEHNO,
            aPPRMK: d.aPP?.aPPRMK,
            sVCTYPN: d.sVCTYPN,
            aPNM: d.aPP?.aPNM,
            pKGS: d.pKGS,
            dktpKGS: dpkg["${d.dKTNO}"],
            cONTRACT: d.cONTRACT,
            aCTWT: d.aCTWT,
            cD_E: d.cSGE?.cD,
            fRTRTYN: d.fRTRTYN,
            nM_E: d.cSGE?.nM,
            cHRWT: d.cHRWT,
            pIN_E: d.cSGE?.pIN,
            cFTTOT: d.cFTTOT,
            aDD_E: d.cSGE?.aDD,
            iNVTOT: d.iNVTOT,
            gST_E: d.cSGE?.gST,
            eNTDT: d.eNTDT,
            tEL_E: d.cSGE?.tEL,
            eNTBY: d.eNTBY,
            aDDCD_E: d.cSGE?.aDDCD,
            pARTQTY: d.pARTQTY,
            cD_N: d.cSGN?.cD,
            eNTLOC: d.eNTLOC,
            cT_N: d.cSGN?.cT,
            oSTS: d.oSTS,
            pIN_N: d.cSGN?.pIN,
            sVCTYP: d.sVCTYP,
            aDD_N: d.cSGN?.aDD,
            oSTSN: d.oSTSN,
            mOB_N: d.cSGN?.mOB,
            mOD: d.mOD,
            tEL_N: d.cSGN?.tEL,
            sId: d.sId,
            aDDCD_N: d.cSGN?.aDDCD,
            cURR: d.cURR,
            fRTAMT: d.fRTAMT,
          );
          dktList.add(dktVar);
        }
        print("Upload-1 :${dktList.length}");
        realm.write(() {
          realm.addAll(dktList,update: true);
        });
        chartSetData();

      /*else {
        print("Upload-2 :${docketsList.length}");
        List<String> dktStr = [];
        for (var d in docketsList) {
          dktStr.add(d.dKTNO!);
        }
        RxList<DocketsRM> dktList = <DocketsRM>[].obs;
        for (var d in dktDetails) {
          if (!dktStr.contains(d.dKTNO)) {
            print("check PKg-1 :${dpkg["${d.dKTNO}"]}");
            var dktVar = DocketsRM(
              d.dKTNO,
              uId: await PreferenceUtils()
                  .getStringPreference(PreferenceConstant.userName),
              tRNMOD: d.tRNMOD,
              cID: d.cID,
              dKTDT: d.dKTDT,
              pAYTYP: d.pAYTYP,
              pAYTYPNM: d.pAYTYPNM,
              bPARTY: d.bPARTY,
              bPARTYNM: d.bPARTYNM,
              oRGN: d.oRGN,
              cLOC: d.cLOC,
              iSCOM: d.iSCOM,
              cT_E: d.cT_E,
              mOB_E: d.mOB_E,
              iSAPP: d.iSAPP,
              pKGTY: d.pKGTY,
              gST_N: d.gST_N,
              eDD: d.eDD,
              fRTRT: d.fRTRT,
              fSTSN: d.fSTSN,
              gSTAMT: d.gSTAMT,
              iSLOCAL: d.iSLOCAL,
              IsDocketScan: false,
              pKGTYN: d.pKGTYN,
              fRTRTY: d.fRTRTY,
              gROAMT: d.gROAMT,
              gSTCHAMT: d.gSTCHAMT,
              docNo: d.docNo,
              iSODA: d.iSODA,
              oTHAMT: d.oTHAMT,
              rCM: d.rCM,
              cFTRATO: d.cFTRATO,
              rSKTYN: d.rSKTYN,
              fSTS: d.fSTS,
              iSVOL: d.iSVOL,
              dEST: d.dEST,
              rSKTY: d.rSKTY,
              fCT: d.fCT,
              tOTAMT: d.tOTAMT,
              nM_N: d.nM_N,
              tRNMODNM: d.tRNMODNM,
              tCT: d.tCT,
              aPPHNO: d.aPPHNO,
              vEHNO: d.vEHNO,
              aPPRMK: d.aPPRMK,
              sVCTYPN: d.sVCTYPN,
              aPNM: d.aPNM,
              pKGS: d.pKGS,
              dktpKGS: dpkg["${d.dKTNO}"],
              cONTRACT: d.cONTRACT,
              aCTWT: d.aCTWT,
              cD_E: d.cD_E,
              fRTRTYN: d.fRTRTYN,
              nM_E: d.nM_E,
              cHRWT: d.cHRWT,
              pIN_E: d.pIN_E,
              cFTTOT: d.cFTTOT,
              aDD_E: d.aDD_E,
              iNVTOT: d.iNVTOT,
              gST_E: d.gST_E,
              eNTDT: d.eNTDT,
              tEL_E: d.tEL_E,
              eNTBY: d.eNTBY,
              aDDCD_E: d.aDDCD_E,
              pARTQTY: d.pARTQTY,
              cD_N: d.cD_N,
              eNTLOC: d.eNTLOC,
              cT_N: d.cT_N,
              oSTS: d.oSTS,
              pIN_N: d.pIN_N,
              sVCTYP: d.sVCTYP,
              aDD_N: d.aDD_N,
              oSTSN: d.oSTSN,
              mOB_N: d.mOB_N,
              mOD: d.mOD,
              tEL_N: d.tEL_N,
              sId: d.sId,
              aDDCD_N: d.aDDCD_N,
              cURR: d.cURR,
              fRTAMT: d.fRTAMT,
            );
            dktList.add(dktVar);
          }else {
            print("check PKg :${dpkg["${d.dKTNO}"]}");
            var dktVar = DocketsRM(
              d.dKTNO,
              uId: await PreferenceUtils()
                  .getStringPreference(PreferenceConstant.userName),
              tRNMOD: d.tRNMOD,
              cID: d.cID,
              dKTDT: d.dKTDT,
              pAYTYP: d.pAYTYP,
              pAYTYPNM: d.pAYTYPNM,
              bPARTY: d.bPARTY,
              bPARTYNM: d.bPARTYNM,
              oRGN: d.oRGN,
              cLOC: d.cLOC,
              iSCOM: d.iSCOM,
              cT_E: d.cT_E,
              mOB_E: d.mOB_E,
              iSAPP: d.iSAPP,
              pKGTY: d.pKGTY,
              gST_N: d.gST_N,
              eDD: d.eDD,
              fRTRT: d.fRTRT,
              fSTSN: d.fSTSN,
              gSTAMT: d.gSTAMT,
              iSLOCAL: d.iSLOCAL,
              IsDocketScan: false,
              pKGTYN: d.pKGTYN,
              fRTRTY: d.fRTRTY,
              gROAMT: d.gROAMT,
              gSTCHAMT: d.gSTCHAMT,
              docNo: d.docNo,
              iSODA: d.iSODA,
              oTHAMT: d.oTHAMT,
              rCM: d.rCM,
              cFTRATO: d.cFTRATO,
              rSKTYN: d.rSKTYN,
              fSTS: d.fSTS,
              iSVOL: d.iSVOL,
              dEST: d.dEST,
              rSKTY: d.rSKTY,
              fCT: d.fCT,
              tOTAMT: d.tOTAMT,
              nM_N: d.nM_N,
              tRNMODNM: d.tRNMODNM,
              tCT: d.tCT,
              aPPHNO: d.aPPHNO,
              vEHNO: d.vEHNO,
              aPPRMK: d.aPPRMK,
              sVCTYPN: d.sVCTYPN,
              aPNM: d.aPNM,
              pKGS: d.pKGS,
              dktpKGS: dpkg["${d.dKTNO}"],
              cONTRACT: d.cONTRACT,
              aCTWT: d.aCTWT,
              cD_E: d.cD_E,
              fRTRTYN: d.fRTRTYN,
              nM_E: d.nM_E,
              cHRWT: d.cHRWT,
              pIN_E: d.pIN_E,
              cFTTOT: d.cFTTOT,
              aDD_E: d.aDD_E,
              iNVTOT: d.iNVTOT,
              gST_E: d.gST_E,
              eNTDT: d.eNTDT,
              tEL_E: d.tEL_E,
              eNTBY: d.eNTBY,
              aDDCD_E: d.aDDCD_E,
              pARTQTY: d.pARTQTY,
              cD_N: d.cD_N,
              eNTLOC: d.eNTLOC,
              cT_N: d.cT_N,
              oSTS: d.oSTS,
              pIN_N: d.pIN_N,
              sVCTYP: d.sVCTYP,
              aDD_N: d.aDD_N,
              oSTSN: d.oSTSN,
              mOB_N: d.mOB_N,
              mOD: d.mOD,
              tEL_N: d.tEL_N,
              sId: d.sId,
              aDDCD_N: d.aDDCD_N,
              cURR: d.cURR,
              fRTAMT: d.fRTAMT,
            );
            dktList.add(dktVar);
          }
        }
        print("check Docket update :${dktList.length}");
        realm.write(() {
          realm.addAll(dktList,update:true);
        });
      }*/
    }

    var hdm = realm
        .all<DeliveryUpdateRM>()
        .query(
        'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query("IsScan == false");
    // print("Header Data :${jsonEncode(hdm)}");
    var dm = realm
        .all<DocketsRM>()
        .query(
        'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query("IsDocketScan == false");
    if(hdm.length != 0){
      deliveryListDB.addAll(hdm);
    }
    if(dm.length != 0){
      docketsListDB.addAll(dm);
    }

    var deliveredHdm = realm
        .all<DeliveryUpdateRM>()
        .query(
        'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query("IsScan == true");
    var deliveredDm = realm
        .all<DocketsRM>()
        .query(
        'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query("IsDocketScan == true");

    if(deliveredHdm.length != 0){
      hdrListDB.addAll(deliveredHdm);
    }
    if(deliveredDm.length != 0){
      dktListDB.addAll(deliveredDm);
    }
  }

  databaseConfig() async {
    final config = Configuration.local(
        [DeliveryUpdateRM.schema, DocketsRM.schema],
        schemaVersion: AppUrls.databaseVersion,
        path: await absolutePath("webXTmsDB.realm"));
    realm = Realm(config);
  }

  chartSetData() async{

    totalDocket.value = 0;
    attemptedCount.value = 0;
    pendingCount.value = 0;

    setDatadktList.clear();
    var getDocketList = realm
        .all<DocketsRM>()
        .query('uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"');
    print("chart Lenght :${getDocketList.length}");
    setDatadktList.addAll(getDocketList);

    for (var getList in setDatadktList) {
      totalDocket.value++;
      if (getList.IsDocketScan!) {
        attemptedCount.value++;
      } else {
        pendingCount.value++;
      }
    }

    print("chart load :${dataChartList.value.length}");
    dataChartList.value = [
      ChartData(
        '',
        attemptedCount.value.toDouble(),
        Colors.green,
      ),
      ChartData('', pendingCount.value.toDouble(), Colors.red)
    ].obs;

    print("chart load check :${dataChartList.value.length}");
  }

}

class ChartData {
  ChartData(this.x, this.y, [this.color]);

  final String x;
  final double y;
  final Color? color;
}
