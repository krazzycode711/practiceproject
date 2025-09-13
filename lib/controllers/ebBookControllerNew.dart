import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../common_widget/custom_calender_text_field.dart';
import '../common_widget/custom_calender_text_new_field.dart';
import '../common_widget/custom_dropdown.dart';
import '../common_widget/custom_searchable_dropdown.dart';
import '../common_widget/custom_text_field.dart';
import '../model/BillingPartyModel.dart';
import '../model/CarriarTypeResponseModel.dart';
import '../model/DestinationResponseModel.dart';
import '../model/GstDetailModel.dart';
import '../model/MaterialTypeModel.dart';
import '../model/PaybaseTypeListModel.dart';
import '../model/cityResModel.dart';
import '../model/sacModel.dart';
import '../model/toCityResModel.dart';
import '../requestModel/customer_name_request.dart';
import '../utils/app_string.dart';
import '../utils/common_methods.dart';
import '../utils/my_colors.dart';
import '../utils/my_text.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';
import '../utils/progress_button.dart';
import '../utils/webxAppRouts.dart';
import '../views/ewayBillDetails/EwayBillDetailScreen.dart';

class EbBookControllerNew extends GetxController {
  final ewayBillNoController = TextEditingController();
  final docketNumberController = TextEditingController();
  final invoiceNoController = TextEditingController();
  final freightRateController = TextEditingController();
  final consinorGstFocusNode = FocusNode();
  final consineeGstFocusNode = FocusNode();

  Rx<TextEditingController> docketDateController = TextEditingController().obs;
  Rx<TextEditingController> eddDateController = TextEditingController().obs;
  Rx<TextEditingController> ebDateController = TextEditingController().obs;
  Rx<TextEditingController> ebExpDateController = TextEditingController().obs;
  Rx<TextEditingController> originNoController = TextEditingController().obs;
  Rx<TextEditingController> invoicedateController = TextEditingController().obs;
  Rx<TextEditingController> consinorNameController =
      TextEditingController().obs;
  Rx<TextEditingController> contactController = TextEditingController().obs;
  Rx<TextEditingController> invoiceController = TextEditingController().obs;
  Rx<TextEditingController> freigthRateController = TextEditingController().obs;
  Rx<TextEditingController> invoiceAmtController = TextEditingController().obs;
  Rx<TextEditingController> ebController = TextEditingController().obs;
  Rx<TextEditingController> atlerContactController =
      TextEditingController().obs;
  Rx<TextEditingController> consinorAddController = TextEditingController().obs;
  Rx<TextEditingController> consinorGstController = TextEditingController().obs;
  Rx<TextEditingController> heightController = TextEditingController().obs;
  Rx<TextEditingController> breadthController = TextEditingController().obs;
  Rx<TextEditingController> lenghtController = TextEditingController().obs;
  Rx<TextEditingController> noPkgController = TextEditingController().obs;
  Rx<TextEditingController> cftRatioController = TextEditingController().obs;
  Rx<TextEditingController> cfttotalController = TextEditingController().obs;
  Rx<TextEditingController> actualWeightController =
      TextEditingController().obs;
  Rx<TextEditingController> chargeWeightController =
      TextEditingController().obs;
  Rx<TextEditingController> codController = TextEditingController().obs;
  Rx<TextEditingController> sChargeController = TextEditingController().obs;
  Rx<TextEditingController> surChargeController = TextEditingController().obs;
  Rx<TextEditingController> fovController = TextEditingController().obs;
  Rx<TextEditingController> pfController = TextEditingController().obs;
  Rx<TextEditingController> dChargeController = TextEditingController().obs;
  Rx<TextEditingController> hChargeController = TextEditingController().obs;
  Rx<TextEditingController> dkController = TextEditingController().obs;
  Rx<TextEditingController> cartageController = TextEditingController().obs;

  var currentIndex = 0.obs;
  final totalSteps = 5;

  RxBool isWalkIn = true.obs;
  RxBool isGstExempt = false.obs;
  RxBool isconsigneeWalkIn = true.obs;
  RxBool isVolumetric = false.obs;
  RxBool isLoading = false.obs;
  RxBool isContractPartyLoading = false.obs;
  RxBool isCityLoading = false.obs;
  RxBool isFromCityLoading = false.obs;
  RxBool ispaybaseLoading = false.obs;
  RxBool isFriegthLoading = false.obs;
  RxBool isDestinationLoading = false.obs;
  RxBool ispkgLoading = false.obs;
  RxBool isdelLoading = false.obs;
  RxBool isconsinorLoading = false.obs;
  RxBool ismTypeLoading = false.obs;
  RxBool isPkgTypeLoading = false.obs;
  RxBool isSacLoading = false.obs;
  RxBool IsGSTLoading = false.obs;
  RxBool isDktLoading = false.obs;
  RxBool isDktBookLoading = false.obs;
  RxBool isCarriarTypeLoading = false.obs;
  RxBool istruckCapacityLoading = false.obs;
  RxBool isMutilocationLoading = false.obs;
  RxBool iscontainerLoading = false.obs;
  var paybaseType = "".obs;
  var paybaseCode = "".obs;
  var bPartyName = "".obs;
  var totalCharges = 0.0.obs;
  var fCityPin = "0".obs;
  var tCityPin = "0".obs;
  var dCode = "0".obs;
  var fTypeID = "0".obs;
  var rcmValue = "".obs;
  var pkgCode = "".obs;
  var delTypeCode = "".obs;

  Rx<TextEditingController> paybaseListController = TextEditingController().obs;
  RxList<PaybaseTypeData> paybaseList = <PaybaseTypeData>[].obs;
  RxList<PaybaseTypeData> paybaseListOrg = <PaybaseTypeData>[].obs;
  Rx<PaybaseTypeData> selectedPaybaseType = PaybaseTypeData().obs;

  Rx<TextEditingController> billingPartyController =
      TextEditingController().obs;
  RxList<BillingParty> billingPartyList = <BillingParty>[].obs;
  RxList<BillingParty> billingPartyListOrg = <BillingParty>[].obs;
  Rx<BillingParty> selectedBillingParty = BillingParty().obs;

  Rx<TextEditingController> consinorController = TextEditingController().obs;
  RxList<BillingParty> consinorList = <BillingParty>[].obs;
  RxList<BillingParty> consinorListOrg = <BillingParty>[].obs;

  Rx<TextEditingController> frieghtTypeController = TextEditingController().obs;
  RxList<PaybaseTypeData> frieghtList = <PaybaseTypeData>[].obs;
  RxList<PaybaseTypeData> frieghtOrg = <PaybaseTypeData>[].obs;
  Rx<PaybaseTypeData> frieghtTypeData = PaybaseTypeData().obs;

  Rx<TextEditingController> mDensityController = TextEditingController().obs;
  Rx<TextEditingController> pkgInvController = TextEditingController().obs;
  Rx<TextEditingController> freightAmtController = TextEditingController().obs;
  Rx<TextEditingController> otherAmtController = TextEditingController().obs;
  Rx<TextEditingController> rcmController =
      TextEditingController(text: "YES").obs;
  Rx<TextEditingController> gstChargeController = TextEditingController().obs;
  Rx<TextEditingController> gstRatController = TextEditingController().obs;
  Rx<TextEditingController> totalController = TextEditingController().obs;
  Rx<TextEditingController> gstAmtController = TextEditingController().obs;
  Rx<TextEditingController> grossController = TextEditingController().obs;

  Rx<TextEditingController> consigneeatlerContactController =
      TextEditingController().obs;
  Rx<TextEditingController> consigneeGstController =
      TextEditingController().obs;
  Rx<TextEditingController> consigneeAddController =
      TextEditingController().obs;
  Rx<TextEditingController> consigneecontactController =
      TextEditingController().obs;

  Rx<TextEditingController> consigneeController = TextEditingController().obs;
  RxList<BillingParty> consigneeList = <BillingParty>[].obs;
  RxList<BillingParty> consigneeListOrg = <BillingParty>[].obs;
  Rx<BillingParty> selectedconsignee = BillingParty().obs;

  Rx<TextEditingController> materialController = TextEditingController().obs;
  RxList<MaterialTypeData> mTypeList = <MaterialTypeData>[].obs;
  RxList<MaterialTypeData> mTypeListOrg = <MaterialTypeData>[].obs;
  Rx<MaterialTypeData> selectedmType = MaterialTypeData().obs;

  Rx<TextEditingController> sacController = TextEditingController().obs;
  RxList<SacData> sacList = <SacData>[].obs;
  RxList<SacData> sacListOrg = <SacData>[].obs;
  Rx<SacData> selectedSac = SacData().obs;

  Rx<TextEditingController> fromCityController = TextEditingController().obs;
  RxList<CityData> fromCityList = <CityData>[].obs;
  RxList<CityData> fromCityListOrg = <CityData>[].obs;
  // Rx<CityData> selectedfromCity = CityData().obs;

  Rx<TextEditingController> toCityController = TextEditingController().obs;
  RxList<CityToData> toCityList = <CityToData>[].obs;
  RxList<CityToData> toCityListOrg = <CityToData>[].obs;
  // Rx<CityToData> selectedToCity = CityToData().obs;

  Rx<TextEditingController> destinationController = TextEditingController().obs;
  RxList<DestinationResponseModel> destinationList =
      <DestinationResponseModel>[].obs;
  RxList<DestinationResponseModel> destinationListOrg =
      <DestinationResponseModel>[].obs;
  Rx<DestinationResponseModel> selectedDestination =
      DestinationResponseModel().obs;

  Rx<TextEditingController> pkgTypeController = TextEditingController().obs;
  RxList<MaterialTypeData> pkgTypeList = <MaterialTypeData>[].obs;
  Rx<MaterialTypeData> selectedPkgType = MaterialTypeData().obs;

  Rx<TextEditingController> delTypeController = TextEditingController().obs;
  RxList<CarriarTypeData> delTypeList = <CarriarTypeData>[].obs;
  Rx<CarriarTypeData> selectedDelType = CarriarTypeData().obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    prqMutipleApiCall();
  }

  void nextStep() {
    print("EB number :${ewayBillNoController.value.text}");
    bindEwayBillDetails(ewayBillNoController.value.text);
  }

  Widget getNextScreen() {
    switch (currentIndex.value) {
      case 1:
        return DocketFieldsScreen();
      case 2:
        return InvoiceDetailScreen();
      case 3:
        return OtherDetails();
      case 4:
        return FreightDetailsScreen();
      default:
        return EwayBillDetailScreen();
    }
  }

  void previousStep() {
    if (currentIndex.value > 0) {
      currentIndex--;
      Get.back();
    }
  }

  @override
  void onClose() {
    ewayBillNoController.dispose();
    docketNumberController.dispose();
    invoiceNoController.dispose();
    freightRateController.dispose();
    super.onClose();
  }

  prqMutipleApiCall() async {
    originNoController.value.text = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";

    await getPaybaseTypeRequest(searchVal: "");
    await getCarriarPKGSTypeRequest(searchVal: "");
    await getCarriarPKPDLTypeRequest(searchVal: "");
    await getSacRequest(searchVal: "");
    await getMatirealTypeRequest(searchVal: "");
    await getPkgTypeRequest(searchVal: "");
    await freightTypeRequest(searchVal: "");
  }

  getBillingPartyTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad eway :${cCode}");
    // Map<String, dynamic> requestBody = {"TenantId": a};
    Map<String, dynamic> requestBody = {
      "Action": "BillingParty",
      "Data": {"companyCode": cCode, "partyCode": "${searchVal}"}
    };
    billingPartyList.clear();
    // picodeListOrg.clear();
    await quickBookingApisCall(BillingPartyRequest(request: requestBody),
        ApiDataSource(), false, AppString.contractParty, "");
  }

  getconsinorRequest({required String searchVal, String? type}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad eway :${cCode}");
    Map<String, dynamic> requestBody = {
      "Action": "BillingParty",
      "Data": {"companyCode": cCode, "partyCode": "${searchVal}"}
    };
    if (type == "c") {
      consinorList.clear();
    } else {
      consigneeList.clear();
    }
    await quickBookingApisCall(BillingPartyRequest(request: requestBody),
        ApiDataSource(), false, AppString.consinorDetails, type);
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
    await quickBookingApisCall(CustomerNameRequest(request: requestBody),
        ApiDataSource(), false, AppString.paybaseType, "");
  }

  freightTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("PRQ Paybase");
    Map<String, dynamic> requestBody = {
      "Action": "PaymentType",
      "Data": {"companyCode": cCode, "codeType": "RTTYP"}
    };
    await quickBookingApisCall(CustomerNameRequest(request: requestBody),
        ApiDataSource(), false, AppString.getfreightType, "");
  }

  getFromCityApiRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;

    String locationCode = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";

    Map<String, dynamic> requestBody = {
      "Action": "ToCity",
      "Data": {"companyCode": cCode, "locationcode": "${searchVal}"}
    };

    print("check FromCity :${requestBody.toString()}");
    fromCityList.clear();
    await quickBookingApisCall(FromCityOriginRequest(request: requestBody),
        ApiDataSource(), false, AppString.fromCityapp, "");
  }

  Future<void> quickBookingApisCall(
      RemoteRequest remoteRequest,
      ApiDataSource apiDataSource,
      bool? isFormData,
      String? apiName,
      String? tp) async {
    print("PRQ API Name :${apiName}");

    apiName == AppString.contractParty
        ? isContractPartyLoading(true)
        : apiName == AppString.paybaseType
            ? ispaybaseLoading(true)
            : apiName == AppString.getfreightType
                ? isFriegthLoading(true)
                : apiName == AppString.fromCityapp
                    ? isFromCityLoading(true)
                    : apiName == AppString.toCityapp
                        ? isCityLoading(true)
                        : apiName == AppString.destinationfromapi
                            ? isDestinationLoading(true)
                            : apiName == AppString.pkgStrType
                                ? ispkgLoading(true)
                                : apiName == AppString.delStrType
                                    ? isdelLoading(true)
                                    : apiName == AppString.sacType
                                        ? isSacLoading(true)
                                        : apiName == AppString.consinorDetails
                                            ? isconsinorLoading(true)
                                            : apiName ==
                                                    AppString.getMaterialType
                                                ? ismTypeLoading(true)
                                                : apiName ==
                                                        AppString.getPkgType
                                                    ? isPkgTypeLoading(true)
                                                    : apiName ==
                                                            AppString.gstDetails
                                                        ? IsGSTLoading(true)
                                                        : apiName ==
                                                                AppString
                                                                    .getEbDocket
                                                            ? isDktLoading(true)
                                                            : apiName == AppString.getEbBookDocket
                                                                ? isDktBookLoading(true)
                                                                : isLoading(
                                                                    true);
    try {
      result = await apiDataSource.makeRequest(remoteRequest, apiName!,
          isFormData: isFormData!);
      if (result.statusCode == 200) {
        if (apiName == AppString.contractParty) {
          billingPartyResponse(result: result);
        } else if (apiName == AppString.consinorDetails) {
          consinorResponse(result: result, cType: tp);
        } else if (apiName == AppString.paybaseType) {
          paybaseTypeResp(result: result);
        } else if (apiName == AppString.getfreightType) {
          freightTypeResp(result: result);
        } else if (apiName == AppString.fromCityapp) {
          fromCityFromOriginResponse(result: result);
        } else if (apiName == AppString.toCityapp) {
          toCityResponse(result: result);
        } else if (apiName == AppString.destinationfromapi) {
          destinationResponse(result: result);
        } else if (apiName == AppString.pkgStrType) {
          pkgResponse(result: result);
        } else if (apiName == AppString.sacType) {
          sacTypeResp(result: result);
        } else if (apiName == AppString.getMaterialType) {
          mTypeResp(result: result);
        } else if (apiName == AppString.getPkgType) {
          pkgTypeResp(result: result);
        } else if (apiName == AppString.delStrType) {
          delResponse(result: result);
        } else if (apiName == AppString.getEbDocket) {
          ewayBillDetailsRes(result: result);
        }else if (apiName == AppString.getEbBookDocket) {
          ewayBillBookDetailsRes(result: result);
        } else if (apiName == AppString.gstDetails) {
          gstDetailsRes(result: result, cType: tp);
        }
      }
    } on SocketException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } catch (e) {
      print("Catce error $e");
    }

    apiName == AppString.contractParty
        ? isContractPartyLoading(false)
        : apiName == AppString.paybaseType
            ? ispaybaseLoading(false)
            : apiName == AppString.getfreightType
                ? isFriegthLoading(false)
                : apiName == AppString.fromCityapp
                    ? isFromCityLoading(false)
                    : apiName == AppString.toCityapp
                        ? isCityLoading(false)
                        : apiName == AppString.destinationfromapi
                            ? isDestinationLoading(false)
                            : apiName == AppString.pkgStrType
                                ? ispkgLoading(false)
                                : apiName == AppString.delStrType
                                    ? isdelLoading(false)
                                    : apiName == AppString.sacType
                                        ? isSacLoading(false)
                                        : apiName == AppString.consinorDetails
                                            ? isconsinorLoading(false)
                                            : apiName ==
                                                    AppString.getMaterialType
                                                ? ismTypeLoading(false)
                                                : apiName ==
                                                        AppString.getPkgType
                                                    ? isPkgTypeLoading(false)
                                                    : apiName ==
                                                            AppString.gstDetails
                                                        ? IsGSTLoading(false)
                                                        : apiName == AppString.getEbDocket
                                                            ? isDktLoading(false)
        : apiName == AppString.getEbBookDocket
        ? isDktBookLoading(false)
                                                            : isLoading(false);
  }

  billingPartyResponse({required APIResult result}) {
    print("Billing Party Data :${result.data}");
    billingPartyList.clear();
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        log("customerName check :${e['customerName']}");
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
    } else {
      billingPartyController.value.text = "C8888";
    }
  }

  consinorResponse({required APIResult result, String? cType}) {
    print("consinor Data :${result.data}");
    if (cType == "c") {
      consinorList.clear();
      if (result.data["data"].length != 0) {
        result.data["data"].forEach((e) {
          consinorList.add(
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
    } else {
      consigneeList.clear();
      if (result.data["data"].length != 0) {
        result.data["data"].forEach((e) {
          consigneeList.add(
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
  }

  sacTypeResp({required APIResult result}) async {
    print("SacType :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        sacList.add(SacData(
          sId: element['_id']?.toString(),
          tYP: element['TYP']?.toString(),
          sHCD: element['SHCD']?.toString(),
          sID: element['SID']?.toString(),
          sNM: element['SNM']?.toString(),
          gSTRT: element['GSTRT']?.toString(),
        ));
      });
    }
  }

  mTypeResp({required APIResult result}) async {
    print("Material Type Data :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        mTypeList.add(MaterialTypeData(
          codeId: element['codeId'],
          codeDesc: element['codeDesc'],
          activeFlag: element['activeFlag'],
          codeType: element['codeType'],
          entryBy: element['entryBy'],
          entryDate: element['entryDate'],
          cID: element['cID'],
          companyCode: element['companyCode'],
        ));
      });
    }
  }

  pkgTypeResp({required APIResult result}) async {
    print("Material Type Data :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        pkgTypeList.add(MaterialTypeData(
          codeId: element['codeId'],
          codeDesc: element['codeDesc'],
          activeFlag: element['activeFlag'],
          codeType: element['codeType'],
          entryBy: element['entryBy'],
          entryDate: element['entryDate'],
          cID: element['cID'],
          companyCode: element['companyCode'],
        ));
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
  }

  freightTypeResp({required APIResult result}) async {
    print("paybaseType :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        frieghtList.add(
          PaybaseTypeData(
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
        print("frieghtList length :${frieghtList.length}");
      });
    }
  }

  fromCityFromOriginResponse({required APIResult result}) {
    print("FromCity Code:${result.data["data"]}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        fromCityList.add(
          CityData(
            pIN: e['PIN'],
            sT: e['ST'],
            cT: e['CT'],
          ),
        );
        print("FromCity All:${fromCityList.length}");
      });
    }
  }

  toCityResponse({required APIResult result}) {
    print("ToCity Code:${result.data["data"]}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((e) {
        // toCityList.add(CityToData(cT: e['CT']));
        toCityList.add(
          CityToData(
            pIN: e['PIN'],
            sT: e['ST'],
            cT: e['CT'],
          ),
        );
        print("ToCity All:${toCityList.length}");
      });
    }
  }

  bindToCityData({required String searchVal}) async {
    toCityList.clear();
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("BindCity code :${cCode}");
    Map<String, dynamic> requestBody = {
      "Action": "ToCity",
      "Data": {"companyCode": cCode, "locationcode": "${searchVal}"}
    };
    await quickBookingApisCall(FromCityRequest(request: requestBody),
        ApiDataSource(), false, AppString.toCityapp, "");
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
    await quickBookingApisCall(FromCityRequest(request: requestBody),
        ApiDataSource(), false, AppString.destinationfromapi, "");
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

  getCarriarPKGSTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    Map<String, dynamic> requestBody = {
      "Action": "CarriarType",
      "Data": {"companyCode": cCode, "codeType": "PKGS"}
    };
    print("PRQ CarriarType :${requestBody}");
    await quickBookingApisCall(CarriarTypeRequest(request: requestBody),
        ApiDataSource(), false, AppString.pkgStrType, "");
  }

  getCarriarPKPDLTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    Map<String, dynamic> requestBody = {
      "Action": "CarriarType",
      "Data": {"companyCode": cCode, "codeType": "PKPDL"}
    };
    print("PRQ CarriarType :${requestBody}");
    await quickBookingApisCall(CarriarTypeRequest(request: requestBody),
        ApiDataSource(), false, AppString.delStrType, "");
  }

  getSacRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("Sac Type");
    Map<String, dynamic> requestBody = {
      "companyCode": cCode,
      "collectionName": "sachsn_master",
      "filter": {
        "TYP": "SAC",
      },
    };
    await quickBookingApisCall(CustomerGetPayTypeRequest(request: requestBody),
        ApiDataSource(), false, AppString.sacType, "");
  }

  getMatirealTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;

    Map<String, dynamic> requestBody = {
      "companyCode": cCode,
      "collectionName": "General_master",
      "filter": {
        "companyCode": cCode,
        "codeType": "PROD",
        "activeFlag": true,
      },
    };
    print("Matireal Type Req :${requestBody.toString()}");
    await quickBookingApisCall(CustomerGetPayTypeRequest(request: requestBody),
        ApiDataSource(), false, AppString.getMaterialType, "");
  }

  getPkgTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;

    Map<String, dynamic> requestBody = {
      "companyCode": cCode,
      "collectionName": "General_master",
      "filter": {
        "companyCode": cCode,
        "codeType": "PKGS",
        "activeFlag": true,
      },
    };
    print("Packaging Type Req :${requestBody.toString()}");
    await quickBookingApisCall(CustomerGetPayTypeRequest(request: requestBody),
        ApiDataSource(), false, AppString.getPkgType, "");
  }

  pkgResponse({required APIResult result}) async {
    print("carriarType_1 :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        pkgTypeList.add(
          MaterialTypeData(
              codeId: element['codeId'],
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
      });
    }
  }

  delResponse({required APIResult result}) async {
    print("carriarType_1 :${result.data["data"].length}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        delTypeList.add(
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

  bindEwayBillDetails(String ewayBillNo) async {
    print("Binding details for EwayBill: $ewayBillNo");

    Map<String, dynamic> req = {
      "companyCode":
          "${await PreferenceUtils().getIntPreference(PreferenceConstant.companyCode) ?? 0}",
      "EWBNo": "$ewayBillNo",
      "locCode":
          "${await PreferenceUtils().getStringPreference(PreferenceConstant.branchCode) ?? ""}",
      "userName":
          "${await PreferenceUtils().getStringPreference(PreferenceConstant.userCode) ?? ""}"
    };

    print("Request: $req");

    await quickBookingApisCall(EwayBillRequest(request: req), ApiDataSource(),
        false, AppString.getEbDocket, "");
  }

  Future<void> ewayBillDetailsRes({required APIResult result}) async {
    final response = result.data;

    print("API Response: ${result.data}");

    if (response is List && response.isEmpty) {
      CommonMethods.errorSnackBar("EwayBill not found.");
      return;
    }

    final data = response is List ? response.first : response;

    print("API validUpto: ${data['validUpto']}");
    print("API ewayBillDate: ${data['ewayBillDate']}");

    if (data != 0) {
      if (currentIndex.value < totalSteps - 1) {
        currentIndex++;
        Get.to(getNextScreen());
      } else {
        Get.snackbar('Success', 'Form submitted successfully!');
      }

      docketNumberController.text = data['docNo'] ?? '';
      billingPartyController.value.text = data['fromTrdName'] ?? '';
      bPartyName.value = billingPartyController.value.text;
      consinorController.value.text = data['fromTrdName'] ?? '';
      consigneeController.value.text = data['toTrdName'] ?? '';
      ebController.value.text = data['ewbNo'] ?? '';
      consinorGstController.value.text = data['fromGstin'] ?? '';
      consigneeGstController.value.text = data['toGstin'] ?? '';
      consigneeAddController.value.text =
          "${data['toAddr1'] ?? ''}${data['toAddr2'] ?? ''}";
      consinorAddController.value.text =
          "${data['fromAddr1'] ?? ''}${data['fromAddr2'] ?? ''}";
      ebExpDateController.value.text = data['validUpto'] ?? '';
      ebDateController.value.text = data['ewayBillDate'] ?? '';
      // invoiceAmtController.value.text = data['totInvValue'] ?? '';
      invoiceAmtController.value.text = data['totInvValue']?.toString() ?? '';

      await checkCustomerMaster(data['fromTrdName']);
    } else {
      print("No Data from ewayBillDate");
    }
  }

  Future<void> gstDetailsRes({required APIResult result, String? cType}) async {
    if (result.data != null) {
      final List<dynamic> dataList = result.data['data'];

      if (dataList.isNotEmpty) {
        final gstDetail = GstDetailModel.fromJson(dataList.first);
        if (cType == "0") {
          consigneeController.value.text =
              "${gstDetail.custCode}:${gstDetail.custName}";
          consigneecontactController.value.text = "${gstDetail.custPhone}";
          consigneeAddController.value.text = "${gstDetail.address}";
          consigneeatlerContactController.value.text = "${gstDetail.altPhone}";
        } else {
          consinorController.value.text =
              "${gstDetail.custCode}:${gstDetail.custName}";
          contactController.value.text = "${gstDetail.custPhone}";
          consinorAddController.value.text = "${gstDetail.address}";
          atlerContactController.value.text = "${gstDetail.altPhone}";

          print('Customer custPhone: ${gstDetail.custPhone}');
          print('Customer Name: ${gstDetail.custName}');
          print('GST No: ${gstDetail.gstNo}');
        }
      } else {
        print('No GST data found.');
        CommonMethods.errorSnackBar("No GST data found.");
      }
    } else {
      CommonMethods.errorSnackBar("Failed to retrieve GST details");
    }
  }

  bool IsCheckPaybase() {
    log("Check PayBase :${paybaseType.value}");
    if (paybaseType.value == "TBB" ||
        paybaseType.value == "TO PAY" ||
        paybaseType.value == "FOC") {
      return true;
    } else {
      return false;
    }
  }

  checkCustomerMaster(String partyName) {
    log("Party Name :$partyName");

    getBillingPartyTypeRequest(searchVal: "${partyName}");
  }

  getGSTdetails(var value, var type) async {
    print("Consinor GST No :${value}");

    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad eway :${cCode}");

    Map<String, dynamic> requestBody = {
      "Action": "gstDetails",
      "Data": {"companyCode": cCode, "gstNumber": "${value}"}
    };

    // picodeListOrg.clear();
    await quickBookingApisCall(GSTDetailsRequest(request: requestBody),
        ApiDataSource(), false, AppString.gstDetails, type);
  }

  void calculateTotalCharges() {
    double parseValue(TextEditingController controller) {
      return double.tryParse(controller.text.trim()) ?? 0.0;
    }

    totalCharges.value = parseValue(sChargeController.value) +
        parseValue(codController.value) +
        parseValue(surChargeController.value) +
        parseValue(fovController.value) +
        parseValue(dChargeController.value) +
        parseValue(pfController.value) +
        parseValue(hChargeController.value) +
        parseValue(dkController.value) +
        parseValue(cartageController.value);

    print("Total Charges :${totalCharges.value}");
    otherAmtController.value.text = "${totalCharges.value}";
  }

  ewayBillBookDetailsRes({required APIResult result}) {
    log("Booking Response :${result.toString()}");
    BuildContext? getXContext = Get.context;
    showDialog(
        context: getXContext!,
        builder: (_) => CustomEventDialog(""));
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

class DocketFieldsScreen extends GetView<EbBookControllerNew> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Docket Fields'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: controller.previousStep,
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(8),
                children: [
                  CommonMethods.formHeadingWidget(
                      headingTitle: AppString.BasicDetail),
                  CustomTextField(
                    headingTitle: 'Docket Number',
                    hintText: 'Enter Docket No',
                    controller: controller.docketNumberController,
                    /*validator: (value) => value == null || value.isEmpty
                        ? 'Docket Number is required'
                        : null,*/
                  ),
                  CustomCalendarTextField(
                    headingText: AppString.docketDate,
                    controller: controller.docketDateController.value,
                    initialDate:
                        DateTime.now().subtract(const Duration(days: 36500)),
                    lastDate: DateTime.now(),
                    activeDate: DateTime.now(),
                    onChange: (String item) {},
                    validation: (value) {
                      return Validators.validateFields(
                          value, AppString.pleaseSelectprqDate);
                    },
                    suffixIcon: Icons.calendar_today_outlined,
                    autoValidate: AutovalidateMode.onUserInteraction,
                    isEnabled: true,
                  ),
                  const SizedBox(height: 10.0),
                  Obx(
                    () => CustomDropDown(
                      headingTitle: AppString.paymentmode,
                      /*validator: (value) {
                              return Validators.validateFields(value,
                                  "${AppString.please} ${AppString.selectPaymentmode}");
                            },*/
                      arrayList: controller.paybaseList.isNotEmpty
                          ? paybaseTypeDataModelToJson(controller.paybaseList)
                          : [],
                      originalArrayList: controller.paybaseList.isNotEmpty
                          ? paybaseTypeDataModelToJson(controller.paybaseList)
                          : [],
                      isLoading: controller.ispaybaseLoading.value,
                      textController: controller.paybaseListController.value,
                      valueKey: 'codeDesc',
                      hint: AppString.selectPaymentmode,
                      onChanged: (item) async {
                        final value = PaybaseTypeData.fromJson(item);
                        controller.selectedPaybaseType.value = value;
                        controller.paybaseType.value = value.codeDesc ?? "";
                        controller.paybaseCode.value = value.codeId ?? "";
                        print("PRQ Item is ${value.codeDesc}");
                        print("PRQ Item is ${value.codeType}");
                        print("PRQ Item is ${value.codeId}");
                      },
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Obx(
                    () => CustomSearchableDropDown(
                      headingTitle: AppString.billingParty,
                      callApi: (searchText) {
                        controller.getBillingPartyTypeRequest(
                            searchVal: searchText.toString());
                      },
                      /*validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.pleaseSelectBillingParty}");
                      },*/
                      arrayList:
                          billingPartyModelToJson(controller.billingPartyList),
                      originalArrayList:
                          billingPartyModelToJson(controller.billingPartyList),
                      isLoading: controller.isContractPartyLoading.value,
                      textController: controller.billingPartyController.value,
                      valueKey: 'customerName',
                      isEditable: controller.IsCheckPaybase(),
                      hint: AppString.selectbillingParty,
                      onChanged: (item) {
                        final value = BillingParty.fromJson(item);
                        controller.selectedBillingParty.value = value;
                        controller.bPartyName.value = value.customerName ?? "";
                        print(
                            "Selected Billing party code: ${value.customerCode}");
                        print(
                            "Selected Billing party code: ${value.customerName}");
                        // controller.billcode.value = value.customerCode!;
                      },
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          hintText: AppString.origin,
                          controller: controller.originNoController.value,
                          headingTitle: AppString.origin,
                          enabled: false,
                          /*validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.enterOriginNo}!!");
                      },*/
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: Obx(
                          () => CustomSearchableDropDown(
                            headingTitle: AppString.destination,
                            callApi: (searchText) {
                              log("Api Call destination");
                              controller.getDestinationRequest(
                                  searchVal: searchText.toString());
                            },
                            /*validator: (value) {
                              return Validators.validateFields(value,
                                  "${AppString.please} ${AppString.pleaseSelectDestination}");
                            },*/
                            arrayList: destinationModelToJson(
                                controller.destinationList),
                            originalArrayList: destinationModelToJson(
                                controller.destinationList),
                            isLoading: controller.isDestinationLoading.value,
                            textController:
                                controller.destinationController.value,
                            valueKey: 'locName',
                            hint: AppString.selectDestination,
                            onChanged: (item) {
                              final value =
                                  DestinationResponseModel.fromJson(item);
                              controller.selectedDestination.value = value;
                              // controller.destinationName.value = value.locName ?? "";
                              controller.dCode.value = value.locCode ?? "";

                              log("destination CompanyName: ${controller.selectedDestination.value.locName}");
                              log("destination CompanyCode: ${controller.selectedDestination.value.locCode}");
                              // controller.destinationCode.value = value.locCode!;
                              // controller.bindToCityData(controller.selectedDestination.value.locName);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Row(
                    children: [
                      Expanded(
                        child: Obx(
                          () => CustomSearchableDropDown(
                            headingTitle: AppString.fromCity,
                            /*validator: (value) {
                              return Validators.validateFields(value,
                                  "${AppString.please} ${AppString.pleaseSelectfromCity}");
                            },*/
                            callApi: (searchText) {
                              log("Api Call When use add text :${controller.fromCityList.length}");
                              controller.getFromCityApiRequest(
                                  searchVal: searchText.toString());
                            },
                            arrayList: controller.fromCityList.isNotEmpty
                                ? cityDataToJson(controller.fromCityList)
                                : [],
                            originalArrayList:
                                controller.fromCityList.isNotEmpty
                                    ? cityDataToJson(controller.fromCityList)
                                    : [],
                            isLoading: controller.isFromCityLoading.value,
                            textController: controller.fromCityController.value,
                            valueKey: 'CT',
                            hint: AppString.selectFromCity,
                            onChanged: (item) async {
                              final value = CityData.fromJson(item);
                              // controller.selectedfromCity.value = value;
                              controller.fromCityController.value.text = value.cT ?? "";
                              controller.fCityPin.value = "${value.pIN ?? "0"}";
                              print("Selected FromCity: ${value.cT}");
                              print("Selected FromCity pin: ${value.pIN}");
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: Obx(
                          () => CustomSearchableDropDown(
                            headingTitle: AppString.toCity,
                            /*validator: (value) {
                              return Validators.validateFields(value,
                                  "${AppString.please} ${AppString.pleaseSelectToCity}");
                            },*/
                            callApi: (searchText) {
                              log("Api Call When use add text");
                              controller.bindToCityData(
                                  searchVal: searchText.toString());
                            },
                            arrayList: controller.toCityList.isNotEmpty
                                ? toCityDataToJson(controller.toCityList)
                                : [],
                            originalArrayList: controller.toCityList.isNotEmpty
                                ? toCityDataToJson(controller.toCityList)
                                : [],
                            isLoading: controller.isCityLoading.value,
                            textController: controller.toCityController.value,
                            valueKey: 'CT',
                            hint: AppString.selectToCity,
                            onChanged: (item) async {
                              final value = CityToData.fromJson(item);
                              // controller.selectedToCity.value = value;
                              controller.toCityController.value.text = value.cT ?? "";
                              print("Selected ToCity: ${value.cT}");
                              controller.tCityPin.value = "${value.pIN ?? "0"}";
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Row(
                    children: [
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: Obx(
                          () => CustomDropDown(
                            headingTitle: AppString.delType,
                            arrayList: controller.delTypeList.isNotEmpty
                                ? carriarTypeModelToJson(controller.delTypeList)
                                : [],
                            originalArrayList: controller.delTypeList.isNotEmpty
                                ? carriarTypeModelToJson(controller.delTypeList)
                                : [],
                            isLoading: controller.isdelLoading.value,
                            textController: controller.delTypeController.value,
                            valueKey: 'codeDesc',
                            hint: AppString.selectdelType,
                            onChanged: (item) async {
                              final value = CarriarTypeData.fromJson(item);
                              controller.delTypeController.value.text =
                                  value.codeDesc ?? "";
                              controller.delTypeCode.value = value.codeId ?? "";
                              print("PRQ Item is ${value.codeDesc}");
                              print("PRQ Item is ${value.codeId}");
                            },
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  CustomCalendarTextField(
                    headingText: AppString.eddDate,
                    controller: controller.eddDateController.value,
                    initialDate:
                        DateTime.now().subtract(const Duration(days: 36500)),
                    lastDate: DateTime.now(),
                    activeDate: DateTime.now(),
                    onChange: (String item) {},
                    /*validation: (value) {
                      return Validators.validateFields(
                          value, AppString.pleaseSelectprqDate);
                    },*/
                    suffixIcon: Icons.calendar_today_outlined,
                    autoValidate: AutovalidateMode.onUserInteraction,
                    isEnabled: true,
                  ),
                  const SizedBox(height: 10.0),
                  Card(
                    elevation: 3,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            color: Colors.grey.shade200,
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Obx(() => formHeadingWidgetwithSwitch(
                                        headingTitle: AppString.ConsignorDetail,
                                        showSwitch: true,
                                        switchValue: controller.isWalkIn.value,
                                        onSwitchChanged: (val) =>
                                            controller.isWalkIn.value = val,
                                      )),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          /// Show GST field at top if switch is ON
                          Obx(() => controller.isWalkIn.value
                              ? Column(
                                  children: [
                                    CustomTextField(
                                      headingTitle: 'Consinor GST',
                                      hintText: 'Enter Consinor GST.',
                                      controller: controller
                                          .consinorGstController.value,
                                      focusNode:
                                          controller.consinorGstFocusNode,
                                      onFocusChange: (hasFocus) {
                                        if (!hasFocus) {
                                          controller.getGSTdetails(
                                              controller.consinorGstController
                                                  .value.text,
                                              "1");
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10.0),
                                  ],
                                )
                              : const SizedBox()),

                          /// Dropdown
                          Obx(
                            () => CustomSearchableDropDown(
                              headingTitle: AppString.ConsinorName,
                              callApi: (searchText) {
                                controller.getconsinorRequest(
                                    searchVal: searchText.toString(),
                                    type: "c");
                              },
                              arrayList: billingPartyModelToJson(
                                  controller.consinorList),
                              originalArrayList: billingPartyModelToJson(
                                  controller.consinorList),
                              isLoading: controller.isconsinorLoading.value,
                              textController:
                                  controller.consinorController.value,
                              valueKey: 'customerName',
                              hint: AppString.selectConsinorName,
                              onChanged: (item) {
                                final value = BillingParty.fromJson(item);
                                // controller.selectedconsinor.value = value.customerName ?? "";
                                controller.consinorController.value.text = value.customerName ?? "";
                                print(
                                    "Selected Billing party code: ${value.customerCode}");
                              },
                            ),
                          ),
                          const SizedBox(height: 10.0),

                          /// Contact Fields
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Contact No.',
                                  hintText: 'Enter Contact No.',
                                  controller:
                                      controller.contactController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Alternate Contact No.',
                                  hintText: 'Enter Alternate Contact No.',
                                  controller:
                                      controller.atlerContactController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 10.0),

                          /// Remaining address and GST field if switch is OFF
                          Obx(() => !controller.isWalkIn.value
                              ? Row(
                                  children: [
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Consinor Address.',
                                        hintText: 'Enter Consinor Address',
                                        controller: controller
                                            .consinorAddController.value,
                                      ),
                                    ),
                                    const SizedBox(width: 10.0),
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Consinor GST',
                                        hintText: 'Enter Consinor GST.',
                                        controller: controller
                                            .consinorGstController.value,
                                      ),
                                    )
                                  ],
                                )
                              : Row(
                                  children: [
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Consinor Address.',
                                        hintText: 'Enter Consinor Address',
                                        controller: controller
                                            .consinorAddController.value,
                                      ),
                                    ),
                                  ],
                                )),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Card(
                    elevation: 3,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            color: Colors.grey.shade200,
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Obx(() => formHeadingWidgetwithSwitch(
                                        headingTitle: AppString.ConsigneeDetail,
                                        showSwitch: true,
                                        switchValue:
                                            controller.isconsigneeWalkIn.value,
                                        onSwitchChanged: (val) => controller
                                            .isconsigneeWalkIn.value = val,
                                      )),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          /// Show Consignee GST at top if switch is ON
                          Obx(() => controller.isconsigneeWalkIn.value
                              ? Column(
                                  children: [
                                    CustomTextField(
                                      headingTitle: 'Consignee GST',
                                      hintText: 'Enter Consignee GST.',
                                      controller: controller
                                          .consigneeGstController.value,
                                      focusNode:
                                          controller.consineeGstFocusNode,
                                      onFocusChange: (hasFocus) {
                                        if (!hasFocus) {
                                          controller.getGSTdetails(
                                              controller.consigneeGstController
                                                  .value.text,
                                              "0");
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10.0),
                                  ],
                                )
                              : const SizedBox()),

                          /// Dropdown
                          Obx(
                            () => CustomSearchableDropDown(
                              headingTitle: AppString.ConsigneeName,
                              callApi: (searchText) {
                                controller.getconsinorRequest(
                                    searchVal: searchText.toString(),
                                    type: "cn");
                              },
                              arrayList: billingPartyModelToJson(
                                  controller.consigneeList),
                              originalArrayList: billingPartyModelToJson(
                                  controller.consigneeList),
                              isLoading: controller.isconsinorLoading.value,
                              textController:
                                  controller.consigneeController.value,
                              valueKey: 'customerName',
                              hint: AppString.selectConsigneeName,
                              onChanged: (item) {
                                final value = BillingParty.fromJson(item);
                                controller.selectedconsignee.value = value;
                                print(
                                    "Selected consignee: ${value.customerCode}");
                              },
                            ),
                          ),
                          const SizedBox(height: 10.0),

                          /// Contact Fields
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Contact No.',
                                  hintText: 'Enter Contact No.',
                                  controller: controller
                                      .consigneecontactController.value,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Alternate Contact No.',
                                  hintText: 'Enter Alternate Contact No.',
                                  controller: controller
                                      .consigneeatlerContactController.value,
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 10.0),

                          /// Address + GST Fields (GST appears here only when switch is OFF)
                          Obx(() => !controller.isconsigneeWalkIn.value
                              ? Row(
                                  children: [
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Consignee Address',
                                        hintText: 'Enter Consignee Address',
                                        controller: controller
                                            .consigneeAddController.value,
                                      ),
                                    ),
                                    const SizedBox(width: 10.0),
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Consignee GST',
                                        hintText: 'Enter Consignee GST.',
                                        controller: controller
                                            .consigneeGstController.value,
                                      ),
                                    ),
                                  ],
                                )
                              : Row(
                                  children: [
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Consignee Address',
                                        hintText: 'Enter Consignee Address',
                                        controller: controller
                                            .consigneeAddController.value,
                                      ),
                                    ),
                                  ],
                                )),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: CustomProgressButton(
                  btnText: "Next",
                  width: double.infinity / 1.5,
                  onTap: () async {
                    print("Next 1");
                    if (_formKey.currentState!.validate()) {
                      controller.nextStep();
                    }
                  },
                ),
              ),
            ),
            /*Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  print("get EwayBill");
                  if (_formKey.currentState!.validate()) {
                    controller.nextStep();
                  }
                },
                child: Text('Next'),
              ),
            ),*/
          ],
        ),
      ),
    );
  }

  static Widget formHeadingWidgetwithSwitch({
    required String headingTitle,
    bool showSwitch = false,
    bool switchValue = false,
    Function(bool)? onSwitchChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          headingTitle,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (showSwitch)
          Row(
            children: [
              const Text('Walk In'),
              Switch(
                value: switchValue,
                onChanged: onSwitchChanged,
              ),
            ],
          ),
      ],
    );
  }
}

class OtherDetails extends GetView<EbBookControllerNew> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Other Details'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: controller.previousStep,
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(8),
                children: [
                  CommonMethods.formHeadingWidget(
                      headingTitle: AppString.OtherDetails),
                  Card(
                    elevation: 3,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Statical Charge',
                                  hintText: '0.00',
                                  controller:
                                      controller.sChargeController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'COD',
                                  hintText: '0.00',
                                  controller: controller.codController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Surcharge',
                                  hintText: '0.00',
                                  controller:
                                      controller.surChargeController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'FOV Charge',
                                  hintText: 'Enter FOV',
                                  controller: controller.fovController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Door Delivery Charge',
                                  hintText: '0.00',
                                  controller:
                                      controller.dChargeController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Previous Freight',
                                  hintText: '0.00',
                                  controller: controller.pfController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Hamali Charge',
                                  hintText: '0.00',
                                  controller:
                                      controller.hChargeController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'DK Charge ',
                                  hintText: '0.00',
                                  controller: controller.dkController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          CustomTextField(
                              headingTitle: 'Local Cartage',
                              hintText: '0.00',
                              controller: controller.cartageController.value,
                              keyboardType: TextInputType.number,
                              onChanged: (value) {
                                controller.calculateTotalCharges();
                              }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: CustomProgressButton(
                  btnText: "Next",
                  width: double.infinity / 1.5,
                  onTap: () async {
                    print("Docket Book");
                    if (_formKey.currentState!.validate()) {
                      controller.nextStep();
                    }
                  },
                ),
              ),
            ),
            /*Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    controller.nextStep();
                  }
                },
                child: Text('Next'),
              ),
            ),*/
          ],
        ),
      ),
    );
  }

  static Widget formInvoiceHeadingWidgetwithSwitch({
    required String headingTitle,
    bool showSwitch = false,
    bool switchValue = false,
    Function(bool)? onSwitchChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          headingTitle,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (showSwitch)
          Row(
            children: [
              const Text('Volumetric'),
              Switch(
                value: switchValue,
                onChanged: onSwitchChanged,
              ),
            ],
          ),
      ],
    );
  }
}

class InvoiceDetailScreen extends GetView<EbBookControllerNew> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Invoice Details'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: controller.previousStep,
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(8),
                children: [
                  Card(
                    elevation: 3,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            color: Colors.grey.shade200,
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Obx(() =>
                                      formInvoiceHeadingWidgetwithSwitch(
                                        headingTitle: AppString.invoiceDetails,
                                        showSwitch: true,
                                        switchValue:
                                            controller.isVolumetric.value,
                                        onSwitchChanged: (val) =>
                                            controller.isVolumetric.value = val,
                                      )),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          CustomTextField(
                            headingTitle: 'Eway Bill No.',
                            hintText: 'Enter Eway Bill No..',
                            controller: controller.ebController.value,
                          ),
                          const SizedBox(height: 10.0),
                          CustomCalendarsTextField(
                            headingText: AppString.ebdate,
                            controller: controller.ebDateController.value,
                            initialDate: DateTime.now()
                                .subtract(const Duration(days: 36500)),
                            lastDate: DateTime.now(),
                            activeDate: DateTime.now(),
                            onChange: (String item) {},
                            validation: (value) {
                              return Validators.validateFields(
                                  value, AppString.selectEBdate);
                            },
                            suffixIcon: Icons.calendar_today_outlined,
                            autoValidate: AutovalidateMode.onUserInteraction,
                            isEnabled: true,
                          ),
                          const SizedBox(height: 10.0),
                          CustomCalendarsTextField(
                            headingText: AppString.ebExpdate,
                            controller: controller.ebExpDateController.value,
                            initialDate: DateTime.now()
                                .subtract(const Duration(days: 36500)),
                            lastDate: DateTime.now(),
                            activeDate: DateTime.now(),
                            onChange: (String item) {},
                            validation: (value) {
                              return Validators.validateFields(
                                  value, AppString.selectEBexpdate);
                            },
                            suffixIcon: Icons.calendar_today_outlined,
                            autoValidate: AutovalidateMode.onUserInteraction,
                            isEnabled: true,
                          ),
                          const SizedBox(height: 10.0),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Invoice No',
                                  hintText: 'Enter Invoice No.',
                                  controller:
                                      controller.invoiceController.value,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Invoice Amount',
                                  hintText: 'Enter Invoice Amount',
                                  controller:
                                      controller.invoiceAmtController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          CustomCalendarsTextField(
                            headingText: AppString.invoicedate,
                            controller: controller.invoicedateController.value,
                            initialDate: DateTime.now()
                                .subtract(const Duration(days: 36500)),
                            lastDate: DateTime.now(),
                            activeDate: DateTime.now(),
                            onChange: (String item) {},
                            validation: (value) {
                              return Validators.validateFields(
                                  value, AppString.selectinvoicedate);
                            },
                            suffixIcon: Icons.calendar_today_outlined,
                            autoValidate: AutovalidateMode.onUserInteraction,
                            isEnabled: true,
                          ),
                          const SizedBox(height: 10.0),
                          Obx(() => controller.isVolumetric.value
                              ? Row(
                                  children: [
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Length',
                                        hintText: 'Length.',
                                        controller:
                                            controller.lenghtController.value,
                                        keyboardType: TextInputType.number,
                                      ),
                                    ),
                                    const SizedBox(width: 5.0),
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Breadth',
                                        hintText: 'Breadth.',
                                        controller:
                                            controller.breadthController.value,
                                        keyboardType: TextInputType.number,
                                      ),
                                    ),
                                    const SizedBox(width: 5.0),
                                    Expanded(
                                      child: CustomTextField(
                                        headingTitle: 'Height',
                                        hintText: 'Height',
                                        controller:
                                            controller.heightController.value,
                                        keyboardType: TextInputType.number,
                                      ),
                                    ),
                                  ],
                                )
                              : const SizedBox.shrink()),
                          const SizedBox(height: 10.0),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'No of Package',
                                  hintText: 'Enter Package',
                                  controller: controller.noPkgController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'CFT Ratio',
                                  hintText: 'Enter Ratio.',
                                  controller:
                                      controller.cftRatioController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'CFT Total',
                                  hintText: 'Enter Total',
                                  controller:
                                      controller.cfttotalController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomTextField(
                                  headingTitle: 'Actual Weight(Kg)',
                                  hintText: 'Enter Weight.',
                                  controller:
                                      controller.actualWeightController.value,
                                  keyboardType: TextInputType.number,
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          CustomTextField(
                            headingTitle: 'Charged Weight(Kg)',
                            hintText: 'Enter Weight',
                            controller: controller.chargeWeightController.value,
                            onChanged: (item) {
                              if (int.parse(controller
                                      .actualWeightController.value.text) <=
                                  int.parse(controller
                                      .chargeWeightController.value.text)) {
                                showToast("Enter valid Weight.");
                              }
                            },
                          ),
                          const SizedBox(height: 10.0),
                          Obx(
                            () => CustomDropDown(
                              headingTitle: AppString.materialName,
                              arrayList: controller.mTypeList.isNotEmpty
                                  ? mTypeModelToJson(controller.mTypeList)
                                  : [],
                              originalArrayList: controller.mTypeList.isNotEmpty
                                  ? mTypeModelToJson(controller.mTypeList)
                                  : [],
                              isLoading: controller.ismTypeLoading.value,
                              textController:
                                  controller.materialController.value,
                              valueKey: 'codeDesc',
                              hint: AppString.selectmaterialName,
                              onChanged: (item) {
                                final value = MaterialTypeData.fromJson(item);
                                // controller.selectedconsignee.value =
                                //     value;
                                controller.materialController.value.text =
                                    value.codeDesc ?? "";
                                print("Selected material Type: ${item}");
                              },
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Row(
                            children: [
                              Expanded(
                                child: Obx(
                                  () => CustomDropDown(
                                    headingTitle: AppString.pkgType,
                                    arrayList: controller.pkgTypeList.isNotEmpty
                                        ? mTypeModelToJson(
                                            controller.pkgTypeList)
                                        : [],
                                    originalArrayList:
                                        controller.pkgTypeList.isNotEmpty
                                            ? mTypeModelToJson(
                                                controller.pkgTypeList)
                                            : [],
                                    isLoading: controller.ispkgLoading.value,
                                    textController:
                                        controller.pkgTypeController.value,
                                    valueKey: 'codeDesc',
                                    hint: AppString.selectpkgType,
                                    onChanged: (item) async {
                                      final value =
                                          CarriarTypeData.fromJson(item);
                                      controller.pkgTypeController.value.text =
                                          value.codeDesc ?? "";
                                      controller.pkgCode.value =
                                          value.codeId ?? "";
                                      print("PRQ Item is ${value.codeDesc}");
                                      // print("PRQ Item is ${value.codeType}");
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: Obx(() => Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        const Text(
                                          'GST Exempt',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16.0),
                                        ),
                                        Switch(
                                          value: controller.isGstExempt.value,
                                          onChanged: (val) {
                                            controller.isGstExempt.value = val;
                                          },
                                        ),
                                      ],
                                    )),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: CustomProgressButton(
                  btnText: "Next",
                  width: double.infinity / 1.5,
                  onTap: () async {
                    print("Next 2");
                    if (_formKey.currentState!.validate()) {
                      controller.nextStep();
                    }
                  },
                ),
              ),
            ),
            /*Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    controller.nextStep();
                  }
                },
                child: Text('Next'),
              ),
            ),*/
          ],
        ),
      ),
    );
  }

  static Widget formInvoiceHeadingWidgetwithSwitch({
    required String headingTitle,
    bool showSwitch = false,
    bool switchValue = false,
    Function(bool)? onSwitchChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          headingTitle,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (showSwitch)
          Row(
            children: [
              const Text('Volumetric'),
              Switch(
                value: switchValue,
                onChanged: onSwitchChanged,
              ),
            ],
          ),
      ],
    );
  }
}

class FreightDetailsScreen extends GetView<EbBookControllerNew> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Freight Details'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: controller.previousStep,
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(8),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          headingTitle: 'Freight Rate',
                          hintText: 'Enter Freight Rate',
                          controller: controller.freigthRateController.value,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: Obx(
                          () => CustomDropDown(
                            headingTitle: AppString.freightType,
                            arrayList: controller.frieghtList.isNotEmpty
                                ? paybaseTypeDataModelToJson(
                                    controller.frieghtList)
                                : [],
                            originalArrayList: controller.frieghtList.isNotEmpty
                                ? paybaseTypeDataModelToJson(
                                    controller.frieghtList)
                                : [],
                            isLoading: controller.isFriegthLoading.value,
                            textController:
                                controller.frieghtTypeController.value,
                            valueKey: 'codeDesc',
                            hint: AppString.selectfreightType,
                            onChanged: (item) async {
                              final value = PaybaseTypeData.fromJson(item);
                              controller.fTypeID.value = value.codeId ?? "";
                              controller.frieghtTypeController.value.text =
                                  value.codeDesc ?? "";
                              print("frieght Item is ${value.codeDesc}");
                              // print("PRQ Item is ${value.codeType}");
                            },
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          headingTitle: 'Freight Amount',
                          hintText: 'Enter Amount.',
                          controller: controller.freightAmtController.value,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: CustomTextField(
                          headingTitle: 'Other Amount',
                          hintText: 'Enter Amount',
                          controller: controller.otherAmtController.value,
                          keyboardType: TextInputType.number,
                          enabled: false,
                          onChanged: (v) {
                            // controller.otherAmtController.value = totalCharges.value;
                          },
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    headingTitle: 'Gross Amount',
                    hintText: 'Enter Amount.',
                    controller: controller.grossController.value,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 10),
                  Obx(() => CustomDropDown(
                        headingTitle: AppString.rcm,
                        arrayList: [
                          {"label": "YES", "value": "YES"},
                          {"label": "NO", "value": "NO"},
                        ],
                        originalArrayList: [
                          {"label": "YES", "value": "YES"},
                          {"label": "NO", "value": "NO"},
                        ],
                        isLoading: false,
                        textController: controller.rcmController.value,
                        valueKey: 'label',
                        hint: AppString.selectRCM,
                        onChanged: (item) {
                          print("Selected: ${item["value"]}");
                          controller.rcmValue.value =
                              item["value"] == "YES" ? "Y" : "N";
                        },
                      )),
                  const SizedBox(height: 10),
                  Obx(
                    () => CustomSearchableDropDown(
                      headingTitle: AppString.sac,
                      callApi: (searchText) {
                        controller.getconsinorRequest(
                            searchVal: searchText.toString(), type: "cn");
                      },
                      arrayList: sacModelToJson(controller.sacList),
                      originalArrayList: sacModelToJson(controller.sacList),
                      isLoading: controller.isSacLoading.value,
                      textController: controller.sacController.value,
                      valueKey: 'SNM',
                      labelKey: 'label',
                      hint: AppString.selectSAC,
                      onChanged: (item) {
                        final value = SacData.fromJson(item);
                        controller.selectedSac.value = value;
                        print("Selected consignee: ${value.sHCD}");
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          headingTitle: 'GST Rate(%)',
                          hintText: 'GST Rate.',
                          controller: controller.gstRatController.value,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: CustomTextField(
                          headingTitle: 'GST Charge Amount',
                          hintText: 'Enter Charge Amount',
                          controller: controller.gstChargeController.value,
                          keyboardType: TextInputType.number,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          headingTitle: 'GST Amount',
                          hintText: 'Enter Amount.',
                          controller: controller.gstAmtController.value,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: CustomTextField(
                          headingTitle: 'Grand Total',
                          hintText: 'Enter Total Amount',
                          controller: controller.totalController.value,
                          keyboardType: TextInputType.number,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: CustomProgressButton(
                  btnText: "Submit-123",
                  width: double.infinity / 1.5,
                  onTap: () async {
                    print("Next 4");
                    if (_formKey.currentState!.validate()) {
                      try{
                        generateDocketReq();
                      }catch(e){
                        log("Error Text :${e.toString()}");
                    }

                      // controller.nextStep();
                    }
                  },
                ),
              ),
            ),
            /*Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    controller.nextStep();
                  }
                },
                child: Text('Submit'),
              ),
            ),*/
          ],
        ),
      ),
    );
  }

  Future<void> generateDocketReq() async {
    final requestBody = {
      "companyCode": await PreferenceUtils()
              .getIntPreference(PreferenceConstant.companyCode) ??
          0,
      "collectionName": "dockets_ltl",
      "docType": "CN",
      "branch": await PreferenceUtils()
              .getStringPreference(PreferenceConstant.branchCode) ??
          "",
      "finYear": "2526",
      "timeZone": "Asia/Kolkata",
      "data": {
        "_id": "",
        "cID": await PreferenceUtils()
                .getIntPreference(PreferenceConstant.companyCode) ??
            0,
        "docNo": "Computerized",
        "dKTNO": "Computerized",
        "pRQNO": "",
        "dKTDT": controller.docketDateController.value.text,
        "eDDDT": controller.eddDateController.value.text,
        "pAYTYP": controller.paybaseCode.value,
        "pAYTYPNM": controller.paybaseType.value,
        "bPARTY": controller.bPartyName.value,
        "bPARTYNM": controller.bPartyName.value,
        "cLOC": await PreferenceUtils()
                .getStringPreference(PreferenceConstant.branchCode) ??
            "",
        "oRGN": await PreferenceUtils()
                .getStringPreference(PreferenceConstant.branchCode) ??
            "",
        "fCT": controller.fromCityController.value.text,
        "fPIN": controller.fCityPin.value,
        "fAREA": "",
        "fAREACD": "",
        "dEST": controller.dCode.value,
        "tCT": controller.toCityController.value.text,
        "tPIN": controller.tCityPin.value,
        "tAREA": "",
        "tAREACD": "",
        "vEHNO": "",
        "pKGS": controller.noPkgController.value.text,
        "aCTWT": controller.actualWeightController.value.text,
        "cHRWT": controller.chargeWeightController.value.text,
        "cHPKGS": controller.noPkgController.value.text,
        "iSCOM": true,
        "cFTRATO": controller.cftRatioController.value.text,
        "cFTTOT": controller.cfttotalController.value.text,
        "cSGN": {
          "cD": "CUST00002", // C8888
          "nM": controller.consinorNameController.value.text, // from CT
          "cT": controller.fromCityController.value.text,
          "pIN": controller.fCityPin,
          "aDD": controller.consinorAddController.value.text,
          "gOVID": "",
          "aDDCD": "A8888",
          "gST": controller.consinorGstController.value.text,
          "mOB": controller.contactController.value.text,
          "aLMOB": ""
        },
        "cSGE": {
          "cD": "C8888", //C8888
          "nM": controller.consinorController.value.text, // To City
          "cT": controller.toCityController.value.text, // To City
          "pIN": controller.tCityPin.value,
          "aDD": controller.consigneeAddController.value.text,
          "gOVID": "",
          "aDDCD": "C8888",
          "gST": controller.consigneeGstController.value.text,
          "mOB": controller.consigneecontactController.value.text,
          "aLMOB": ""
        },
        "iSVOL": true,
        "fRTRT": controller.freigthRateController.value.text,
        "fRTRTY": controller.fTypeID.value,
        "fRTRTYN": controller.frieghtTypeController.value.text,
        "fRTAMT": controller.freightAmtController.value.text,
        "oTHAMT": controller.otherAmtController.value.text,
        "gROAMT": controller.grossController.value.text,
        "rCM": controller.rcmValue.value,
        "gSTRT": controller.gstRatController.value.text,
        "gSTCHAMT": controller.gstChargeController.value.text,
        "gSTAMT": controller.gstAmtController.value.text,
        "gST": {
          "sNM": "",
          "sHCD": "",
          "tY": "",
          "iGRT": 0,
          "sGRT": 0,
          "cGRT": 0,
          "uGRT": 0,
          "iGST": 0,
          "sGST": 0,
          "cGST": 0,
          "uGST": 0,
          "aMT": 0
        },
        "rNDAMT": 0,
        "tOTAMT": 0,
        "pKGTYN": controller.pkgTypeController.value.text,
        "pKGTY": controller.pkgCode.value,
        "rSKTY": "",
        "rSKTYN": "",
        "wLCN": false,
        "wLCNE": true,
        "iSCEBP": false,
        "iSINDV": false,
        "iSCNBP": false,
        "dELTYPE": controller.delTypeController.value.text,
        "dELTYPECD": controller.delTypeCode.value,
        "iNVTOT": controller.invoiceAmtController.value.text,
        "pARTQTY": 0,
        "tRNMOD": "P1",
        "tRNMODNM": "Road",
        "eNTBY": await PreferenceUtils()
            .getStringPreference(PreferenceConstant.userCode),
        "eNTDT": controller.docketDateController.value.text,
        "eNTLOC": await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode),
        "eNTBYNM": await PreferenceUtils()
            .getStringPreference(PreferenceConstant.userName),
        "mOD": "LTL",
        "iSWEB": true,
        "dIST": "",
        "dISTAPI": false,
        "mDNM": "Mobile",
        "oSTS": 1,
        "oSTSN": "Booked",
        "fSTS": 0,
        "oTHINF": {
          "cSTRFNO": "",
          "cOD": "",
          "oRDNO": "",
          "dOD": "",
          "iNVATT": "",
          "pOLNO": "",
          "sPPNT": "",
          "pLCDT": "",
          "lOCAL": "",
          "iNSCMP": "",
          "BUSASS": "",
          "rEMK": ""
        },
        "fSTSN": "Pending",
        "cONTRACT": "",
        "iSSCAN": false,
        "nFCHG": {},
        "yIELD": 30,
        "invoiceDetails": [
          {
            "_id": "",
            "cID": await PreferenceUtils().getIntPreference(PreferenceConstant.companyCode),
            "dKTNO": "",
            "iNVNO": controller.invoiceNoController.value.text,
            "iNVDT": controller.invoicedateController.value.text,
            "vOL": {
              "uNIT": "FT",
              "l": 0.328,
              "b": 0.328,
              "h": 0,
              "cU": 0,
              "tVol": 0
            },
            "dVOL": {
              "uNIT": "CM",
              "l": 10,
              "b": 10,
              "h": 0,
              "cU": 0,
              "tVol": 0
            },
            "cFTRATO": controller.cftRatioController.value.text,
            "iNVAMT": controller.invoiceAmtController.value.text,
            "cURR": "INR",
            "iSGSTEXE": false,
            "cFT": controller.cfttotalController.value.text,
            "mATDN": "Solid",
            "pKGTY": controller.pkgCode.value,
            "pKGTYN": controller.pkgTypeController.value.text,
            "pKGS": controller.noPkgController.value.text,
            "cFTWT": 0,
            "aCTWT": controller.actualWeightController.value.text,
            "cHRWT": controller.chargeWeightController.value.text,
            "mTNM": controller.materialController.value.text,
            "eWBNO": "",
            "eNTBY": await PreferenceUtils()
                .getStringPreference(PreferenceConstant.userCode),
            "eNTDT": controller.docketDateController.value.text,
            "eNTLOC": await PreferenceUtils()
                .getStringPreference(PreferenceConstant.branchCode),
            "eNTBYNM": await PreferenceUtils()
                .getStringPreference(PreferenceConstant.userCode)
          }
        ],
        "docketFin": {
          "_id":
              "${await PreferenceUtils().getIntPreference(PreferenceConstant.companyCode)}-Computerized",
          "cID": await PreferenceUtils().getIntPreference(PreferenceConstant.companyCode),
          "dKTNO": "Computerized",
          "dKTDT": controller.docketDateController.value.text,
          "pAYTYP": controller.paybaseCode.value,
          "pAYTYPNM": controller.paybaseType.value,
          "pCD": "C8888",
          "pNM": "",
          "bLOC": await PreferenceUtils()
              .getStringPreference(PreferenceConstant.branchCode),
          "cURR": "INR",
          "sNM": "",
          "sHCD": "",
          "fRTAMT": controller.freightAmtController.value.text,
          "oTHAMT": controller.otherAmtController.value.text,
          "gROAMT": controller.grossController.value.text,
          "rCM": controller.rcmValue.value,
          "gSTRT": controller.gstRatController.value.text,
          "gSTCHAMT": controller.gstChargeController.value.text,
          "gSTAMT": controller.gstAmtController.value.text,
          "cHG": [
            {
              "cHGID": "CHA0028",
              "cHGNM": "Hamali Charges",
              "aMT": 50,
              "oPS": "+",
              "tY": "nFC",
              "aCCD": "INC001003",
              "aCNM": "Freight income - Road"
            },
            {
              "cHGID": "CHA0022",
              "cHGNM": "DK Charge",
              "aMT": 10,
              "oPS": "+",
              "tY": "nFC",
              "aCCD": "LIA005002",
              "aCNM": "DK Charges"
            },
            {
              "cHGID": "CHA0027",
              "cHGNM": "Statistical Charges",
              "aMT": 600,
              "oPS": "+",
              "tY": "nFC",
              "aCCD": "INC001003",
              "aCNM": "Freight income - Road"
            },
            {
              "cHGID": "CHA0029",
              "cHGNM": "Local Cartage",
              "aMT": 550,
              "oPS": "+",
              "tY": "nFC",
              "aCCD": "LIA003005",
              "aCNM": "Collection Charges"
            },
            {
              "cHGID": "CHA0026",
              "cHGNM": "Previous Freight",
              "aMT": 500,
              "oPS": "+",
              "tY": "nFC",
              "aCCD": "LIA003005",
              "aCNM": "Collection Charges"
            },
            {
              "cHGID": "CHA0038",
              "cHGNM": "Door Delivery Charge",
              "aMT": 750,
              "oPS": "+",
              "tY": "nFC",
              "aCCD": "INC001003",
              "aCNM": "Freight income - Road"
            },
            {
              "cHGID": "CHA0024",
              "cHGNM": "FOV Charge",
              "aMT": 100,
              "oPS": "+",
              "tY": "nFC",
              "aCCD": "INC001003",
              "aCNM": "Freight income - Road"
            },
            {
              "cHGID": "CHA0030",
              "cHGNM": "COD",
              "aMT": 200,
              "oPS": "+",
              "tY": "nFC",
              "aCCD": "INC001003",
              "aCNM": "Freight income - Road"
            }
          ],
          "rNDAMT": 0,
          "tOTAMT": 0,
          "bKG": {
            "cHG": [
              {
                "cHGID": "CHA0028",
                "cHGNM": "Hamali Charges",
                "aMT": 50,
                "oPS": "+",
                "tY": "nFC",
                "aCCD": "INC001003",
                "aCNM": "Freight income - Road"
              },
              {
                "cHGID": "CHA0022",
                "cHGNM": "DK Charge",
                "aMT": 10,
                "oPS": "+",
                "tY": "nFC",
                "aCCD": "LIA005002",
                "aCNM": "DK Charges"
              },
              {
                "cHGID": "CHA0027",
                "cHGNM": "Statistical Charges",
                "aMT": 600,
                "oPS": "+",
                "tY": "nFC",
                "aCCD": "INC001003",
                "aCNM": "Freight income - Road"
              },
              {
                "cHGID": "CHA0029",
                "cHGNM": "Local Cartage",
                "aMT": 550,
                "oPS": "+",
                "tY": "nFC",
                "aCCD": "LIA003005",
                "aCNM": "Collection Charges"
              },
              {
                "cHGID": "CHA0026",
                "cHGNM": "Previous Freight",
                "aMT": 500,
                "oPS": "+",
                "tY": "nFC",
                "aCCD": "LIA003005",
                "aCNM": "Collection Charges"
              },
              {
                "cHGID": "CHA0038",
                "cHGNM": "Door Delivery Charge",
                "aMT": 750,
                "oPS": "+",
                "tY": "nFC",
                "aCCD": "INC001003",
                "aCNM": "Freight income - Road"
              },
              {
                "cHGID": "CHA0024",
                "cHGNM": "FOV Charge",
                "aMT": 100,
                "oPS": "+",
                "tY": "nFC",
                "aCCD": "INC001003",
                "aCNM": "Freight income - Road"
              },
              {
                "cHGID": "CHA0030",
                "cHGNM": "COD",
                "aMT": 200,
                "oPS": "+",
                "tY": "nFC",
                "aCCD": "INC001003",
                "aCNM": "Freight income - Road"
              }
            ],
            "tOTAMT": "",
            "gSTRT": controller.gstRatController.value.text,
            "gSTCHAMT": controller.gstChargeController.value.text,
            "gSTAMT": controller.gstAmtController.value.text,
            "fRATMT": controller.freightAmtController.value.text,
            "oTHAMT": controller.otherAmtController.value.text,
            "gROAMT": controller.grossController.value.text,
            "rNDAMT": 0
          },
          "sTS": 0,
          "sTSNM": "Pending",
          "sTSTM": controller.docketDateController.value.text,
          "isBILLED": false,
          "bILLNO": "",
          "pBILLAMT": 0,
          "eNTDT": controller.docketDateController.value.text,
          "eNTLOC": await PreferenceUtils()
                  .getStringPreference(PreferenceConstant.branchCode) ??
              "",
          "eNTBY": await PreferenceUtils()
              .getStringPreference(PreferenceConstant.userCode)
        }
      },
      "isManual": false,
      "party": "",
      "isAccounting": false,
      "isPaidBill": false
    };
    log("Request Eb Book :${requestBody}");

    await controller.quickBookingApisCall(
        EwayBillBookeRequest(request: requestBody),
        ApiDataSource(),
        false,
        AppString.getEbBookDocket,
        "");

  }
}
