import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/App_Colors.dart';
import '../utils/WebxStyle.dart';
import '../utils/app_string.dart';
import '../utils/meta_style.dart';

class CustomSearchableDropDown extends StatefulWidget {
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
  final Function(String?)? callApi;
  final dynamic valueKey;
  final String? labelKey;                           // 👈 NEW
  final String Function(dynamic item)? labelBuilder; // 👈 NEW
  final Icon? suffixIconDown;
  final Icon? suffixIconUp;
  final bool isEditable;
  final AutovalidateMode? autoValidate;
  final String? Function(String?)? validator;
  final void Function(dynamic item)? onChanged;

  CustomSearchableDropDown({
    Key? key,
    this.autoValidate,
    required this.headingTitle,
    this.validator,
    required this.arrayList,
    required this.originalArrayList,
    required this.valueKey,
    this.labelKey,          // 👈 NEW
    this.labelBuilder,      // 👈 NEW
    this.hint = "",
    required this.isLoading,
    required this.textController,
    required this.callApi,
    this.noSearchItemText = AppString.noSearchItem,
    this.selectedItemBackgroundColor,
    this.isEditable = true,
    this.dropDownTextStyle,
    this.noItemTextStyle,
    this.hintStyle,
    this.suffixIconDown,
    this.suffixIconUp,
    this.onChanged,
  }) : super(key: key);

  @override
  State<CustomSearchableDropDown> createState() =>
      _CustomSearchableDropDownState();
}

class _CustomSearchableDropDownState extends State<CustomSearchableDropDown> {
  bool isData = true;
  dynamic selected;
  bool isExpanded = false;
  final FocusNode _focusNode = FocusNode();
  String? errorText;

  @override
  void initState() {
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus && selected != null) {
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
          widget.headingTitle.isEmpty
              ? const SizedBox.shrink()
              : Text(
            widget.headingTitle,
            textAlign: TextAlign.left,
            style: WebxStyle.blackBold18.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 14.0,
            ),
          ),
          const SizedBox(height: 6.0),
          Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: const BorderRadius.all(Radius.circular(8.0)),
              border: Border.all(
                color: isExpanded ? AppColors.blueColor : Colors.transparent,
                width: 1.0,
              ),
            ),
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
                      fontSize: 14.0,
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
                        fontSize: isExpanded ? 0 : 12,
                      ),
                      disabledBorder:
                      MetaStyles.commonDDBorderDisable(context),
                      hintText: widget.hint,
                      hintStyle:
                      widget.hintStyle ?? MetaStyles.commonHintStyle(context),
                      contentPadding: EdgeInsets.zero,
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 12.0),
                      ),
                    ),
                  ),

                  // Dropdown list
                  if (isExpanded && widget.textController.text.length >= 3)
                    widget.isLoading
                        ? _buildLoading(context)
                        : widget.arrayList.isEmpty
                        ? _buildNoData(context)
                        : Column(
                      children: widget.arrayList.map((value) {
                        return InkWell(
                          onTap: () {
                            // what to show in input after selecting
                            final displayText = _getDisplayText(value);
                            widget.textController.text = displayText;
                            selected = value;

                            widget.textController.selection =
                                TextSelection.fromPosition(
                                  TextPosition(offset: displayText.length),
                                );

                            handleSubmitted(value);
                            setState(() {});
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              borderRadius: value[widget.valueKey]
                                  .toString() ==
                                  widget.arrayList.last[widget.valueKey]
                                      .toString()
                                  ? const BorderRadius.only(
                                  bottomLeft: Radius.circular(6),
                                  bottomRight: Radius.circular(6))
                                  : BorderRadius.circular(0),
                              color: selected == value
                                  ? widget.selectedItemBackgroundColor ??
                                  AppColors.blueColor.withOpacity(0.1)
                                  : Colors.transparent,
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 16.0,
                                  top: 10,
                                  bottom: 10,
                                  right: 22,
                                ),
                                child: Text(
                                  _getDisplayText(value),
                                  textAlign: TextAlign.left,
                                  style: widget.dropDownTextStyle ??
                                      WebxStyle.blackRegular16.copyWith(
                                        color: selected == value
                                            ? AppColors.blueColor
                                            : Theme.of(context)
                                            .iconTheme
                                            .color
                                            ?.withOpacity(0.6),
                                      ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading(BuildContext context) => Container(
    width: MediaQuery.of(context).size.width,
    decoration: const BoxDecoration(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(6),
        bottomRight: Radius.circular(6),
      ),
      color: Colors.transparent,
    ),
    child: const Padding(
      padding: EdgeInsets.all(16),
      child: Center(child: CircularProgressIndicator()),
    ),
  );

  Widget _buildNoData(BuildContext context) => Container(
    width: MediaQuery.of(context).size.width,
    decoration: const BoxDecoration(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(6),
        bottomRight: Radius.circular(6),
      ),
      color: Colors.transparent,
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        AppString.noRecordFound,
        style: WebxStyle.blackBold16.copyWith(
          color: Theme.of(context).iconTheme.color?.withOpacity(0.6),
        ),
      ),
    ),
  );

  /// ✅ Centralized display logic
  String _getDisplayText(dynamic value) {
    if (widget.labelBuilder != null) {
      return widget.labelBuilder!(value);
    } else if (widget.labelKey != null &&
        value[widget.labelKey] != null &&
        value[widget.labelKey].toString().isNotEmpty) {
      return value[widget.labelKey].toString();
    } else {
      return value[widget.valueKey].toString();
    }
  }

  // --- other methods (filterValue, toggle, collapse, etc) remain unchanged ---

  filterValue(value) async {
    if (value.length >= 3) {
      setState(() => isExpanded = true);
      await apiCallFun(value);
      setState(() {});
      widget.textController.text = value;
      widget.textController.selection =
          TextSelection.fromPosition(TextPosition(offset: value.length));
      widget.arrayList.clear();

      if (value.isNotEmpty) {
        for (var item in widget.originalArrayList) {
          if (item[widget.valueKey]
              .toString()
              .toLowerCase()
              .contains(value.toString().toLowerCase().trim())) {
            widget.arrayList.add(item);
          }
        }
        isData = widget.arrayList.isNotEmpty;
      } else {
        widget.arrayList.addAll(widget.originalArrayList);
        isData = true;
      }
      setState(() {});
    } else {
      setState(() {
        isExpanded = false;
        widget.arrayList.clear();
      });
    }
  }

  getIcon(bool isExpanded) {
    return isExpanded
        ? InkWell(
      onTap: () => setExpansion(false),
      child: widget.suffixIconUp ??
          const Icon(Icons.keyboard_arrow_up,
              size: 24.0, color: AppColors.blueColor),
    )
        : InkWell(
      onTap: () => setExpansion(true),
      child: widget.suffixIconDown ??
          Icon(Icons.keyboard_arrow_down,
              size: 24.0,
              color: Theme.of(context).iconTheme.color?.withOpacity(0.4)),
    );
  }

  setExpansion(value) {
    isExpanded = value;
    setState(() {});
  }

  void handleSubmitted(value) {
    widget.onChanged?.call(value);
    FocusScope.of(context).unfocus();
    clearInput();
    collapseDropDown();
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
    setState(() => isExpanded = !isExpanded);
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
    setState(() => isExpanded = false);
  }

  String? validateField(value) {
    if (widget.isEditable) {
      var searchedItems = widget.originalArrayList
          .where((item) =>
      item[widget.valueKey].toString().toLowerCase().trim() ==
          value.toString().toLowerCase().trim())
          .toList();
      if (searchedItems.isEmpty) value = null;
      return widget.validator?.call(value);
    }
    return null;
  }

  apiCallFun(value) {
    return widget.callApi != null ? widget.callApi!(value) : "";
  }
}
