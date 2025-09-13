import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:http/http.dart' as http;

import '../utils/common_methods.dart';
import '../utils/webxAppRouts.dart';

class OtpScreenController extends GetxController{
  Rx<GlobalKey<FormState>> formKey = GlobalKey<FormState>().obs;

  var otpController = TextEditingController().obs;
  var isOtpValid = false.obs;
  var canResend = false.obs;
  var resendTimer = 30.obs;
  var getOtp = "".obs;
  var mobileNo = "".obs;

  void validateOtp(String val) {
    isOtpValid.value = val.length == 6;
  }

  void submitOtp() {
    // your OTP submit logic

    print("OTP Submitted: ${otpController.value.text}");
    print("OTP Submitted: ${getOtp.value}");
    if(otpController.value.text == getOtp.value){
      Get.offAllNamed(webxAppRouts.dashboardScreen);
    }else{
      
    }

    // sendOtp();
  }

  void startResendTimer() {
    Future.doWhile(() async {
      await Future.delayed(Duration(seconds: 1));
      resendTimer.value--;
      if (resendTimer.value <= 0) {
        canResend.value = true;
        return false;
      }
      return true;
    });
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    final String otp = args["otp"];
    final String mobile = args["mobile"];
    getOtp.value = otp;
    mobileNo.value = mobile;

    print("OTP Data :${otp}");
    print("OTP Data :${mobile}");
    canResend.value = false;
    resendTimer.value = 30;
    startResendTimer();
  }

  Future<void> resendOtp() async {
    final String otp = CommonMethods.generateOtp();
    /*final Uri url = Uri.parse(
      'http://www.k3digitalmedia.co.in/websms/api/http/sendsms.php?username=webxpress&apikey=8465A-A9F1D&apirequest=Text&route=ServiceImplicit&sender=ECFY&mobile=${mobileNo.value}&message=OTP ${otp} Do not share it with anyone. Do not reply to this message.\n Company Name : ECFY Consultant Ptv.Ltd.',
      // 'http://www.k3digitalmedia.co.in/websms/api/http/sendsms.php?username=BVC&apikey=4E68E-D00E2&apirequest=Text&route=ServiceImplicit&sender=BVCLOG&mobile=${mobileNo.value}&message=${otp} is your One Time Pin for BVC Login. Do not share it with anyone. Do not reply to this message.',
    );*/
    final String encodedMessage = Uri.encodeComponent(
        "OTP ${otp} Do not share it with anyone. Do not reply to this message.\n Company Name : ECFY Consultant Ptv. Ltd"
    );

    final Uri url = Uri.parse(
        'http://www.k3digitalmedia.co.in/websms/api/http/sendsms.php'
            '?username=webxpress'
            '&apikey=8465A-A9F1D'
            '&apirequest=Text'
            '&route=ServiceImplicit'
            '&sender=ECFY'
            '&mobile=$mobileNo'
            '&message=$encodedMessage'
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        canResend.value = false;
        resendTimer.value = 30;
        startResendTimer();
        getOtp.value = otp;
        otpController.value.text = "";
        print('OTP sent successfully: ${response.body}');
      } else {
        print('Failed to send OTP. Status: ${response.statusCode}');
      }
    } catch (e) {
      print('Error sending OTP: $e');
    }
  }
}