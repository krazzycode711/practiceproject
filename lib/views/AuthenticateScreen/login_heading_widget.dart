import 'package:flutter/cupertino.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';

import '../../controllers/AuthenticateScreenController.dart';
import '../../utils/image_path.dart';

class login_heading_widget extends GetView<AuthenticateScreenController> {
  const login_heading_widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              ImagePath.logoPng,
              width: 200.0,
              // height: 200.h,
            ),
            const SizedBox(height: 10.0),
            Text("WebXpress", style: WebxStyle.blackBold24),
            const SizedBox(height: 30.0),
          ],
        );
  }
}
