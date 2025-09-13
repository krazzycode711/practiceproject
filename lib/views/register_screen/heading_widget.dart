import 'package:flutter/material.dart';
import '../../utils/WebxStyle.dart';
import '../../utils/app_string.dart';

class RegisterHeadingWidget extends StatelessWidget {
  const RegisterHeadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppString.welcomeToVelocity,
          style: WebxStyle.blackBold24,
        ),
        SizedBox(height: 10.0),
        Text(
          AppString.pleaseRegisterWithYourTenantId,
          textAlign: TextAlign.center,
          style: WebxStyle.blackRegular16,
        ),
        SizedBox(height: 22.0),
      ],
    );
  }
}
