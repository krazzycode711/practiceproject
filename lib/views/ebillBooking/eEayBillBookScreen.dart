import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

import '../../common_widget/custom_searchable_dropdown.dart';
import '../../controllers/ebBookController.dart';
import '../../model/ebDynamicField.dart';
import '../../utils/App_Colors.dart';
import '../../utils/WebxStyle.dart';
import '../../utils/app_bar_widget.dart';
import '../../utils/app_string.dart';

class EbBookScreen extends GetView<EbBookController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(
        titleText: AppString.ebBooking,
      ),
      body: Obx(() => Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller.pageController,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.pages.length,
              itemBuilder: (context, index) {
                return Form(
                  key: controller.formKeys[index],
                  child: ListView(
                    padding: EdgeInsets.all(16),
                    children: controller.pages[index]
                        .map((field) => buildField(field, controller))
                        .toList(),
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (controller.currentPage.value > 0)
                ElevatedButton(
                  onPressed: controller.previousPage,
                  child: Text("Previous"),
                ),
              ElevatedButton(
                onPressed: controller.nextPage,
                child: Text(
                  controller.currentPage.value == controller.pages.length - 1
                      ? "Submit"
                      : "Next",
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      )),
    );
  }

  Widget buildField(EbDynamicField field, EbBookController controller) {
    switch (field.type) {
    // Static dropdown (like "Paybase Type")
      case 'Staticdropdown':
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Obx(() {
            final dropdownList = controller.apiDropdownMap[field.name] ?? [];
            print("Paybase List :${dropdownList.length}");
            if ((controller.formData[field.name] == null || controller.formData[field.name] == '') &&
                controller.defaultBillingPartyName.isNotEmpty) {
              final defaultValue = dropdownList.firstWhereOrNull((item) =>
              (item['label'] ?? '').toLowerCase().trim() ==
                  controller.defaultBillingPartyName.toLowerCase().trim());

              if (defaultValue != null) {
                controller.formData[field.name] = defaultValue['value'];
                controller.textControllers[field.name]?.text = defaultValue['label'] ?? '';
              }
            }

            final currentValue = controller.formData[field.name];
            final selectedItem = dropdownList.firstWhereOrNull((item) => item['value'] == currentValue);

            return DropdownSearch<Map<String, String>>(
              items: dropdownList,
              itemAsString: (item) => item['label'] ?? '',
              selectedItem: selectedItem,
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  labelText: field.label,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: Theme.of(Get.context!).dividerColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: Theme.of(Get.context!).primaryColor,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              onChanged: field.disable
                  ? null
                  : (value) {
                controller.formData[field.name] = value?['value'] ?? '';
                controller.textControllers[field.name]?.text = value?['label'] ?? '';
              },
              popupProps: const PopupProps.menu(
                showSearchBox: true,
                fit: FlexFit.loose,
              ),
              validator: (value) {
                for (var rule in field.validations) {
                  if (rule['name'] == 'required' &&
                      (value == null || (value['value']?.toString().isEmpty ?? true))) {
                    return rule['message'];
                  }
                }
                return null;
              },
            );
          }),
        );
      case 'dropdown':
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Obx(() {
            final dropdownList = controller.apiDropdownMap[field.name] ?? [];

            // Set initial default only for `fromTrdName` once
            if (field.name == 'fromTrdName' && (controller.formData[field.name] == null || controller.formData[field.name]!.isEmpty)) {
              final defaultValue = dropdownList.firstWhereOrNull((item) =>
              item['label']?.toLowerCase()?.trim() ==
                  controller.defaultBillingPartyName.toLowerCase().trim());

              if (defaultValue != null) {
                controller.formData[field.name] = defaultValue['value'];
                controller.textControllers[field.name]?.text = defaultValue['label'] ?? "";
              }
            }

            // Find current label by value
            final currentValue = controller.formData[field.name];
            final selectedItem = dropdownList.firstWhereOrNull((item) => item['value'] == currentValue);

            return DropdownSearch<Map<String, String>>(
              items: dropdownList,
              itemAsString: (item) => item['label'] ?? '',
              selectedItem: selectedItem,
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  labelText: field.label,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: Theme.of(Get.context!).dividerColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: Theme.of(Get.context!).primaryColor,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              onChanged: field.disable
                  ? null
                  : (value) {
                controller.formData[field.name] = value?['value'] ?? '';
                controller.textControllers[field.name]?.text = value?['label'] ?? '';
              },
              popupProps: const PopupProps.menu(
                showSearchBox: true,
                fit: FlexFit.loose,
              ),
              validator: (value) {
                for (var rule in field.validations) {
                  if (rule['name'] == 'required' &&
                      (value == null || value['value'] == null || value['value']!.isEmpty)) {
                    return rule['message'];
                  }
                }
                return null;
              },
            );
          }),
        );
      case 'toggle':
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Obx(() {
            return Row(
              children: [
                Checkbox(
                  value: controller.formData[field.name] ?? false,
                  onChanged: field.disable
                      ? null
                      : (val) {
                    controller.formData[field.name] = val;
                  },
                ),
                Text(
                  field.label,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            );
          }),
        );
    // Date / datetime picker (with calendar icon)
      case 'date':
      case 'datetimerpicker':
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Obx(() {
            return GestureDetector(
              onTap: field.disable
                  ? null
                  : () async {
                final picked = await showDatePicker(
                  context: Get.context!,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) {
                  final formatted =
                      "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
                  controller.formData[field.name] = formatted;
                }
              },
              child: AbsorbPointer(
                child: TextFormField(
                  initialValue:
                  controller.formData[field.name]?.toString() ?? '',
                  decoration: InputDecoration(
                    labelText: field.label,
                    hintText: field.placeholder,
                    suffixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide(
                        color: Theme.of(Get.context!).dividerColor,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide(
                        color: Theme.of(Get.context!).primaryColor,
                        width: 1.5,
                      ),
                    ),
                  ),
                  readOnly: true,
                  cursorColor: Get.isDarkMode
                      ? AppColors.whiteColor
                      : Theme.of(Get.context!).primaryColor,
                  style: WebxStyle.blackBold16.copyWith(
                    fontSize: 12.0,
                    color: Theme.of(Get.context!).iconTheme.color,
                    fontWeight: FontWeight.w500,
                  ),
                  validator: (value) {
                    for (var rule in field.validations) {
                      if (rule['name'] == 'required' &&
                          (value == null || value.isEmpty)) {
                        return rule['message'];
                      }
                    }
                    return null;
                  },
                ),
              ),
            );
          }),
        );

      default:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: TextFormField(
            controller: controller.textControllers[field.name],
            decoration: InputDecoration(
              labelText: field.label,
              hintText: field.placeholder,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide(
                  color: Theme.of(Get.context!).dividerColor,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide(
                  color: Theme.of(Get.context!).primaryColor,
                  width: 1.5,
                ),
              ),
            ),
            enabled: !field.disable,
            keyboardType: field.type == 'number' || field.type == 'mobile-number'
                ? TextInputType.number
                : TextInputType.text,
            cursorColor: Get.isDarkMode
                ? AppColors.whiteColor
                : Theme.of(Get.context!).primaryColor,
            style: WebxStyle.blackBold16.copyWith(
              fontSize: 12.0,
              color: Theme.of(Get.context!).iconTheme.color,
              fontWeight: FontWeight.w500,
            ),
            validator: (value) {
              for (var rule in field.validations) {
                if (rule['name'] == 'required' &&
                    (value == null || value.isEmpty)) {
                  return rule['message'];
                }
                if (rule['name'] == 'pattern') {
                  final regex = RegExp(rule['pattern']);
                  if (!regex.hasMatch(value ?? '')) {
                    return rule['message'];
                  }
                }
              }
              return null;
            },
            onChanged: (val) {
              // Update formData when the value changes
              controller.formData[field.name] = val;
            },
          ),
        );
    }
  }
}

