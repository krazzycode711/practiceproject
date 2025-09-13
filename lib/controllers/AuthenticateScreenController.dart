import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:realm/realm.dart';
import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../database/RealmDatabaseModel.dart';
import '../model/PaybaseTypeListModel.dart';
import '../requestModel/AuthRequest.dart';
import '../requestModel/customer_name_request.dart';
import '../utils/AppUrls.dart';
import '../utils/app_string.dart';
import '../utils/common_methods.dart';
import '../utils/logisticsLoader.dart';
import '../utils/preference_constant.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';
import '../utils/preference_utils.dart';

class AuthenticateScreenController extends GetxController {
  Rx<GlobalKey<FormState>> formKey = GlobalKey<FormState>().obs;
  Rx<TextEditingController> userIDController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;
  RxBool obscureText = true.obs;
  RxBool isRemember = true.obs;
  late APIResult result;
  BuildContext? context;
  late Realm realm;
  RxString appVersion = "".obs;
  RxBool isLoading = false.obs;
  RxBool isContractPartyLoading = false.obs;
  RxBool isCityLoading = false.obs;
  RxBool isDestinationLoading = false.obs;
  RxBool isFromCityLoading = false.obs;
  RxBool ispaybaseLoading = false.obs;
  RxBool ismaterialLoading = false.obs;

  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    appVersion =
        "${await PreferenceUtils().getStringPreference(PreferenceConstant.appVersion)}"
            .obs;
    databaseConfig();
    getRegisterDetails();
  }

  getRegisterDetails() async {
    try {
      final getDetails = await PreferenceUtils()
          .getStringPreference(PreferenceConstant.registerTenantModel);
      if (getDetails != null) {
        /*getRegisterAliasDetails.value =
            RegisterTenantAliasModel.fromJson(json.decode(getDetails));*/
      }
    } catch (e) {
      return AppString.somethingWrongTryAgain;
    }
  }

  loginAPI(BuildContext context) async {
    print("Login API call");
    this.context = context;
    if (userIDController.value.text.toString() == "" ||
        passwordController.value.text.toString() == "") {
      showToast("enter userId password..");
      return;
    }

    // lineScaleLoader(context);
    Get.dialog(
      const LogisticsLoader(message: ""),
      barrierDismissible: false,
    );

    await PreferenceUtils().setPreference(PreferenceConstant.userName,
        "${userIDController.value.text.toString()}");
    await PreferenceUtils().setPreference(PreferenceConstant.loginPassword,
        "${passwordController.value.text.toString()}");

    Map<String, dynamic> requestBody = {
      "username": userIDController.value.text.toString(),
      "password": passwordController.value.text.toString()
    };
    log("Login Request == $requestBody");

    await authApiCall(AuthRequest(request: requestBody), ApiDataSource());
  }

  authApiCall(AuthRequest authRequest, ApiDataSource apiDataSource) async {
    try {
      result = await apiDataSource.makeRequest(authRequest, "auth");
      log("get Status code :${result.statusCode}");
      // Navigator.of(context!).pop();

      Get.back();
      if (result.statusCode == 200) {
        String token = "${result.data['tokens']['access']['token']}";
        String strUname = await PreferenceUtils()
                .getStringPreference(PreferenceConstant.userName) ??
            "";

        if (strUname.toLowerCase() !=
            "${userIDController.value.text.toString().toLowerCase().trim()}") {
          print("change User");
          var docketList = realm.all<DocketsRM>();
          var deliveryList = realm.all<DeliveryUpdateRM>();
          realm.write(() {
            realm.deleteMany(docketList);
            realm.deleteMany(deliveryList);
          });
        }

        await PreferenceUtils().setPreference(PreferenceConstant.isLogIn, true);

        await PreferenceUtils().setPreference(PreferenceConstant.userName,
            "${userIDController.value.text.toString().trim()}");
        await PreferenceUtils().setPreference(PreferenceConstant.password,
            "${passwordController.value.text.toString().trim()}");

        await PreferenceUtils()
            .setPreference(PreferenceConstant.apiToken, token);
        await PreferenceUtils().setPreference(
            PreferenceConstant.userCode, result.data['usr']['userId']);
        await PreferenceUtils().setPreference(
            PreferenceConstant.getUserId, result.data['usr']['userId']);
        await PreferenceUtils().setPreference(
            PreferenceConstant.userId, result.data['usr']['name']);
        await PreferenceUtils().setPreference(
            PreferenceConstant.branchCode, result.data['usr']['branchCode']);
        await PreferenceUtils().setPreference(
            PreferenceConstant.companyCode, result.data['usr']['companyCode']);

        await PreferenceUtils().setPreference(PreferenceConstant.multiLocation,
            result.data['usr']['multiLocation'].join(', '));
        await PreferenceUtils().setPreference(PreferenceConstant.loginPassword,
            "${passwordController.value.text.toString()}");
        await PreferenceUtils().setPreference(PreferenceConstant.isLogIn, true);

        await multipleAPIcall();

        Get.offAllNamed(webxAppRouts.dashboardScreen);
      } else if (result.statusCode == 401) {
        CommonMethods.errorSnackBar("Invalid username & password..");
      } else if (result.statusCode == 429) {
        CommonMethods.errorSnackBar(
            "Too many failed login attempts.Try again later");
      }
    } on SocketException {
      Navigator.of(context!).pop();
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      Navigator.of(context!).pop();
      CommonMethods.errorSnackBar(InternetConnectionException());
    }
  }

  databaseConfig() async {
    final config = Configuration.local([
      DeliveryUpdateRM.schema,
      DocketsRM.schema,
      DocketsBookRM.schema,
      PaybaseTypeDataRM.schema,
      MaterialDataRm.schema,
      BillingPartyDataRm.schema,
      FromCityDataRm.schema,
      DestinationDataRm.schema,
      ToCityDataRm.schema
    ],
        schemaVersion: AppUrls.databaseVersion,
        path: await absolutePath("webXTmsDB.realm"));
    realm = Realm(config);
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

  getDestinationRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
        .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("Destination code :${cCode}");
    Map<String, dynamic> requestBody = {
      "Action": "Destination",
      "Data": {"companyCode": cCode, "locCity": ""}
    };
    await quickBookingApisCall(
      FromCityRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.destinationfromapi,
    );
  }

  getBillingPartyTypeRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
        .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad Paybase :${cCode}");
    Map<String, dynamic> requestBody = {
      "Action": "BillingParty",
      "Data": {"companyCode": cCode, "partyCode": ""}
    };
    await quickBookingApisCall(
      BillingPartyRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.contractParty,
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
      "Data": {"companyCode": cCode, "locCity": ""}
    };
    print("onLoad FromCity :${requestBody.toString()}");
    await quickBookingApisCall(
      FromCityOriginRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.fromCityapp,
    );
  }

  bindToCityData({required String searchVal}) async {
    int cCode = await PreferenceUtils()
        .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("BindCity code :${cCode}");
    Map<String, dynamic> requestBody = {
      "Action": "Destination",
      "Data": {"companyCode": cCode, "locCity": ""}
    };
    await quickBookingApisCall(
      FromCityRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.toCityapp,
    );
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
        }  else if (apiName == AppString.fromCityapp) {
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

  multipleAPIcall() async {
    await getPaybaseTypeRequest(searchVal: "");
    await getmaterialTypeRequest(searchVal: "");
    await bindToCityData(searchVal: "");
    await getDestinationRequest(searchVal: "");
    await getBillingPartyTypeRequest(searchVal: "");
    await getFromCityApiRequest(searchVal: "");
  }

  paybaseTypeResp({required APIResult result}) {
    print("Login paybaseType :${result.runtimeType}");

    final List<dynamic> paybaseData = result.data["data"];
    if (paybaseData.isNotEmpty) {
      realm.write(() {
        for (var element in paybaseData) {
          realm.add(
            PaybaseTypeDataRM(
              element['codeId'],
              element['codeDesc'],
              element['codeType'],
              element['activeFlag'],
              element['companyCode'],
            ),
            update: true,
          );
        }
      });
    }
  }

  materialTypeResp({required APIResult result}) {
    print("Material Type :${result.runtimeType}");

    final List<dynamic> materialData = result.data["data"];
    if (materialData.isNotEmpty) {
      realm.write(() {
        for (var element in materialData) {
          realm.add(
            MaterialDataRm(
              element['codeId'],
              element['codeDesc'],
              element['codeType'],
              element['activeFlag'],
              element['companyCode'],
            ),
            update: true,
          );
        }
      });
    }
  }

  toCityResponse({required APIResult result}) {
    print("fromCity Response :${result.data["data"]}");
    final List<dynamic> toCityData = result.data["data"];
    if (toCityData.isNotEmpty) {
      realm.write(() {
        for (var element in toCityData) {
          realm.add(
            ToCityDataRm(
                element['locPincode'],
                element['locCode'],
                element['locName'],
                element['reportLoc'] ?? "",
                element['locRegion'],
                element['locCountry'],
                element['locCity'],
                element['locState'],
                element['locStateId'],
                element['companyCode']),
            update: true,
          );
        }
      });
    }
  }

  fromCityFromOriginResponse({required APIResult result}) {
    print("fromCity Response :${result.data["data"]}");
    final List<dynamic> fromCityData = result.data["data"];
    if (fromCityData.isNotEmpty) {
      realm.write(() {
        for (var element in fromCityData) {
          realm.add(
            FromCityDataRm(
                element['locPincode'],
                element['locCode'],
                element['locName'],
                element['reportLoc'] ?? "",
                element['locRegion'],
                element['locCountry'],
                element['locCity'],
                element['locState'],
                element['locStateId'],
                element['companyCode']),
            update: true,
          );
        }
      });
    }
  }

  destinationResponse({required APIResult result}) {
    print("Destination Response :${result.data["data"]}");
    final List<dynamic> destinationData = result.data["data"];
    if (destinationData.isNotEmpty) {
      realm.write(() {
        for (var element in destinationData) {
          realm.add(
            DestinationDataRm(
                element['locPincode'],
                element['locCode'],
                element['locName'],
                element['reportLoc'] ?? "",
                element['locRegion'],
                element['locCountry'],
                element['locCity'],
                element['locState'],
                element['locStateId'],
                element['companyCode']),
            update: true,
          );
        }
      });
    }
  }

  billingPartyResponse({required APIResult result}) {
    print("BillingParty Data :${result.data}");
    final List<dynamic> billingPartyData = result.data["data"];
    if (billingPartyData.isNotEmpty) {
      realm.write(() {
        for (var element in billingPartyData) {
          realm.add(
            BillingPartyDataRm(
              element['customerCode'],
              element['customerName'],
              element['city'],
              element['state'],
              element['Country'],
              element['companyCode'],
            ),
            update: true,
          );
        }
      });
    }
  }
}
