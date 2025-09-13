import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/utils/AppUrls.dart';

import '../../controllers/AuthenticateScreenController.dart';
import '../../utils/Img.dart';
import '../../utils/image_path.dart';
import '../../utils/my_text.dart';
import '../../utils/preference_constant.dart';
import '../../utils/preference_utils.dart';

class LoginSimpleGreenRoute extends GetView<AuthenticateScreenController> {
  const LoginSimpleGreenRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Container(height: 25),
                Container(
                  child: Image.asset(
                    Img.get('webxpress.png'),
                    color: Colors.indigo[600],
                  ),
                  width: 200,
                  height: 80,
                ),
                Container(height: 5),
                Text(
                  "Welcome to WebXpress",
                  style: MyText.title(context)!.copyWith(
                      color: Colors.blue[700], fontWeight: FontWeight.bold),
                ),
                Container(height: 5),
                Text(
                  "Sign in to continue",
                  style: MyText.subhead(context)!.copyWith(
                    color: Colors.blueGrey[300],
                  ),
                ),
                Container(height: MediaQuery.of(context).size.height - 500),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("USERNAME",
                      style: MyText.caption(context)!.copyWith(
                          color: Colors.blueGrey[200])),
                ),
                TextField(
                  keyboardType: TextInputType.text,
                  style: TextStyle(color: Colors.blueGrey[700]),
                  controller: controller.userIDController.value,
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.blueGrey[400]!, width: 1),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.blueGrey[400]!, width: 2),
                    ),
                  ),
                ),
                Container(height: 25),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("PASSWORD",
                      style: MyText.caption(context)!.copyWith(
                          color: Colors.blueGrey[200])),
                ),
                TextField(
                  keyboardType: TextInputType.text,
                  obscureText: controller.obscureText.value,
                  style: TextStyle(color: Colors.blueGrey[700]),
                  controller: controller.passwordController.value,
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.blueGrey[400]!, width: 1),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.blueGrey[400]!, width: 2),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.obscureText.value
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        controller.obscureText.value =
                        !controller.obscureText.value;
                      },
                    ),
                  ),
                ),
                Container(height: 25),
                Container(
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        shape: RoundedRectangleBorder(
                            borderRadius: new BorderRadius.circular(20))),
                    child: Text("S I G N  I N",
                        style: TextStyle(color: Colors.white)),
                    onPressed: () async {
                      await controller.loginAPI(context);
                    },
                  ),
                ),
                Container(
                  child: TextButton(
                    style: TextButton.styleFrom(
                        foregroundColor: Colors.transparent),
                    child: Text(
                      "Remember password?",
                      style: TextStyle(color: Colors.green[300]),
                    ),
                    onPressed: () {},
                  ),
                ),
                // Remove the Expanded widget here
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Row(
                children: [
                  Expanded(
                      child: Text("Webxpress Pvt. Ltd.", style: TextStyle(fontSize: 15),)),
                  InkWell(
                      onTap: () {
                        print("Icon Tapped");
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("information"),
                              content: SizedBox(
                                  height: 100,
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      const Text("Webxpress"),
                                      Text("App Version ${controller.appVersion.value} - ${AppUrls.AppStatus}"),
                                      Text("Webxpress Pvt. Ltd."),
                                    ],
                                  )),
                            );
                          },
                        );
                      },
                      child: const Icon(
                        Icons.info,
                        color: Colors.black45,
                        size: 25,
                      ))
                ],
              ),
            ),
          )
        ],
      ),
    ));
  }
}
