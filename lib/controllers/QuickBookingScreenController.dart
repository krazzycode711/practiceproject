import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:intl/intl.dart';
import 'package:realm/realm.dart';
import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../database/RealmDatabaseModel.dart';
import '../model/BillingPartyModel.dart';
import '../model/DestinationResponseModel.dart';
import '../model/FromCityResponseModel.dart';
import '../model/MaterialTypeListModel.dart';
import '../model/PaybaseTypeListModel.dart';
import '../model/PincodeListModel.dart';
import '../model/ToCityResponseModel.dart';
import '../requestModel/QuickBookingReq.dart';
import '../requestModel/QuickReq.dart';
import '../requestModel/customer_name_request.dart';
import '../utils/AppUrls.dart';
import '../utils/app_string.dart';
import '../utils/common_methods.dart';
import '../utils/my_colors.dart';
import '../utils/my_text.dart';
import '../utils/my_toast.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';

class QuickBookingScreenController extends GetxController {
  Rx<GlobalKey<FormState>> quickformKey = GlobalKey<FormState>().obs;
  late APIResult result;
  RxBool isLoading = false.obs;
  RxBool isContractPartyLoading = false.obs;
  RxBool isCityLoading = false.obs;
  RxBool isDestinationLoading = false.obs;
  RxBool isFromCityLoading = false.obs;
  RxBool ispaybaseLoading = false.obs;
  RxBool ismaterialLoading = false.obs;
  RxString billcode = "".obs;
  RxString destinationCode = "".obs;
  RxString paybaseCode = "".obs;
  RxString materialCode = "".obs;
  RxInt strChargeWight = 0.obs;
  RxInt strActualWight = 0.obs;
  // var platform = MethodChannel('com.webx.dimension');
  static const platform = MethodChannel('com.webx.dimension');
  String _nativeResponse = "Waiting for data...";
  late Realm realm;

  Rx<TextEditingController> docketDateController = TextEditingController().obs;
  Rx<TextEditingController> docketTimeController = TextEditingController().obs;
  Rx<TextEditingController> docketNoController = TextEditingController().obs;

  Rx<TextEditingController> pincodeListController = TextEditingController().obs;
  Rx<TextEditingController> vehicleNoController = TextEditingController().obs;
  Rx<TextEditingController> heightController = TextEditingController().obs;
  Rx<TextEditingController> originNoController = TextEditingController().obs;
  Rx<TextEditingController> noOfPkgController = TextEditingController().obs;
  Rx<TextEditingController> widthController = TextEditingController().obs;
  Rx<TextEditingController> lenghtController = TextEditingController().obs;
  Rx<TextEditingController> actualWeightController =
      TextEditingController().obs;
  Rx<TextEditingController> paybaseTypeController = TextEditingController().obs;
  Rx<TextEditingController> chargeWeightController =
      TextEditingController().obs;

  Rx<TextEditingController> paybaseListController = TextEditingController().obs;
  RxList<PaybaseTypeData> paybaseList = <PaybaseTypeData>[].obs;
  RxList<PaybaseTypeData> paybaseListOrg = <PaybaseTypeData>[].obs;
  Rx<PaybaseTypeData> selectedPaybaseType = PaybaseTypeData().obs;

  Rx<TextEditingController> materialListController =
      TextEditingController().obs;
  RxList<MaterialData> materialList = <MaterialData>[].obs;
  RxList<MaterialData> materialListOrg = <MaterialData>[].obs;
  Rx<MaterialData> selectedmaterialType = MaterialData().obs;

  RxList<BillingParty> billingPartyList = <BillingParty>[].obs;
  RxList<BillingParty> billingPartyListOrg = <BillingParty>[].obs;
  Rx<BillingParty> selectedBillingParty = BillingParty().obs;
  Rx<TextEditingController> billingPartyController =
      TextEditingController().obs;

  Rx<TextEditingController> destinationController = TextEditingController().obs;
  RxList<DestinationResponseModel> destinationList =
      <DestinationResponseModel>[].obs;
  RxList<DestinationResponseModel> destinationListOrg =
      <DestinationResponseModel>[].obs;
  Rx<DestinationResponseModel> selectedDestination =
      DestinationResponseModel().obs;

  Rx<TextEditingController> fromCityController = TextEditingController().obs;
  RxList<FromCityData> fromCityList = <FromCityData>[].obs;
  RxList<FromCityData> fromCityListOrg = <FromCityData>[].obs;
  Rx<FromCityData> selectedfromCity = FromCityData().obs;

  Rx<TextEditingController> toCityController = TextEditingController().obs;
  RxList<ToCityResponseModel> toCityList = <ToCityResponseModel>[].obs;
  RxList<ToCityResponseModel> toCityListOrg = <ToCityResponseModel>[].obs;
  Rx<ToCityResponseModel> selectedToCity = ToCityResponseModel().obs;

  final FocusNode chargeWeightFocusNode = FocusNode();
  RxBool isChargeWeightFocused = false.obs;
  RxBool valuefirst = false.obs;
  RxBool IsWalkIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    chargeWeightFocusNode.addListener(() {
      isChargeWeightFocused.value = chargeWeightFocusNode.hasFocus;
    });
    databaseConfig();
    multipleAPIcall();
  }

  @override
  void onClose() {
    chargeWeightFocusNode.dispose();
    super.onClose();
  }

  multipleAPIcall() async {
    originNoController.value.text = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    await getPaybaseTypeRequest(searchVal: "");
    await getmaterialTypeRequest(searchVal: "");
  }

  Future<void> quickBookingApisCall(RemoteRequest remoteRequest,
      ApiDataSource apiDataSource, bool? isFormData, String? apiName) async {
    print("API Name :${apiName}");
    apiName == AppString.paybaseType
        ? ispaybaseLoading(true)
        : apiName == AppString.materialType
            ? ismaterialLoading(true)
            : apiName == AppString.fromCityapp
                ? isFromCityLoading(true)
                : apiName == AppString.toCityapp
                    ? isCityLoading(true)
                    : apiName == AppString.destinationfromapi
                        ? isDestinationLoading(true)
                        : apiName == AppString.contractParty
                            ? isContractPartyLoading(true)
                            : isLoading(true);
    try {
      result = await apiDataSource.makeRequest(remoteRequest, apiName!,
          isFormData: isFormData!);
      if (result.statusCode == 200) {
        if (apiName == AppString.paybaseType) {
          paybaseTypeResp(result: result);
        } else if (apiName == AppString.materialType) {
          materialTypeResp(result: result);
        } else if (apiName == AppString.contractParty) {
          billingPartyResponse(result: result);
        } else if (apiName == AppString.destinationfromapi) {
          destinationResponse(result: result);
        } else if (apiName == "quickBook") {
          quickBookingResponse(result: result);
        } else if (apiName == AppString.fromCityapp) {
          fromCityFromOriginResponse(result: result);
        } else if (apiName == AppString.toCityapp) {
          toCityResponse(result: result);
        }
      } else {
        CommonMethods.errorSnackBar(await response(result));
      }
    } on SocketException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } catch (e) {
      print("Catce error-123 $e");
    }

    apiName == AppString.paybaseType
        ? ispaybaseLoading(false)
        : apiName == AppString.materialType
            ? ismaterialLoading(false)
            : apiName == AppString.fromCityapp
                ? isFromCityLoading(false)
                : apiName == AppString.toCityapp
                    ? isCityLoading(false)
                    : apiName == AppString.toCityapp
                        ? ismaterialLoading(false)
                        : apiName == AppString.destinationfromapi
                            ? isDestinationLoading(false)
                            : apiName == AppString.contractParty
                                ? isContractPartyLoading(false)
                                : isLoading(false);
  }

  updateQuickBooking() async {
    final isValidate = quickformKey.value.currentState?.validate();
    print("check Update :${isValidate}");
    if (isValidate != true) {
      return;
    }

    await quickBookingApisCall(
      UpdateQuickBooking(request: await getQuickBookingRequest()),
      ApiDataSource(),
      false,
      "quickBook",
    );
  }

  getFromCityApiRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    String locationCode = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    Map<String, dynamic> requestBody = {
      "Action": "Destination",
      "Data": {"companyCode": cCode, "locCity": "${searchVal}"}
    };
    print("onLoad FromCity :${requestBody.toString()}");
    fromCityList.clear();
    await quickBookingApisCall(
      FromCityOriginRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.fromCityapp,
    );
  }

  getPaybaseTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad Paybase");

    Map<String, dynamic> requestBody = {
      "Action": "PaymentType",
      "Data": {"companyCode": cCode, "codeType": "PAYTYP"}
    };

    await quickBookingApisCall(
      CustomerNameRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.paybaseType,
    );
  }

  getmaterialTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad material");

    Map<String, dynamic> requestBody = {
      "Action": "PaymentType",
      "Data": {"companyCode": cCode, "codeType": "PROD"}
    };
    await quickBookingApisCall(
      CustomerNameRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.materialType,
    );
  }

  getBillingPartyTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad Paybase :${cCode}");
    // Map<String, dynamic> requestBody = {"TenantId": a};
    Map<String, dynamic> requestBody = {
      "Action": "BillingParty",
      "Data": {"companyCode": cCode, "partyCode": "${searchVal}"}
    };
    billingPartyList.clear();
    // picodeListOrg.clear();
    await quickBookingApisCall(
      BillingPartyRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.contractParty,
    );
  }

  getDestinationRequest({required String searchVal}) async {
    destinationList.clear();
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("Destination code :${cCode}");
    Map<String, dynamic> requestBody = {
      "Action": "Destination",
      "Data": {"companyCode": cCode, "locCity": "${searchVal}"}
    };
    await quickBookingApisCall(
      FromCityRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.destinationfromapi,
    );
  }

  bindToCityData({required String searchVal}) async {
    toCityList.clear();
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("BindCity code :${cCode}");
    Map<String, dynamic> requestBody = {
      "Action": "Destination",
      "Data": {"companyCode": cCode, "locCity": "${searchVal}"}
    };
    await quickBookingApisCall(
      FromCityRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.toCityapp,
    );
  }

  paybaseTypeResp({required APIResult result}) {
    print("paybaseType :${result.runtimeType}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        paybaseList.add(
          PaybaseTypeData(
              codeId: element['codeId'],
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
      });
    }
  }

  materialTypeResp({required APIResult result}) {
    print("Material Type :${result.runtimeType}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        materialList.add(
          MaterialData(
              codeId: element['codeId'],
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
      });
      print("MaterialData list :${materialList.length}");
    }
  }

  Future<void> billingPartyResponse({required APIResult result}) async {
    print("BillingParty Data :${result.data}");
    if (result.data["data"].isNotEmpty) {
      await Future.delayed(Duration(milliseconds: 300)); // ADD THIS DELAY

      result.data["data"].forEach((e) {
        billingPartyList.add(
          BillingParty(
            customerName: e['customerName'],
            pinCode: e['PinCode'],
            city: e['city'],
            state: e['state'],
            country: e['Country'],
            customerCode: e['customerCode'],
            companyCode: e['companyCode'],
          ),
        );
      });

      print("FromCity All: ${billingPartyList.length}");
      // Then call update or setState if needed
    }
  }



  fromCityFromOriginResponse({required APIResult result}) {
    print("FromCity Code:${result.data["data"]}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        fromCityList.add(
          FromCityData(
              locCode: e['locCode'],
              locName: e['locName'],
              reportLoc: e['reportLoc'],
              locPincode: e['locPincode'],
              locRegion: e['locRegion'],
              locCountry: e['locCountry'],
              locCity: e['locCity'],
              locState: e['locState'],
              locStateId: e['locStateId'],
              companyCode: e['companyCode']),
        );
        print("FromCity All:${fromCityList.length}");
      });
    }
  }

  destinationResponse({required APIResult result}) {
    print("Destination Response :${result.data["data"]}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        destinationList.add(
          DestinationResponseModel(
              locCode: e['locCode'],
              locName: e['locName'],
              reportLoc: e['reportLoc'],
              locPincode: e['locPincode'],
              locRegion: e['locRegion'],
              locCountry: e['locCountry'],
              locCity: e['locCity'],
              locState: e['locState'],
              locStateId: e['locStateId'],
              companyCode: e['companyCode']),
        );
      });
    }
  }

  toCityResponse({required APIResult result}) {
    print("ToCity Response :${result.data["data"]}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        toCityList.add(
          ToCityResponseModel(
              locCode: e['locCode'],
              locName: e['locName'],
              reportLoc: e['reportLoc'],
              locPincode: e['locPincode'],
              locRegion: e['locRegion'],
              locCountry: e['locCountry'],
              locCity: e['locCity'],
              locState: e['locState'],
              locStateId: e['locStateId'],
              companyCode: e['companyCode']),
        );
        print("toCity All:${fromCityList.length}");
      });
    }
  }

  Future<Map<String, dynamic>> getQuickBookingRequest() async {
    String utcDate =
        "${docketDateController.value.text.toString() ?? ""} ${docketTimeController.value.text.toString() ?? ""}";
    print("get Date :${utcDate}");
    DateFormat inputFormat = DateFormat("dd/MM/yyyy h:mm a");
    DateTime dateTime = inputFormat.parseLoose(utcDate);
    DateTime utcDateTime = dateTime.toUtc();

    // DateTime dateTime = DateFormat("dd/MM/yyyy'T'h:mm a").parse(utcDate).toUtc();

    String utcDatestr = "${utcDateTime}";
    // String utcDatestr = DateFormat("dd/MM/yyyy hh:mm a").format(utcDateTime);

    print("get UTC Date :${utcDatestr}");

    QuickReq r = QuickReq();
    Data d = Data();
    DataChange dc = DataChange();
    r.action = "QuickBooking";
    d.companyCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    d.docType = "CN";
    d.branch = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    d.finYear = 2425;
    dc.cID = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    dc.dKTNO = docketNoController.value.text.toString() ?? "";
    dc.dKTDT = utcDatestr ?? "";
    dc.mATTYP = materialCode.value ?? "";
    dc.mATTYPNM = materialListController.value.text.toString() ?? "";
    dc.pAYTYP = paybaseCode.value ?? "";
    dc.pAYTYPNM = paybaseListController.value.text.toString() ?? "";
    dc.bPARTY = IsWalkIn.value ? "C8888" : billcode.toString() ?? "";
    dc.bPARTYNM = billingPartyController.value.text.toString() ?? "";
    dc.oRGN = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    dc.cLOC = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    dc.iSCOM = false;
    dc.dEST = destinationCode.value ?? "";
    dc.fCT = fromCityController.value.text.toString() ?? "";
    dc.tCT = toCityController.value.text.toString() ?? "";
    dc.vEHNO = vehicleNoController.value.text.toString() ?? "";
    dc.pKGS = int.parse(noOfPkgController.value.text ?? "0") ?? 0;
    dc.aCTWT = int.parse(actualWeightController.value.text ?? "0") ?? 0;
    dc.cHRWT = int.parse(chargeWeightController.value.text ?? "0") ?? 0;
    dc.cFTTOT = 0;
    dc.eNTDT = utcDatestr ?? "";
    dc.eNTBY = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.userId) ??
        "";
    dc.eNTLOC = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    dc.oSTS = 0;
    dc.oSTSN = "Awaiting Completion";
    dc.mOD = "LTL";
    dc.cURR = "INR";
    d.dataChange = dc;
    d.party = billingPartyController.value.text.toString() ?? "";
    r.data = d;

    var dID =
        "${await PreferenceUtils().getIntPreference(PreferenceConstant.companyCode)}-${docketNoController.value.text.toString()}";

    /*var req = {
      "Action": "QuickBooking",
      "Data": {
        "companyCode": await PreferenceUtils()
                .getIntPreference(PreferenceConstant.companyCode) ??
            0,
        "docType": "CN",
        "branch": await PreferenceUtils()
                .getStringPreference(PreferenceConstant.branchCode) ??
            "",
        "finYear": 2425,
        "data": {
          "cID": await PreferenceUtils()
                  .getIntPreference(PreferenceConstant.companyCode) ??
              0,
          "dKTNO": docketNoController.value.text.toString() ?? "",
          "dKTDT": docketDateController.value.text.toString() ?? "",
          "pAYTYP": paybaseListController.value.text.toString() ?? "",
          "pAYTYPNM": paybaseListController.value.text.toString() ?? "",
          "bPARTY": billcode.toString() ?? "",
          "bPARTYNM": billingPartyController.value.text.toString() ?? "",
          "oRGN": await PreferenceUtils()
                  .getStringPreference(PreferenceConstant.branchCode) ??
              "",
          "cLOC": await PreferenceUtils()
                  .getStringPreference(PreferenceConstant.branchCode) ??
              "",
          "iSCOM": false,
          // "dEST": destinationController.value.text.toString() ?? "",
          "dEST": destinationCode ?? "",
          "fCT": fromCityController.value.text.toString() ?? "",
          "tCT": toCityController.value.text.toString() ?? "",
          "vEHNO": vehicleNoController.value.text.toString() ?? "",
          "pKGS": noOfPkgController.value.text.toString() ?? "",
          "aCTWT": actualWeightController.value.text.toString() ?? "",
          "cHRWT": chargeWeightController.value.text.toString() ?? "",
          "cFTTOT": 0,
          "eNTDT": docketDateController.value.text.toString() ?? "",
          "eNTBY": await PreferenceUtils()
                  .getStringPreference(PreferenceConstant.userId) ??
              "",
          "eNTLOC": await PreferenceUtils()
                  .getStringPreference(PreferenceConstant.branchCode) ??
              "",
          "oSTS": 0,
          "oSTSN": "Awaiting Completion",
          "mOD": "LTL",
          "cURR": "INR"
        },
        "party": billingPartyController.value.text.toString() ?? ""
      }
    };*/

    print("Booking Req : ${r}");
    Map<String, dynamic> data = r.toJson();
    return data;
  }

  quickBookingResponse({required APIResult result}) async {
    RxList<DocketsBookRM> tempDktList = <DocketsBookRM>[].obs;
    String currentDate = "${docketDateController.value.text.toString() ?? ""} ${docketTimeController.value.text.toString() ?? ""}";

    try{
      var bookDkt = DocketsBookRM(
          uId: await PreferenceUtils()
              .getStringPreference(PreferenceConstant.userName),
          docketNo: "${result.data["data"]}",
          dktDate: currentDate,docketDate: docketDateController.value.text);

      tempDktList.add(bookDkt);
      realm.write(() {
        realm.addAll(tempDktList);
      });
    }catch(e){
      print("Exception :${e.toString()}");
    }


    BuildContext? getXContext = Get.context;
    showDialog(
        context: getXContext!,
        builder: (_) => CustomEventDialog(result.data["data"]));
  }

  databaseConfig() async {
    final config = Configuration.local(
        [DeliveryUpdateRM.schema, DocketsRM.schema, DocketsBookRM.schema],
        schemaVersion: AppUrls.databaseVersion,
        path: await absolutePath("webXTmsDB.realm"));
    realm = Realm(config);
  }

  Future<void> getCheckDimenstionData() async {
    try {
      final String result = await platform.invokeMethod('scanDimensions');

      final Map<String, dynamic> dimensionData = json.decode(result);


        _nativeResponse = "${dimensionData}";
        print("Received Data: $_nativeResponse");

        lenghtController.value.text = dimensionData['length'].toString();
        widthController.value.text = dimensionData['width'].toString();
        heightController.value.text = dimensionData['height'].toString();
    } on PlatformException catch (e) {

        _nativeResponse = "Failed to get data: '${e.message}'.";

    } on FormatException catch (e) {
      print("JSON Format Error: ${e.message}");
    }
  }
}

class CustomEventDialog extends StatefulWidget {
  String dktNo;

  CustomEventDialog(this.dktNo, {Key? key}) : super(key: key);

  @override
  CustomEventDialogState createState() => new CustomEventDialogState();
}

class CustomEventDialogState extends State<CustomEventDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 160,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          color: Colors.white,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Wrap(
            children: <Widget>[
              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                color: Colors.lightGreen[400],
                child: Column(
                  children: <Widget>[
                    Container(height: 10),
                    Icon(Icons.verified_user, color: Colors.white, size: 80),
                    Container(height: 10),
                    // Text("${widget.dktNo}", style: MyText.title(context)!.copyWith(color: Colors.white)),
                    Text("${widget.dktNo}",
                        textAlign: TextAlign.center,
                        style: MyText.subhead(context)!
                            .copyWith(color: Colors.white)),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                child: Column(
                  children: <Widget>[
                    Text("GCN booked successfully..",
                        textAlign: TextAlign.center,
                        style: MyText.subhead(context)!
                            .copyWith(color: MyColors.grey_60)),
                    Container(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen[500],
                        elevation: 0,
                        padding:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 40),
                        shape: RoundedRectangleBorder(
                            borderRadius: new BorderRadius.circular(18.0)),
                      ),
                      child: Text("Ok", style: TextStyle(color: Colors.white)),
                      onPressed: () {
                        Navigator.of(context).pop();
                        // MyToast.show("Get Started clicked", context);
                        Get.offAndToNamed(webxAppRouts.dashboardScreen);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
