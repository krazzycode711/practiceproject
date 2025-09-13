import 'package:flutter/material.dart';
import 'App_Colors.dart';
import 'WebxStyle.dart';


class MetaStyles {
  // ---------- Common FormField Hint Style ------------
  static TextStyle commonHintStyle(context) => TextStyle(
        color: Theme.of(context).iconTheme.color?.withOpacity(0.6),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      );
  // ---------- Common Input Border Style ------
  static OutlineInputBorder commonOutLineBorder(context) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(6.0),
        borderSide: BorderSide(
          color: Theme.of(context).iconTheme.color?.withOpacity(0.6) ??
              Colors.black.withOpacity(0.4),
          width: 1,
        ),
      );

  // ---------- Common Focus Border Style ------
  static OutlineInputBorder commonFocusBorder(context) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(6.0),
        borderSide: BorderSide(
          color: Theme.of(context).iconTheme.color?.withOpacity(0.6) ??
              Colors.black.withOpacity(0.4),
          width: 1,
        ),
      );
  static OutlineInputBorder commonFocusRoundBorder(context) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(6.0),
        borderSide: BorderSide(
          color: Theme.of(context).iconTheme.color?.withOpacity(0.6) ??
              Colors.black.withOpacity(0.4),
          width: 1,
        ),
      );

//  Common Outline Blue Border
  static OutlineInputBorder commonOutLineBlueBorder(context) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(6.0),
        borderSide: BorderSide(
          color: Theme.of(context).iconTheme.color?.withOpacity(0.6) ??
              Colors.black.withOpacity(0.4),
          width: 1,
        ),
      );

  // ---------- Common Error Border Style ------
  static OutlineInputBorder commonErrorBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(6.0),
    borderSide: BorderSide(
        color: AppColors.redColor.withOpacity(0.4),
        width: 2,
        style: BorderStyle.solid),
  );

  static OutlineInputBorder commonErrorRoundBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(6.0),
    borderSide: BorderSide(
      color: AppColors.redColor.withOpacity(0.4),
      width: 2,
    ),
  );

  // ----------- Common Dropdown(DD) Outline Active Border -----------
  static OutlineInputBorder commonDDBorderInActive(context) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(6.0),
        borderSide: BorderSide(
          color: Theme.of(context).iconTheme.color?.withOpacity(0.6) ??
              Colors.black.withOpacity(0.4),
          width: 1,
        ),
      );

  // ----------- Common Dropdown(DD) Outline In Active Border -----------
  static OutlineInputBorder commonDDBorderActive(context) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(6.0),
        borderSide: BorderSide(
          color: Theme.of(context).iconTheme.color?.withOpacity(0.6) ??
              Colors.black.withOpacity(0.4),
          width: 1,
        ),
      );

  // ----------- Common Dropdown(DD) Outline Border for Error-----------
  static OutlineInputBorder commonDDBorderError = OutlineInputBorder(
      borderRadius: BorderRadius.circular(6.0),
      borderSide:
          BorderSide(color: AppColors.redColor.withOpacity(0.4), width: 2));

  // ----------- Common Dropdown(DD) Outline Border for Error-----------
  static OutlineInputBorder commonDDBorderDisable(context) =>
      OutlineInputBorder(
          borderRadius: BorderRadius.circular(6.0),
          borderSide: BorderSide(
              color: Theme.of(context).iconTheme.color?.withOpacity(0.6) ??
                  Colors.black.withOpacity(0.4),
              width: 1));

  // ---------- Common DropDown FormField Hint Style ------------
  static TextStyle commonDropDownPopTextStyle(context) => TextStyle(
      color: Theme.of(context).iconTheme.color?.withOpacity(0.6) ??
          Colors.black.withOpacity(0.4),
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.2);

  static BoxDecoration borderedContainer =
      BoxDecoration(border: Border.all(width: 1, color: Colors.red));

  static InputDecoration calendarTextField(context) => InputDecoration(
        suffixIcon: const Icon(
          Icons.calendar_today_outlined,
        ),
        focusColor: AppColors.blueColor,
        fillColor: Colors.transparent,
        filled: true,
        border: MetaStyles.commonOutLineBorder(context),
        focusedBorder: MetaStyles.commonFocusBorder(context),
        enabledBorder: MetaStyles.commonOutLineBorder(context),
        errorBorder: MetaStyles.commonErrorBorder,
        hintStyle: WebxStyle.blackRegular14,
        contentPadding: const EdgeInsets.all(12.0),
        disabledBorder: MetaStyles.commonDDBorderDisable(context),
      );
}
