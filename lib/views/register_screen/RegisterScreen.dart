import 'package:flutter/material.dart';

import 'bottom_widget.dart';
import 'heading_widget.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        appBar: null,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.0),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RegisterHeadingWidget(),
                RegisterBottomWidget(),
              ],
            ),
          ),
        ));
  }
}
