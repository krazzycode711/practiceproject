// ignore_for_file: library_private_types_in_public_api
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../utils/App_Colors.dart';
import '../utils/WebxStyle.dart';
import '../utils/meta_style.dart';
import 'expansion_widget.dart';


class CustomCalendarTextField extends StatefulWidget {
  const CustomCalendarTextField(
      {Key? key,
        this.headingText,
        this.activeDate,
        this.initialDate,
        this.lastDate,
        this.validation,
        this.onChange,
        this.hintText = "DD/MM/YYYY",
        this.suffixIcon,
        this.autoValidate,
        required this.controller,
        this.initalValue,
        this.isEnabled = true})
      : super(key: key);

  final DateTime? activeDate;
  final DateTime? initialDate;
  final DateTime? lastDate;
  final String? Function(String?)? validation;
  final void Function(String)? onChange;
  final String? hintText;
  final IconData? suffixIcon;
  final AutovalidateMode? autoValidate;
  final TextEditingController controller;
  final String? initalValue;
  final bool isEnabled;
  final String? headingText;

  @override
  _CustomCalendarTextFieldState createState() =>
      _CustomCalendarTextFieldState();
}

class _CustomCalendarTextFieldState extends State<CustomCalendarTextField> {
  DateTime? selectedCalendarDate;
  bool isExpanded = false;
  late final TextEditingController _textEditingController;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _textEditingController = widget.controller;
    _selectedDate = DateTime.now();
    _textEditingController.text = DateFormat("dd/MM/yyyy").format(_selectedDate!);
    _textEditingController.addListener(() {
      widget.onChange?.call(_textEditingController.text);
    });

    setState(() {
      // ignore: unused_local_variable
      DateTime activeDate = widget.activeDate ?? DateTime.now();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _expandCalendar() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  Widget _tableCalendar() {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0, right: 4),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _calendar(),
          ),
        ],
      ),
    );
  }

  /*Widget _calendar() {
    final calendar = CalendarDatePicker2Config(
      selectedDayHighlightColor: AppColors.blueColor.withOpacity(0.8),
      weekdayLabels: ['S', 'M', 'T', 'W', 'T', 'F', 'S'],
      firstDate: widget.initialDate ?? _initialCalendarDate,
      lastDate: widget.lastDate ?? _lastCalendarDate,
      weekdayLabelTextStyle: WebxStyle.blackBold16,
      firstDayOfWeek: 1,
      lastMonthIcon: const Icon(Icons.chevron_left, color: AppColors.blueColor),
      nextMonthIcon:
      const Icon(Icons.chevron_right, color: AppColors.blueColor),
      controlsHeight: 50,
      controlsTextStyle: WebxStyle.blackBold16.copyWith(fontSize: 16.0),
      dayTextStyle: WebxStyle.blackRegular14.copyWith(
        fontWeight: FontWeight.w500,
      ),
      todayTextStyle: WebxStyle.blackRegular14.copyWith(
        fontWeight: FontWeight.w500,
      ),
      disabledDayTextStyle: const TextStyle(
        color: Colors.grey,
      ),
      selectedDayTextStyle: WebxStyle.blackBold14,
    );
    return CalendarDatePicker2(
      config: calendar,
      initialValue: [_selectedDate],
      onValueChanged: (List value) {
        String date = DateFormat("dd/MM/yyyy").format(value[0]);
        setState(() {
          _textEditingController.text = date;
          _selectedDate = value[0];
          isExpanded = false;
        });
      },
    );
  }*/

  Widget _calendar() {
    final calendar = CalendarDatePicker2Config(
      selectedDayHighlightColor: AppColors.blueColor.withOpacity(0.8),
      weekdayLabels: ['S', 'M', 'T', 'W', 'T', 'F', 'S'],
      firstDate: DateTime(2000), // Set the earliest date to allow back-date selection
      lastDate: DateTime.now(), // Prevent future dates
      weekdayLabelTextStyle: WebxStyle.blackBold16,
      firstDayOfWeek: 1,
      lastMonthIcon: const Icon(Icons.chevron_left, color: AppColors.blueColor),
      nextMonthIcon: const Icon(Icons.chevron_right, color: AppColors.blueColor),
      controlsHeight: 50,
      controlsTextStyle: WebxStyle.blackBold16.copyWith(fontSize: 16.0),
      dayTextStyle: WebxStyle.blackRegular14.copyWith(
        fontWeight: FontWeight.w500,
      ),
      todayTextStyle: WebxStyle.blackRegular14.copyWith(
        fontWeight: FontWeight.w500,
      ),
      disabledDayTextStyle: const TextStyle(
        color: Colors.grey,
      ),
      selectedDayTextStyle: WebxStyle.blackBold14,
    );

    return CalendarDatePicker2(
      config: calendar,
      initialValue: [_selectedDate],
      onValueChanged: (List value) {
        String date = DateFormat("dd/MM/yyyy").format(value[0]);
        setState(() {
          _textEditingController.text = date;
          _selectedDate = value[0];
          isExpanded = false;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        widget.headingText == null
            ? Container(height: 0)
            : Text(
          widget.headingText.toString(),
          textAlign: TextAlign.left,
          style: WebxStyle.blackBold18.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 16.0,
          ),
        ),
        const SizedBox(height: 6.0),
        TextFormField(
          enabled: widget.isEnabled,
          controller: _textEditingController,
          readOnly: true,
          autovalidateMode: widget.autoValidate,
          onTap: _expandCalendar,
          validator: widget.validation,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12.0,
            color: widget.isEnabled
                ? Theme.of(context).iconTheme.color
                : AppColors.blueColor,
          ),
          decoration: MetaStyles.calendarTextField(context).copyWith(
            prefix: const Padding(padding: EdgeInsets.only(left: 12.0)),
            contentPadding: EdgeInsets.zero,
            hintText: widget.hintText,
            hintStyle: WebxStyle.blackRegular16.copyWith(fontSize: 16.0),
            suffixIcon: Padding(
              padding: const EdgeInsets.all(10.00),
              child: Icon(
                Icons.calendar_month_rounded,
                color: Theme.of(context).iconTheme.color?.withOpacity(0.6),
              ),
            ),
            focusedBorder: isExpanded
                ? MetaStyles.commonDDBorderActive(context)
                : MetaStyles.commonOutLineBorder(context),
          ),
        ),
        ExpandedSection(
          expand: isExpanded,
          child: Column(
            children: [
              _calendarCard(),
              const SizedBox(height: 10.0),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      isExpanded = false; // Collapse the calendar
                    });
                  },
                  child: Text(
                    "ok",
                    style: WebxStyle.blackBold16.copyWith(
                      color: AppColors.blueColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }


  Widget _calendarCard() {
    return Column(
      children: <Widget>[
        const SizedBox(
          height: 10,
        ),
        Card(
          elevation: 0.0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
            side: BorderSide(
                color: AppColors.blueColor.withOpacity(0.6), width: 2.0),
          ),
          child: _tableCalendar(),
        ),
      ],
    );
  }
}
