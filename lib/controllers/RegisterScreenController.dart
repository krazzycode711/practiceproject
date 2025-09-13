import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../model/register_tenant_alias_model.dart';
import '../requestModel/RegisterRequest.dart';
import '../utils/common_methods.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';

class RegisterScreenController extends GetxController{
  Rx<TextEditingController> tenantController = TextEditingController().obs;
  Rx<GlobalKey<FormState>> formKey = GlobalKey<FormState>().obs;
  RxList<RegisterTenantAliasModel> registerAliasDetails =
      <RegisterTenantAliasModel>[].obs;
  late APIResult result;

  registerApi() async {
    final isValidate = formKey.value.currentState?.validate();
    if (isValidate != true) {
      return;
    }
    Map<String, dynamic> requestBody = {
      "OrganizationPrefix": tenantController.value.text.toString(),
    };
    await registerApiCall(
        RegisterRequest(request: requestBody), ApiDataSource());
  }

  Future<void> registerApiCall(
      RemoteRequest remoteRequest, ApiDataSource apiDataSource) async {
    try {
      result = await apiDataSource.makeRequest(remoteRequest,"");
      log('result body------->${result.data}');

      if (result.statusCode == 200) {
        if (result.data.isEmpty) {
          CommonMethods.errorSnackBar(
              "This tencent alias is not registerd. please enter correct tencent alias!!");
        } else {
          result.data.forEach((value) {
            registerAliasDetails.add(RegisterTenantAliasModel.fromJson(value));
          });
          await PreferenceUtils().setPreference(
              PreferenceConstant.registerTenantModel,
              json.encode(result.data[0]));
          PreferenceUtils().setPreference(PreferenceConstant.isRegister, true);
          Get.offAndToNamed(webxAppRouts.loginScreen);
        }
      } else {
        CommonMethods.errorSnackBar(await response(result));
      }
    } on SocketException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    }
  }

}