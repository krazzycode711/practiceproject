import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/App_Colors.dart';
import '../utils/WebxStyle.dart';
import '../utils/meta_style.dart';

class CustomTextField extends StatelessWidget {
  final String? headingTitle;
  final String? hintText;
  final String? lableText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool readOnly;
  final void Function()? onTap;
  final Color? labelColor;
  final String? initialValue;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final void Function(String)? onFieldSubmitted;
  final void Function(String)? onChanged;
  final bool autofocus;
  final Widget? prefixIcon;
  final TextStyle? style;
  final int? maxLength;
  final AutovalidateMode? autovalidateMode;
  final void Function()? obscureTextTap;
  final bool isObscureText;
  final int? maxLines;
  final bool enabled;
  final FocusNode? focusNode; // Add focusNode property
  final void Function(bool)? onFocusChange;

  const CustomTextField(
      {super.key,
      this.headingTitle,
      this.hintText,
      this.readOnly = false,
      this.obscureText = false,
      this.onTap,
      this.prefixIcon,
      this.onSaved,
      this.initialValue,
      this.textInputAction,
      this.lableText,
      this.labelColor,
      this.controller,
      this.validator,
      this.keyboardType,
      this.suffixIcon,
      this.onFieldSubmitted,
      this.onChanged,
      this.autofocus = false,
      this.enabled = true,
      this.style,
      this.maxLength,
      this.maxLines = 1,
      this.autovalidateMode,
      this.isObscureText = false,
      this.obscureTextTap,
      this.focusNode,
      this.onFocusChange,});

  @override
  Widget build(BuildContext context) {

    focusNode?.addListener(() {
      if (onFocusChange != null) {
        onFocusChange!(focusNode!.hasFocus);
      }
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        headingTitle == null
            ? Container(height: 0)
            : Text(headingTitle.toString(),
                textAlign: TextAlign.left,
                style: WebxStyle.blackBold18.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.0,
                )),
        const SizedBox(height: 6.0),
        TextFormField(
          cursorColor: Get.isDarkMode
              ? AppColors.whiteColor
              : Theme.of(context).primaryColor,
          style: style ??
              WebxStyle.blackBold16.copyWith(
                fontSize: 12.0,
                color: Theme.of(context).iconTheme.color,
                fontWeight: FontWeight.w500,
              ),
          maxLength: maxLength,
          maxLines: maxLines,
          decoration: InputDecoration(
            labelText: lableText,
            enabled: enabled,
            labelStyle: TextStyle(
              color:
                  Get.isDarkMode ? AppColors.whiteColor : AppColors.blackColor,
            ),
            counterStyle: const TextStyle(
              color: AppColors.blackColor,
            ),
            contentPadding: maxLines! > 2
                ? const EdgeInsets.only(top: 20, bottom: 0.2, left: 14.0)
                : const EdgeInsets.only(top: 0.2, bottom: 0.2, left: 14.0),
            hintText: hintText,
            hintStyle: MetaStyles.commonHintStyle(context),
            counterText: "",
            prefixIcon: prefixIcon,
            suffixIcon: isObscureText
                ? InkWell(
                    onTap: obscureTextTap,
                    child: Icon(
                      obscureText
                          ? Icons.visibility_rounded
                          : Icons.visibility_off_rounded,
                      color: Get.isDarkMode
                          ? AppColors.whiteColor.withOpacity(0.4)
                          : AppColors.blackColor.withOpacity(0.4),
                    ))
                : suffixIcon,
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: Get.isDarkMode
                    ? AppColors.whiteColor.withOpacity(0.4)
                    : AppColors.blackColor.withOpacity(0.4),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Get.isDarkMode
                    ? AppColors.whiteColor.withOpacity(0.4)
                    : AppColors.blackColor.withOpacity(0.4),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Get.isDarkMode
                    ? AppColors.whiteColor.withOpacity(0.4)
                    : AppColors.blackColor.withOpacity(0.4),
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: AppColors.redColor.withOpacity(0.6),
              ),
            ),
          ),
          textInputAction: textInputAction,
          keyboardType: keyboardType,
          onSaved: onSaved,
          obscureText: obscureText,
          initialValue: initialValue,
          validator: validator,
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          onFieldSubmitted: onFieldSubmitted,
          onChanged: onChanged,
          autofocus: autofocus,
          autovalidateMode: autovalidateMode,
          focusNode: focusNode,
        ),
      ],
    );
  }
}
