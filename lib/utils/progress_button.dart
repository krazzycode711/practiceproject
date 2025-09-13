import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import '../utils/App_Colors.dart';
import 'my_colors.dart';

class CustomProgressButton extends StatelessWidget {
  final String btnText;
  final Color? color;
  final double? height;
  final double? width;
  final bool? hide;
  final Future<dynamic> Function() onTap;
  const CustomProgressButton(
      {super.key,
      required this.btnText,
      this.color,
      this.height,
      this.width,
      this.hide,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return EasyButton(
      type: EasyButtonType.elevated,
      idleStateWidget: Text(
        btnText.toString(),
        style: const TextStyle(fontSize: 16.0,color: AppColors.whiteColor,),
      ),
      loadingStateWidget: const LinearProgressIndicator(
        // strokeWidth: 3.0,
        valueColor: AlwaysStoppedAnimation<Color>(
          Colors.white,
        ),
      ),
      useEqualLoadingStateWidgetDimension: false,
      useWidthAnimation: false,
      width: width ?? double.infinity,
      height: height ?? 40.0,
      borderRadius: 4.0,
      elevation: 2.0,
      buttonColor: hide == true
          ? MyColors.primaryDark.withOpacity(0.3)
          : color ?? MyColors.primaryDark,
      onPressed: onTap,
    );
  }
}
