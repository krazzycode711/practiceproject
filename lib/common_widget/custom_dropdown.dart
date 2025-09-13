// ignore_for_file: must_be_immutable, unnecessary_null_comparison
import 'dart:developer';

import 'package:flutter/material.dart';
import '../utils/App_Colors.dart';
import '../utils/WebxStyle.dart';
import '../utils/app_string.dart';
import '../utils/meta_style.dart';

class CustomDropDown extends StatefulWidget {
  final String hint;
  final String headingTitle;
  final TextEditingController textController;
  final String noSearchItemText;
  final Color? selectedItemBackgroundColor;
  final TextStyle? dropDownTextStyle;
  final TextStyle? noItemTextStyle;
  final TextStyle? hintStyle;
  final List<dynamic> arrayList;
  final List<dynamic> originalArrayList;
  bool isLoading;
  dynamic valueKey;
  final Icon? suffixIconDown;
  final Icon? suffixIconUp;
  final bool isEditable;
  final AutovalidateMode? autoValidate;
  final String? Function(String?)? validator;
  final void Function(dynamic item)? onChanged;
  CustomDropDown(
      {Key? key,
      this.autoValidate,
      required this.headingTitle,
      this.validator,
      required this.arrayList,
      required this.originalArrayList,
      required this.valueKey,
      this.hint = "",
      required this.isLoading,
      required this.textController,
      this.noSearchItemText = AppString.noSearchItem,
      this.selectedItemBackgroundColor,
      this.isEditable = true,
      this.dropDownTextStyle,
      this.noItemTextStyle,
      this.hintStyle,
      this.suffixIconDown,
      this.suffixIconUp,
      this.onChanged})
      : super(key: key);

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  bool isData = true;
  dynamic selected;
  bool isExpanded = false;
  final FocusNode _focusNode = FocusNode();
  String? errorText;

  @override
  void initState() {
    log("Encode Model is ${widget.arrayList}");
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        clearInput();
        collapseDropDown();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.isEditable,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.headingTitle == null
              ? Container(height: 0)
              : Text(widget.headingTitle.toString(),
                  textAlign: TextAlign.left,
                  style: WebxStyle.blackBold18.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.0,
                  )),
          const SizedBox(height: 6.0),
          Container(
            decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                border: Border.all(
                    color:
                        isExpanded ? AppColors.blueColor : Colors.transparent,
                    width: 1.0)),
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    focusNode: _focusNode,
                    enabled: true,
                    autovalidateMode:
                        widget.autoValidate ?? AutovalidateMode.disabled,
                    validator: validateField,
                    enableInteractiveSelection: false,
                    controller: widget.textController,
                    textInputAction: TextInputAction.done,
                    onChanged: filterValue,
                    scrollPadding: const EdgeInsets.only(bottom: 100.00),
                    onFieldSubmitted: handleSubmitted,
                    onTap: toggle,
                    style: WebxStyle.blackBold16.copyWith(
                      fontSize: 12.0,
                      color: Theme.of(context).iconTheme.color,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                        enabled: widget.isEditable,
                        suffixIcon: getIcon(isExpanded),
                        fillColor: Colors.transparent,
                        border: isExpanded
                            ? MetaStyles.commonDDBorderActive(context)
                            : MetaStyles.commonDDBorderInActive(context),
                        enabledBorder: isExpanded
                            ? MetaStyles.commonDDBorderActive(context)
                            : MetaStyles.commonDDBorderInActive(context),
                        focusedBorder: isExpanded
                            ? MetaStyles.commonDDBorderActive(context)
                            : MetaStyles.commonDDBorderInActive(context),
                        errorBorder: isExpanded
                            ? MetaStyles.commonDDBorderActive(context)
                            : MetaStyles.commonDDBorderError,
                        focusedErrorBorder: isExpanded
                            ? MetaStyles.commonDDBorderActive(context)
                            : MetaStyles.commonDDBorderError,
                        errorStyle: TextStyle(
                          fontSize: isExpanded ? 0 : 14,
                        ),
                        disabledBorder:
                            MetaStyles.commonDDBorderDisable(context),
                        hintText: widget.hint,
                        hintStyle: widget.hintStyle ??
                            MetaStyles.commonHintStyle(context),
                        contentPadding: EdgeInsets.zero,
                        prefix: const Padding(
                            padding: EdgeInsets.only(left: 12.0))),
                  ),
                  if (isExpanded)
                    isData
                        ? widget.isLoading
                            ? Container(
                                width: MediaQuery.of(context).size.width,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(6),
                                      bottomRight: Radius.circular(6)),
                                  color: Colors.transparent,
                                ),
                                child: Align(
                                    alignment: Alignment.center,
                                    child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 16.0,
                                            top: 16,
                                            bottom: 12,
                                            right: 22),
                                        child: Center(
                                          child: SizedBox(
                                              width: 30,
                                              height: 30,
                                              child: CircularProgressIndicator(
                                                color: AppColors.blueColor
                                                    .withOpacity(0.3),
                                              )),
                                        ))))
                            // ignore: prefer_is_empty
                            : widget.arrayList.length == 0
                                ? Container(
                                    width: MediaQuery.of(context).size.width,
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(6),
                                          bottomRight: Radius.circular(6)),
                                      color: Colors.transparent,
                                    ),
                                    child: Align(
                                        alignment: Alignment.center,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 16.0,
                                              top: 16,
                                              bottom: 12,
                                              right: 22),
                                          child: Text(
                                            AppString.noRecordFound,
                                            style:
                                            WebxStyle.blackBold16.copyWith(
                                              color: Theme.of(context)
                                                  .iconTheme
                                                  .color
                                                  ?.withOpacity(0.6),
                                            ),
                                          ),
                                        )))
                                : Column(
                                    children: widget.arrayList.map((value) {
                                      return InkWell(
                                        onTap: () {
                                          widget.textController.text =
                                              value[widget.valueKey].toString();
                                          selected = value;
                                          widget.textController.selection =
                                              TextSelection.fromPosition(
                                                  TextPosition(
                                                      offset:
                                                          value[widget.valueKey]
                                                              .toString()
                                                              .length));
                                          handleSubmitted(value);
                                          setState(() {});
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.of(context).size.width,
                                          decoration: BoxDecoration(
                                            borderRadius: value[widget.valueKey]
                                                        .toString() ==
                                                    widget.arrayList
                                                        .last[widget.valueKey]
                                                        .toString()
                                                ? const BorderRadius.only(
                                                    bottomLeft:
                                                        Radius.circular(6),
                                                    bottomRight:
                                                        Radius.circular(6))
                                                : BorderRadius.circular(0),
                                            color: selected == value
                                                ? widget.selectedItemBackgroundColor ??
                                                    AppColors.blueColor
                                                        .withOpacity(0.1)
                                                : Colors.transparent,
                                          ),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 16.0,
                                                    top: 10,
                                                    bottom: 10,
                                                    right: 22),
                                                child: Text(
                                                  value[widget.valueKey]
                                                      .toString(),
                                                  textAlign: TextAlign.left,
                                                  style: widget
                                                          .dropDownTextStyle ??
                                                      WebxStyle.blackRegular16
                                                          .copyWith(
                                                        color: selected == value
                                                            ? AppColors
                                                                .blueColor
                                                            : Theme.of(context)
                                                                .iconTheme
                                                                .color
                                                                ?.withOpacity(
                                                                    0.6),
                                                      ),
                                                )),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  )
                        : SizedBox(
                            height: 40.0,
                            child: Center(
                              child: Text(
                                widget.noSearchItemText,
                                style: widget.noItemTextStyle,
                              ),
                            ),
                          ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  filterValue(value) {
    setState(() {
      isExpanded = true;
    });
    widget.textController.text = value;
    widget.textController.selection =
        TextSelection.fromPosition(TextPosition(offset: value.length));
    widget.arrayList.clear();
    if (value.length > 0) {
      for (var item in widget.originalArrayList) {
        if (item[widget.valueKey]
            .toString()
            .toLowerCase()
            .contains(value.toString().toLowerCase().trim())) {
          widget.arrayList.add(item);
        }
      }
      widget.arrayList.isNotEmpty ? isData = true : isData = false;
    } else {
      widget.arrayList.addAll(widget.originalArrayList);
      isData = true;
    }
    setState(() {});
  }

  getHeight(isNodata, filterLength, value) {
    return isExpanded
        ? !isNodata
            ? value / 2
            : filterLength * 48.0 > value
                ? value
                : filterLength * 48
        : 50;
  }

  getIcon(bool isExpanded) {
    return isExpanded
        ? InkWell(
            onTap: () {
              setExpansion(false);
            },
            child: widget.suffixIconUp ??
                const Icon(
                  Icons.keyboard_arrow_up,
                  size: 24.0,
                  color: AppColors.blueColor,
                ),
          )
        : InkWell(
            onTap: () {
              setExpansion(true);
            },
            child: widget.suffixIconDown ??
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 24.0,
                  color: Theme.of(context).iconTheme.color?.withOpacity(0.4),
                ),
          );
  }

  setExpansion(value) {
    isExpanded = value;
    setState(() {});
  }

  void handleSubmitted(value) {
    if (!widget.originalArrayList.contains(value)) {}
    widget.onChanged!(value);
    FocusScope.of(context).unfocus();
    clearInput();
    collapseDropDown();
  }

  void expandDropDown() {
    setState(() {
      isExpanded = true;
    });
  }

  void toggle() {
    if (isExpanded) {
      clearInput();
    } else {
      if (widget.textController.text.toString().trim().isEmpty) {
        setState(() {
          widget.arrayList.clear();
          widget.arrayList.addAll(widget.originalArrayList);
        });
      }
    }
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  void clearInput() {
    var searchedItems = widget.originalArrayList
        .where((item) =>
            item[widget.valueKey].toString().toLowerCase().trim() ==
            widget.textController.text.toString().toLowerCase().trim())
        .toList();
    if (searchedItems.isEmpty) {
      setState(() {
        widget.textController.clear();
      });
    }
  }

  void collapseDropDown() {
    setState(() {
      isExpanded = false;
    });
  }

  String? validateField(value) {
    if (widget.isEditable) {
      var searchedItems = widget.originalArrayList
          .where((item) =>
              item[widget.valueKey].toString().toLowerCase().trim() ==
              value.toString().toLowerCase().trim())
          .toList();
      if (searchedItems.isEmpty) {
        value = null;
      }
      return widget.validator == null ? null : widget.validator!(value);
    } else {
      return null;
    }
  }
}
