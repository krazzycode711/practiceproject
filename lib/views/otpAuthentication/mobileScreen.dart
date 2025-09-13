import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

import '../../controllers/mobileController.dart';
import '../../utils/AppUrls.dart';
import '../../utils/Img.dart';
import '../../utils/app_string.dart';
import '../../utils/progress_button.dart';

class MobileScreen extends GetView<MobileController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main content
            SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  Container(
                    child: Image.asset(
                      Img.get('webxpress.png'),
                      color: Colors.indigo[600],
                    ),
                    width: 200,
                    height: 80,
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    "Enter your mobile number",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "We will send you a verification code",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    decoration: const InputDecoration(
                      labelText: 'Mobile Number',
                      border: OutlineInputBorder(),
                      prefixText: '+91 ',
                    ),
                    onChanged: (val) => controller.mobileNumber.value = val,
                  ),
                  const SizedBox(height: 20),
                  CustomProgressButton(
                    btnText: AppString.cont,
                    width: double.infinity / 1.5,
                    onTap: () async {
                      await controller.onNextPressed();
                    },
                  ),
                  const SizedBox(height: 80), // Space for bottom info
                ],
              ),
            ),

            // Bottom info
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Webxpress Pvt. Ltd.",
                        style: TextStyle(fontSize: 15),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Information"),
                              content: SizedBox(
                                height: 100,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("Webxpress"),
                                    Text(
                                      "App Version ${controller.appVersion.value} - ${AppUrls.AppStatus}",
                                    ),
                                    const Text("Webxpress Pvt. Ltd."),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: const Icon(
                        Icons.info,
                        color: Colors.black45,
                        size: 25,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
