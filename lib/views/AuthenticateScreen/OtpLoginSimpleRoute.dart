import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:webxpertvelocity/controllers/OtpScreenController.dart';

import '../../utils/Img.dart';

class OtpLoginSimpleRoute extends GetView<OtpScreenController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App Logo
                Container(
                  child: Image.asset(
                    Img.get('webxpress.png'),
                    color: Colors.indigo[600],
                  ),
                  width: 200,
                  height: 80,
                ),
                const SizedBox(height: 30),
                const Text(
                  "Verify OTP",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "We've sent a 6-digit code to your mobile number.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 30),
                PinCodeTextField(
                  appContext: context,
                  length: 6,
                  controller: controller.otpController.value,
                  keyboardType: TextInputType.number,
                  animationType: AnimationType.fade,
                  enableActiveFill: true,
                  autoDismissKeyboard: true,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(10),
                    fieldHeight: 55,
                    fieldWidth: 45,
                    activeFillColor: Colors.white,
                    selectedFillColor: Colors.white,
                    inactiveFillColor: Colors.white,
                    inactiveColor: Colors.grey.shade300,
                    selectedColor: Colors.blueAccent,
                    activeColor: Colors.blueAccent,
                  ),
                  animationDuration: const Duration(milliseconds: 300),
                  onChanged: (value) => controller.validateOtp(value),
                ),
                const SizedBox(height: 30),
                Obx(() => ElevatedButton(
                  onPressed: controller.isOtpValid.value
                      ? () => controller.submitOtp()
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    disabledBackgroundColor: Colors.grey.shade300,
                    minimumSize: const Size(double.infinity, 50),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Verify OTP",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                )),

                const SizedBox(height: 20),

                Obx(() => TextButton(
                  onPressed: controller.canResend.value
                      ? controller.resendOtp
                      : null,
                  child: Text(
                    controller.canResend.value
                        ? "Resend OTP"
                        : "Resend in ${controller.resendTimer.value}s",
                    style: TextStyle(
                      fontSize: 16,
                      color: controller.canResend.value
                          ? Colors.blue
                          : Colors.grey,
                    ),
                  ),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
