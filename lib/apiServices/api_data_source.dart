// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart' as dios;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import '../requestModel/AuthRequest.dart';
import '../utils/common_methods.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';
import 'api_error_handling.dart';
import 'api_request.dart';

class ApiDataSource {
  static final ApiDataSource _singleton = ApiDataSource._internal();

  factory ApiDataSource() {
    return _singleton;
  }

  ApiDataSource._internal();

  late APIResult result;

  Future<APIResult> makeRequest(RemoteRequest request, String apiName,
      {bool isFormData = false, bool isListRequest = false}) async {
    final Map<String, String> headers;
    Duration timeout = request.timeout ?? const Duration(seconds: 100);
    // String apiToken =
    //     "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJodHRwOi8vc2NoZW1hcy54bWxzb2FwLm9yZy93cy8yMDA1LzA1L2lkZW50aXR5L2NsYWltcy9uYW1laWRlbnRpZmllciI6IkUtVVItTyIsImp0aSI6ImJhMzY3YmNlLTQyNmUtNDM5Zi04YTAwLWJiMTc5OTM1YzNkNCIsImV4cCI6MTcwMDcyMTI2MSwiaXNzIjoiTG9naUJyaXNrIiwiYXVkIjoiTG9naUJyaXNrIn0.2M9AJ2UTqeMmtUUjCI5VkOwI7hNdPESK1o05QtHKpUY";

    String apiToken = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.apiToken) ??
        "";
    String appVersion = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.appVersion) ??
        "";

    log("get API Token: $apiToken");
    log("get API version: $appVersion");
    log("App type: $apiName");

    // ignore: prefer_is_empty
    if (apiToken.isEmpty || apiToken.length == 0) {
      headers = {
        'Content-type': 'application/json',
        'AppVersion': appVersion,
      };
    } else {
      headers = {
        'Content-type': 'application/json',
        'AppVersion': appVersion,
        "Authorization": "Bearer $apiToken",
      };
    }

    final formDataHeader = {
      'AppVersion': appVersion,
      "Authorization": "Bearer $apiToken"
    };

    APIResult result = APIResult();
    log('api call----->${request.url}');
    log('api call Request----->${request.requestBody}');
    log('api headers----->$headers');
    if (request.headers.isNotEmpty && request.headers.isNotEmpty) {
      headers.addAll(request.headers);
    }
    final Encoding? encoding = Encoding.getByName('UTF-8');
    http.Response? response;

    if (request.type == APIRequestType.get) {
      response = await http
          .get(
            Uri.parse(request.url),
            headers: headers,
          )
          .timeout(timeout);
    } else if (request.type == APIRequestType.post) {
      response = await http
          .post(
            Uri.parse(request.url),
            headers: isFormData ? formDataHeader : headers,
            body: request.requestBody.isNotEmpty
                ? isFormData
                    ? request.requestBody
                    : isListRequest
                        ? json.encode(request.requestList)
                        : json.encode(request.requestBody)
                : null,
            encoding: encoding,
          )
          .timeout(timeout);
    } else if (request.type == APIRequestType.put) {
      response = await http
          .put(
            Uri.parse(request.url),
            headers: headers,
            body: request.requestBody.isNotEmpty
                ? json.encode(request.requestBody)
                : null,
            encoding: encoding,
          )
          .timeout(timeout);
    } else if (request.type == APIRequestType.multipart) {
      try {
        File file = request.file ?? File("");
        // ignore: unnecessary_null_comparison
        String fileName = file != null ? file.path.split("/").last : "";
        headers.remove(
            'Content-Type'); // content type will change so removing here
        var dio = dios.Dio();
        dio.options.headers.addAll(headers);
        Map<String, dynamic> map = request.requestBody;
        if (request.file != null) {
          map[request.multipartKeyName ?? "files"] = [
            await dios.MultipartFile.fromFile(request.file!.path,
                filename: fileName)
          ];
        }
        dios.FormData formData = dios.FormData.fromMap(map);
        dynamic reqData = formData;
        dios.Response response = await dio.post(
          request.url,
          data: reqData,
          onSendProgress: (received, total) {},
        );
        if (response.statusCode == 200) {
          await PreferenceUtils()
              .setPreference(PreferenceConstant.isAuth, false);
          result.data = response.data;
        } else if (response.statusCode == 401) {
          if ("${apiName}" != "auth") {
            reCallAutherisation();
          }
        }
        result.statusCode = response.statusCode;
      } on dios.DioError catch (e) {
        result.statusCode = e.response?.statusCode;
      }
      return result;
    }
    print("Result URL :${request.url}");
    print("Result Request :${request.requestBody}");

    generateLogfile(request.url, "${json.encode(request.requestBody)}",
        "${response?.body}");

    log("Response is ==> ${response?.body}");
    log("Response Code ==> ${response?.statusCode}");
    if (response?.statusCode == 200) {
      await PreferenceUtils().setPreference(PreferenceConstant.isAuth, false);
      if (response!.body.isEmpty) {
        result.data = "done";
      } else {
        result.data = json.decode(utf8.decode(response.bodyBytes));
      }
    } else if (response?.statusCode == 401) {
      print("apiName :${apiName}");
      if ("${apiName}" != "auth") {
        reCallAutherisation();
      }
    } else if (response?.statusCode == 429) {
      CommonMethods.errorSnackBar("${response?.body}");
    } else {
      Navigator.of(Get.context!).pop();
      result.data = json.decode(utf8.decode(response!.bodyBytes));
    }
    result.statusCode = response?.statusCode;

    return result;
  }

  generateLogfile(String url, String requestBody, String body) async {
    print("Log update");
    try {
      initializeDateFormatting();
      String currentTime =
          DateFormat('dd-MM-yyyy_HH:mm', "en").format(DateTime.now());
      await CommonMethods.writelog(url);
      await CommonMethods.writelog("Date: $currentTime");
      await CommonMethods.writelog("----INPUT----");
      await CommonMethods.writelog(requestBody);
      await CommonMethods.writelog("----OUTPUT----");
      await CommonMethods.writelog(body);
      await CommonMethods.writelog("---------------");
    } catch (e) {
      print("Log update error :${e.toString()}");
    }
  }
}

late APIResult result;

reCallAutherisation() async {
  final userName = await PreferenceUtils().getStringPreference(PreferenceConstant.userName);
  final password = await PreferenceUtils().getStringPreference(PreferenceConstant.loginPassword);

  Map<String, dynamic> requestBody = {
    "username":
        "${userName}",
    "password":
        "${password}"
  };
  print("Auto re-call Login Req :${requestBody}");
  if (userName != null && password != null) {
    await authApiCall(AuthRequest(request: requestBody), ApiDataSource());
  }

}

authApiCall(AuthRequest authRequest, ApiDataSource apiDataSource) async {
  try {
    result = await apiDataSource.makeRequest(authRequest, "");
    log('result body------->${result.data}');
    log('result Name------->${result.data['usr']['name']}');

    String token = "${result.data['tokens']['access']['token']}";
    log('result Token------->${token}');
    if (result.statusCode == 200) {
      if (result.data == null || result.data.length == 0) {
        CommonMethods.errorSnackBar("Invalid username & passowrd..");
      } else {
        print("login multiLocation :${result.data['usr']['multiLocation']}");
        // await PreferenceUtils().setPreference(PreferenceConstant.userName,
        //     "${userIDController.value.text.toString()}");
        await PreferenceUtils()
            .setPreference(PreferenceConstant.apiToken, token);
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
        // await PreferenceUtils().setPreference(
        //     PreferenceConstant.loginPassword, "${passwordController.value.text.toString()}");
        await PreferenceUtils().setPreference(PreferenceConstant.isLogIn, true);

        // Get.offAllNamed(webxAppRouts.dashboardScreen);
      }
    } else {
      print("check Return");
      Navigator.of(Get.context!).pop();
      return;
    }
  } on SocketException {
    CommonMethods.errorSnackBar(InternetConnectionException());
  } on TimeoutException {
    CommonMethods.errorSnackBar(InternetConnectionException());
  }
}

class APIResult {
  dynamic data;
  late int? statusCode;
}
