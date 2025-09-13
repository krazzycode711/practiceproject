import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../model/BillingPartyModel.dart';
import '../model/CarriarTypeResponseModel.dart';
import '../model/ContainerDetailsModel.dart';
import '../model/FromCityResponseModel.dart';
import '../model/MultiLocationStrModel.dart';
import '../model/MultilocationModel.dart';
import '../model/PaybaseTypeListModel.dart';
import '../model/PrqEntryResponse.dart';
import '../model/ToCityResponseModel.dart';
import '../model/TruckTypeModel.dart';
import '../requestModel/PrqUpdateRequest.dart';
import '../requestModel/customer_name_request.dart';
import '../utils/app_string.dart';
import '../utils/common_methods.dart';
import '../utils/my_colors.dart';
import '../utils/my_text.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';

class PrqUpdateScreenController extends GetxController {
  Rx<GlobalKey<FormState>> prqformKey = GlobalKey<FormState>().obs;
  late APIResult result;
  RxBool isLoading = false.obs;
  RxBool isContractPartyLoading = false.obs;
  RxBool isCityLoading = false.obs;
  RxBool isFromCityLoading = false.obs;
  RxBool ispaybaseLoading = false.obs;
  RxBool isDestinationLoading = false.obs;
  RxBool isCarriarTypeLoading = false.obs;
  RxBool istruckCapacityLoading = false.obs;
  RxBool isMutilocationLoading = false.obs;
  RxBool iscontainerLoading = false.obs;
  RxBool isPRQLoading = false.obs;
  RxBool isCarrierSelect = false.obs;
  RxString billcode = "".obs;
  RxString truckValue = "".obs;
  RxString conCode = "".obs;
  RxString loadCapacityStr = "".obs;

  Rx<TextEditingController> docketDateController = TextEditingController().obs;
  Rx<TextEditingController> docketTimeController = TextEditingController().obs;
  Rx<TextEditingController> pickAddressController = TextEditingController().obs;
  Rx<TextEditingController> contactNoController = TextEditingController().obs;
  Rx<TextEditingController> containorCapacityController =
      TextEditingController().obs;
  Rx<TextEditingController> contractAmountController =
      TextEditingController().obs;
  Rx<TextEditingController> orderNoController = TextEditingController().obs;
  Rx<TextEditingController> orderDataController = TextEditingController().obs;
  Rx<TextEditingController> orderByController = TextEditingController().obs;
  Rx<TextEditingController> remarksController = TextEditingController().obs;
  Rx<TextEditingController> orderDateController = TextEditingController().obs;

  Rx<TextEditingController> billingPartyController =
      TextEditingController().obs;

  // RxList<String> multiLocationList = <String>[].obs;
  RxList<BillingParty> billingPartyList = <BillingParty>[].obs;
  RxList<BillingParty> billingPartyListOrg = <BillingParty>[].obs;
  Rx<BillingParty> selectedBillingParty = BillingParty().obs;

  Rx<TextEditingController> paybaseListController = TextEditingController().obs;
  RxList<PaybaseTypeData> paybaseList = <PaybaseTypeData>[].obs;
  RxList<PaybaseTypeData> paybaseListOrg = <PaybaseTypeData>[].obs;
  Rx<PaybaseTypeData> selectedPaybaseType = PaybaseTypeData().obs;

  Rx<TextEditingController> carrierTypeController = TextEditingController().obs;
  RxList<CarriarTypeData> carriarTypeList = <CarriarTypeData>[].obs;
  Rx<CarriarTypeData> selectedcarriarType = CarriarTypeData().obs;

  Rx<TextEditingController> mutliLocationController =
      TextEditingController().obs;
  RxList<MultiLocationData> mutliLocationList = <MultiLocationData>[].obs;
  RxList<MultiLocationStrModel> mList = <MultiLocationStrModel>[].obs;
  Rx<MultiLocationStrModel> selectedmutliLocation = MultiLocationStrModel().obs;

  Rx<TextEditingController> truckCapacityController =
      TextEditingController().obs;
  RxList<TruckTypeData> truckCapacityList = <TruckTypeData>[].obs;
  RxList<TruckTypeData> truckCapacityOrg = <TruckTypeData>[].obs;
  Rx<TruckTypeData> selectedtruckCapacity = TruckTypeData().obs;

  Rx<TextEditingController> containerTypeController =
      TextEditingController().obs;
  RxList<ContainerData> containerList = <ContainerData>[].obs;
  RxList<ContainerData> containerListOrg = <ContainerData>[].obs;
  Rx<ContainerData> selectedContainer = ContainerData().obs;

  Rx<TextEditingController> fromCityController = TextEditingController().obs;
  RxList<FromCityData> fromCityList = <FromCityData>[].obs;
  RxList<FromCityData> fromCityListOrg = <FromCityData>[].obs;
  Rx<FromCityData> selectedfromCity = FromCityData().obs;

  Rx<TextEditingController> toCityController = TextEditingController().obs;
  RxList<ToCityResponseModel> toCityList = <ToCityResponseModel>[].obs;
  RxList<ToCityResponseModel> toCityListOrg = <ToCityResponseModel>[].obs;
  Rx<ToCityResponseModel> selectedToCity = ToCityResponseModel().obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    prqMutipleApiCall();
  }

  prqMutipleApiCall() async {
    await getTruckCapacityRequest(searchVal: "");
    await getPaybaseTypeRequest(searchVal: "");
    await getCarriarTypeRequest(searchVal: "");
    await getMultiLocationRequest(searchVal: "");
    await getContainerRequest(searchVal: "");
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

  getPaybaseTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("PRQ Paybase");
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

  getCarriarTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    Map<String, dynamic> requestBody = {
      "Action": "CarriarType",
      "Data": {"companyCode": cCode, "codeType": "CARTYP"}
    };
    print("PRQ CarriarType :${requestBody}");
    await quickBookingApisCall(
      CarriarTypeRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.CarriarType,
    );
  }

  getContainerRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    Map<String, dynamic> requestBody = {
      "Action": "getContainer",
      "Data": {"companyCode": cCode, "codeType": "CARTYP"}
    };
    print("PRQ CarriarType :${requestBody}");
    await quickBookingApisCall(
      CarriarTypeRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.container,
    );
  }

  getMultiLocationRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    String userId = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.getUserId) ??
        "";

    Map<String, dynamic> requestBody = {
      "Action": "MultiLocation",
      "Data": {"companyCode": cCode, "userId": "${userId}"}
    };
    print("PRQ MultiLocation :${requestBody}");
    await quickBookingApisCall(
      CarriarTypeRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.getMultiLocation,
    );
  }

  getTruckCapacityRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    Map<String, dynamic> requestBody = {
      "Action": "CarriarType",
      "Data": {"companyCode": cCode, "codeType": "VEHSIZE"}
    };
    print("PRQ TruckType :${requestBody}");
    await quickBookingApisCall(
      TruckTypeRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.TruckType,
    );
  }

  Future<void> quickBookingApisCall(RemoteRequest remoteRequest,
      ApiDataSource apiDataSource, bool? isFormData, String? apiName) async {
    print("PRQ API Name :${apiName}");

    apiName == AppString.contractParty
        ? isContractPartyLoading(true)
        : apiName == AppString.paybaseType
            ? ispaybaseLoading(true)
            : apiName == AppString.fromCityapp
                ? isFromCityLoading(true)
                : apiName == AppString.CarriarType
                    ? isCarriarTypeLoading(true)
                    : apiName == AppString.getMultiLocation
                        ? isMutilocationLoading(true)
                        : apiName == AppString.container
                            ? iscontainerLoading(true)
                            : apiName == AppString.prqEntry
                                ? isPRQLoading(true)
                                : apiName == AppString.TruckType
                                    ? istruckCapacityLoading(true)
                                    : apiName == AppString.toCityapp
                                        ? isCityLoading(true)
                                        : isLoading(true);

    try {
      result = await apiDataSource.makeRequest(remoteRequest, apiName!,
          isFormData: isFormData!);

      if (result.statusCode == 200) {
        if (apiName == AppString.contractParty) {
          billingPartyResponse(result: result);
        } else if (apiName == AppString.paybaseType) {
          paybaseTypeResp(result: result);
        } else if (apiName == AppString.fromCityapp) {
          fromCityFromOriginResponse(result: result);
        } else if (apiName == AppString.CarriarType) {
          carriarTypeResponse(result: result);
        } else if (apiName == AppString.getMultiLocation) {
          multiLocationResponse(result: result);
        } else if (apiName == AppString.container) {
          containerDetailsResponse(result: result);
        } else if (apiName == AppString.prqEntry) {
          prqEntryResponse(result: result);
        } else if (apiName == AppString.TruckType) {
          truckTypeResponse(result: result);
        } else if (apiName == AppString.toCityapp) {
          toCityResponse(result: result);
        }
      }
    } on SocketException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } catch (e) {
      print("Catce PRQ error $e");
    }

    apiName == AppString.contractParty
        ? isContractPartyLoading(false)
        : apiName == AppString.paybaseType
            ? ispaybaseLoading(false)
            : apiName == AppString.fromCity
                ? isFromCityLoading(false)
                : apiName == AppString.CarriarType
                    ? isCarriarTypeLoading(false)
                    : apiName == AppString.fromCityapp
                        ? isFromCityLoading(false)
                        : apiName == AppString.getMultiLocation
                            ? isMutilocationLoading(false)
                            : apiName == AppString.container
                                ? iscontainerLoading(false)
                                : apiName == AppString.prqEntry
                                    ? isPRQLoading(false)
                                    : apiName == AppString.TruckType
                                        ? istruckCapacityLoading(false)
                                        : apiName == AppString.toCityapp
                                            ? isCityLoading(false)
                                            : isLoading(false);
  }

  billingPartyResponse({required APIResult result}) {
    print("PRQ Data :${result.data}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        billingPartyList.add(
          BillingParty(
              customerName: e['customerName'],
              pinCode: e['PinCode'],
              city: e['city'],
              state: e['state'],
              country: e['Country'],
              customerCode: e['customerCode'],
              companyCode: e['companyCode']),
        );
      });
    }
  }

  paybaseTypeResp({required APIResult result}) async {
    print("paybaseType :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        paybaseList.add(
          PaybaseTypeData(
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
        print("paybaseType length :${paybaseList.length}");
      });
    }
/*
    String multiLocation = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.multiLocation) ??
        "";
    multiLocationList.addAll(multiLocation.split(', '));

    print("multiLocation lenght :${jsonEncode(multiLocationList)}");
    print("multiLocation lenght :${multiLocationList.length}");*/
  }

  /*fromCityFromOriginResponse({required APIResult result}) {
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
  }*/
  fromCityFromOriginResponse({required APIResult result}) {
    print("FromCity Code:${result.data["data"]}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        fromCityList.add(FromCityData.fromJson(e)); // ✅ USE fromJson()
        print("FromCity All:${fromCityList.length}");
      });
    }
  }

  carriarTypeResponse({required APIResult result}) async {
    print("carriarType_1 :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        carriarTypeList.add(
          CarriarTypeData(
              codeId: element['codeId'],
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
      });
    }
  }

  multiLocationResponse({required APIResult result}) async {
    print(
        "multiLocationResponse :${result.data["data"][0]["multiLocation"].length}");
    MultiLocationData mul = MultiLocationData();
    mul = MultiLocationData.fromJson(result.data["data"][0]);
    if (mul.multiLocation!.length != 0) {
      List<String> a = mul.multiLocation ?? [];
      for (String m in a) {
        MultiLocationStrModel mm = MultiLocationStrModel();
        mm.location = m;
        mList.add(mm);
      }
    }
  }

  truckTypeResponse({required APIResult result}) async {
    print("truckType_1 :${result.runtimeType}");
    print("truckType_1 :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        print("Code Id :${element['codeId']}");
        truckCapacityList.add(
          TruckTypeData(
              codeId: "${element['codeId']}",
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
      });
    }
  }

  containerDetailsResponse({required APIResult result}) async {
    print("ContainerData Response :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        print("Code Id :${element['codeId']}");
        containerList.add(
          ContainerData(
              companyCode: element['companyCode'],
              containerCode: element['containerCode'],
              containerName: element['containerName'],
              containerType: element['containerType'],
              loadCapacity: "${element['loadCapacity']}",
              activeFlag: element['activeFlag']),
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

  getToCityRequest({required String searchVal}) async {
    fromCityList.clear();
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("From city :${cCode}");
    Map<String, dynamic> requestBody = {
      "Action": "ToCity",
      "Data": {"companyCode": cCode, "locationcode": "${searchVal}"}
    };
    await quickBookingApisCall(
      FromCityRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.toCityapp,
    );
  }

  updatePRQ() async {
    final isValidate = prqformKey.value.currentState?.validate();
    if (isValidate != true) {
      return;
    }

    await quickBookingApisCall(
      PrqUpdateEntry(request: await getPRqRequest()),
      ApiDataSource(),
      false,
      AppString.prqEntry,
    );
  }

  Future<Map<String, dynamic>> getPRqRequest() async {
    RxInt size = 0.obs;
    if (containerTypeController.value.text == "Container") {
      size.value = int.parse(containorCapacityController.value.text.toString() ?? "0");
    } else {
      if(truckValue.value == ""){
        truckValue.value = "0";
      }
      size.value = int.parse(truckValue.value ?? "0");
    }
    print("ContainorCapacity :${containorCapacityController.value.text.toString() ?? "0"}");
    RxString capacityStr =
        "${containorCapacityController.value.text.toString()}".obs;
    if (containorCapacityController.value.text.toString() == "") {
      capacityStr.value = "0";
    }

    var req = {
      "companyCode": await PreferenceUtils()
              .getIntPreference(PreferenceConstant.companyCode) ??
          0,
      "collectionName": "prq_summary",
      "data": {
        "pRQNO": "",
        "bPARTY": billcode.toString() ?? "",
        "pICKDT": dateUtcConvert("${docketDateController.value.text.toString() ?? ""} ${docketTimeController.value.text.toString() ?? ""}"),
        "cARTYP": conCode.value,
        "cNTYP": containerTypeController.value.text.toString() ?? "",
        "cNTSIZE": int.parse(capacityStr.value),
        "vEHSIZENM": truckCapacityController.value.text.toString() ?? "",
        "vEHSIZE": int.parse(truckValue.value ?? "0"),
        "pHNO": contactNoController.value.text.toString() ?? "",
        "pADD": "A8888",
        "iSMOB":true,
        "mDNM":"MOBILE",
        "fCITY": fromCityController.value.text.toString() ?? "",
        "tCITY": toCityController.value.text.toString() ?? "",
        "bRCD": mutliLocationController.value.text.toString() ?? "",
        "pAYTYP": paybaseListController.value.text.toString() ?? "",
        "cONTRAMT": contractAmountController.value.text.toString() ?? "0",
        "oDRNO": orderNoController.value.text.toString() ?? "",
        "oDRDT": dateUtcConvert("${orderDateController.value.text.toString() ?? ""} ${docketTimeController.value.text.toString() ?? ""}"),
        "oDRBY": orderByController.value.text.toString() ?? "",
        "rMKS": remarksController.value.text.toString() ?? "",
        "sIZE": size.value,
        "cID": await PreferenceUtils()
                .getIntPreference(PreferenceConstant.companyCode) ??
            0,
        "bPARTYNM": billingPartyController.value.text.toString() ?? "",
        "pADDNM": pickAddressController.value.text.toString() ?? "",
        "cARTYPNM": carrierTypeController.value.text.toString() ?? "",
        "vEHSIZENM": truckCapacityController.value.text.toString() ?? "",
        "pAYTYPNM": paybaseListController.value.text.toString() ?? "",
        "cNTYPNM": containerTypeController.value.text.toString() ?? "",
        "sTS": 0,
        "sTSNM": "Awaiting Confirmation",
        "docNo": "",
        "eNTDT": dateUtcConvert("${docketDateController.value.text.toString() ?? ""} ${docketTimeController.value.text.toString() ?? ""}"),
        "eNTLOC": await PreferenceUtils()
                .getStringPreference(PreferenceConstant.branchCode) ??
            "",
        "eNTBY": await PreferenceUtils()
                .getStringPreference(PreferenceConstant.userId) ??
            ""
      },
      "docType": "PRQ",
      "branch": await PreferenceUtils()
              .getStringPreference(PreferenceConstant.branchCode) ??
          "",
      "party": billingPartyController.value.text.toString() ?? "",
      "finYear": "2425"
    };
    return req;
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

  isFieldInUse(bool bool) {
    isCarrierSelect.value = bool;
    print("update flage :${isCarrierSelect.value}");
  }

  prqEntryResponse({required APIResult result}) {
    print("PRQ Data prqEntryResponse");
    Data data = Data.fromJson(result.data["data"]);
    print("PRQ Data :${result.data}");
    RxList<Ops> p = data.ops.obs;
    for(Ops val in p){
      print("PRQ No :${val.pRQNO}");

      BuildContext? getXContext = Get.context;
      showDialog(
          context: getXContext!,
          builder: (_) => CustomEventDialog(val.pRQNO ?? ""));
    }
  }

  setLoadCapacity(String loadCapacity) {
    containorCapacityController.value.text = loadCapacity;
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
                    Text("PRQ generated successfully..",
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
