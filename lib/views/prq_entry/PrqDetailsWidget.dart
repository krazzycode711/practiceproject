import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common_widget/custom_calender_text_field.dart';
import '../../common_widget/custom_calender_text_new_field.dart';
import '../../common_widget/custom_dropdown.dart';
import '../../common_widget/custom_searchable_dropdown.dart';
import '../../common_widget/custom_text_field.dart';
import '../../common_widget/custom_time_picker_field.dart';
import '../../controllers/PrqUpdateScreenController.dart';
import '../../model/BillingPartyModel.dart';
import '../../model/CarriarTypeResponseModel.dart';
import '../../model/ContainerDetailsModel.dart';
import '../../model/FromCityResponseModel.dart';
import '../../model/MultiLocationStrModel.dart';
import '../../model/MultilocationModel.dart';
import '../../model/PaybaseTypeListModel.dart';
import '../../model/ToCityResponseModel.dart';
import '../../model/TruckTypeModel.dart';
import '../../utils/App_Colors.dart';
import '../../utils/WebxStyle.dart';
import '../../utils/app_string.dart';
import '../../utils/common_methods.dart';

class PrqDetailsWidget extends StatelessWidget {
  PrqDetailsWidget({super.key});

  PrqUpdateScreenController controller = Get.put(PrqUpdateScreenController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      children: [
        prqHeadingWidget(headingTitle: AppString.PRQ_Form),
        const SizedBox(height: 10.0),
        Padding(padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomCalendarTextField(
                headingText: AppString.prqDate,
                controller: controller.docketDateController.value,
                initialDate: DateTime.now().subtract(const Duration(days: 36500)),
                lastDate: DateTime.now(),
                activeDate: DateTime.now(),
                onChange: (String item) {},
                validation: (value) {
                  return Validators.validateFields(
                      value, AppString.pleaseSelectprqDate);
                },
                suffixIcon: Icons.calendar_today_outlined,
                autoValidate: AutovalidateMode.onUserInteraction,
                isEnabled: true,
              ),
              const SizedBox(height: 10.0),
              CustomTimePickerTextField(
                headingText: AppString.prqTime,
                controller: controller.docketTimeController.value,
                initialDate: DateTime.now().subtract(const Duration(days: 36500)),
                lastDate: DateTime.now(),
                activeDate: DateTime.now(),
                onChange: (String item) {},
                validation: (value) {
                  return Validators.validateFields(value,
                      "${AppString.please} ${AppString.selectPrqTime}");
                },
                suffixIcon: Icons.watch_later_outlined,
                autoValidate: AutovalidateMode.onUserInteraction,
                isEnabled: true,
              ),
              const SizedBox(height: 10.0),
              Obx(() => CustomSearchableDropDown(
                  headingTitle: AppString.billingParty,
                  callApi: (searchText) {
                    controller.getBillingPartyTypeRequest(
                        searchVal: searchText.toString());
                  },
                  validator: (value) {
                    return Validators.validateFields(value,
                        "${AppString.please} ${AppString.pleaseSelectBillingParty}");
                  },
                  arrayList:
                  billingPartyModelToJson(controller.billingPartyList),
                  originalArrayList:
                  billingPartyModelToJson(controller.billingPartyList),
                  isLoading: controller.isContractPartyLoading.value,
                  textController: controller.billingPartyController.value,
                  valueKey: 'customerName',
                  hint: AppString.selectbillingParty,
                  onChanged: (item) {
                    final value = BillingParty.fromJson(item);
                    controller.selectedBillingParty.value = value;
                    print("Selected Billing party code: ${value.customerCode}");
                    controller.billcode.value = value.customerCode!;
                  },
                ),
              ),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: Obx(
                          () => CustomDropDown(
                        headingTitle: AppString.carrierType,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.selectCarrierType}");
                        },
                        arrayList: controller.carriarTypeList.isNotEmpty
                            ? carriarTypeModelToJson(controller.carriarTypeList)
                            : [],
                        originalArrayList: controller.carriarTypeList.isNotEmpty
                            ? carriarTypeModelToJson(controller.carriarTypeList)
                            : [],
                        isLoading: controller.isCarriarTypeLoading.value,
                        textController: controller.carrierTypeController.value,
                        valueKey: 'codeDesc',
                        hint: AppString.selectCarrierType,
                        onChanged: (item) async {
                          final value = CarriarTypeData.fromJson(item);
                          controller.selectedcarriarType.value = value;
                          print("Selected carriarType code-1: ${value.codeDesc}");
                          if(value.codeDesc == "Container"){
                            // controller.isCarrierSelect = true.obs;
                            controller.isFieldInUse(true);
                            print("isCarrierSelect: ${controller.isCarrierSelect}");
                          }else {
                            controller.isFieldInUse(false);
                            print("isCarrierSelect else: ${controller.isCarrierSelect}");
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  if (controller.isCarrierSelect.value == false)
                  Expanded(
                    child: Obx(() => CustomDropDown(
                      headingTitle: AppString.truckCapacity,
                      validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.selectTruckCapacity}");
                      },
                      arrayList: controller.truckCapacityList.isNotEmpty
                          ? truckTypeModelToJson(
                          controller.truckCapacityList)
                          : [],
                      originalArrayList:
                      controller.truckCapacityList.isNotEmpty
                          ? truckTypeModelToJson(
                          controller.truckCapacityList)
                          : [],
                      isLoading: controller.istruckCapacityLoading.value,
                      textController:
                      controller.truckCapacityController.value,
                      valueKey: 'codeDesc',
                      hint: AppString.selectTruckCapacity,
                      onChanged: (item) async {
                        final value = TruckTypeData.fromJson(item);
                        controller.selectedtruckCapacity.value = value;
                        controller.truckValue.value = value.codeId.toString();
                        print("Selected TruckCapacity code: ${value.codeDesc}");
                        print("Selected TruckCapacity codeId: ${value.codeId}");
                      },
                    )),
                  )
                ],
              ),
              const SizedBox(height: 10.0),
              if (controller.isCarrierSelect.value == true)
                Obx(() => Row(
                  children: [
                    Expanded(
                      child: Obx(() => CustomDropDown(
                        headingTitle: AppString.containerType,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.selectcontainerType}");
                        },
                        arrayList: controller.containerList.isNotEmpty
                            ? containerToJson(controller.containerList)
                            : [],
                        originalArrayList: controller.containerList.isNotEmpty
                            ? containerToJson(controller.containerList)
                            : [],
                        isLoading: controller.iscontainerLoading.value,
                        textController: controller.containerTypeController.value,
                        valueKey: 'containerName',
                        hint: AppString.selectCarrierType,
                        onChanged: (item) async {
                          final value = ContainerData.fromJson(item);
                          controller.selectedContainer.value = value;
                          print("Selected container code: ${value.containerName}");
                          controller.conCode.value = value.containerCode ?? "";
                          print("Selected container code: ${value.containerCode}");
                          controller.loadCapacityStr.value = value.loadCapacity.toString();
                          controller.setLoadCapacity(value.loadCapacity ?? "");
                          print("Selected loadCapacity: ${value.loadCapacity}");

                        },
                      ),
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Expanded(
                      child: CustomTextField(
                        hintText: AppString.entercontainorCapacity,
                        controller: controller.containorCapacityController.value,
                        headingTitle: AppString.containorCapacity,
                        enabled: false,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.entercontainorCapacity}!!");
                        },
                      ),
                    )
                  ],
                ),),
              const SizedBox(height: 10.0),
              CustomTextField(
                hintText: AppString.enterpickUpAddress,
                controller: controller.pickAddressController.value,
                headingTitle: AppString.pickUpAddress,
                validator: (value) {
                  return Validators.validateFields(value,
                      "${AppString.please} ${AppString.enterpickUpAddress}!!");
                },
              ),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: Obx(
                          () => CustomSearchableDropDown(
                        headingTitle: AppString.fromCity,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.pleaseSelectfromCity}");
                        },
                        callApi: (searchText) {
                          log("Api Call When use add text");
                          controller.getFromCityApiRequest(
                              searchVal: searchText.toString());
                        },
                        arrayList: controller.fromCityList.isNotEmpty
                            ? fromCityDataToJson(controller.fromCityList)
                            : [],
                        originalArrayList: controller.fromCityList.isNotEmpty
                            ? fromCityDataToJson(controller.fromCityList)
                            : [],
                        isLoading: controller.isFromCityLoading.value,
                        textController: controller.fromCityController.value,
                        valueKey: 'locCity',
                        hint: AppString.selectFromCity,
                        onChanged: (item) async {
                          final value = FromCityData.fromJson(item);
                          controller.selectedfromCity.value = value;
                          print("Selected FromCity: ${value.locName}");
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: Obx(
                          () => CustomSearchableDropDown(
                        headingTitle: AppString.toCity,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.pleaseSelectToCity}");
                        },
                        callApi: (searchText) {
                          log("Api Call When use add text");
                          controller.bindToCityData(
                              searchVal: searchText.toString());
                        },
                        arrayList: controller.toCityList.isNotEmpty
                            ? toCityModelToJson(controller.toCityList)
                            : [],
                        originalArrayList: controller.toCityList.isNotEmpty
                            ? toCityModelToJson(controller.toCityList)
                            : [],
                        isLoading: controller.isCityLoading.value,
                        textController: controller.toCityController.value,
                        valueKey: 'locName',
                        hint: AppString.selectToCity,
                        onChanged: (item) async {
                          final value = ToCityResponseModel.fromJson(item);
                          controller.selectedToCity.value = value;
                          print("Selected ToCity: ${value.locName}");
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10.0),
              CustomTextField(
                hintText: AppString.enterContactNo,
                controller: controller.contactNoController.value,
                headingTitle: AppString.contactNo,
                maxLength: 10,
                keyboardType: TextInputType.number,
                validator: (value) {
                  return Validators.validateFields(value,
                      "${AppString.please} ${AppString.enterContactNo}!!");
                },
              ),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: Obx(() {
                      print("mutliLocationList :${controller.mList.length}");
                      return
                        CustomDropDown(
                        headingTitle: AppString.prqBranch,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.selectbranch}");
                        },
                        arrayList: controller.mList.isNotEmpty
                            ? multiLocationlToJsonCheck(controller.mList)
                            : [],
                        originalArrayList: controller.mList.isNotEmpty
                            ? multiLocationlToJsonCheck(controller.mList)
                            : [],
                        isLoading: controller.isMutilocationLoading.value,
                        textController:
                        controller.mutliLocationController.value,
                        valueKey: 'multiLocation',
                        hint: AppString.selectbranch,
                        onChanged: (item) async {
                          final value = MultiLocationStrModel.fromJson(item);
                          controller.selectedmutliLocation.value = value;
                          print("multiLocation Item is ${value.location}");
                        },
                      );
                    }),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: Obx(
                          () => CustomDropDown(
                        headingTitle: AppString.paymentmode,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.selectPaymentmode}");
                        },
                        arrayList: controller.paybaseList.isNotEmpty
                            ? paybaseTypeDataModelToJson(controller.paybaseList)
                            : [],
                        originalArrayList: controller.paybaseList.isNotEmpty
                            ? paybaseTypeDataModelToJson(controller.paybaseList)
                            : [],
                        isLoading: controller.ispaybaseLoading.value,
                        textController: controller.paybaseListController.value,
                        valueKey: 'codeDesc',
                        hint: AppString.selectPaymentmode,
                        onChanged: (item) async {
                          final value = PaybaseTypeData.fromJson(item);
                          controller.selectedPaybaseType.value = value;
                          print("PRQ Item is ${value.codeType}");
                        },
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      hintText: AppString.enterContractAmount,
                      controller: controller.contractAmountController.value,
                      headingTitle: AppString.ContractAmount,
                      validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.enterContractAmount}!!");
                      },
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: CustomTextField(
                      hintText: AppString.enterOrderNo,
                      controller: controller.orderNoController.value,
                      headingTitle: AppString.orderNo,
                      validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.enterOrderNo}!!");
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10.0),
              CustomCalendarsTextField(
                headingText: AppString.OrderDate,
                controller: controller.orderDateController.value,
                initialDate:
                DateTime.now().subtract(const Duration(days: 36500)),
                lastDate: DateTime.now(),
                activeDate: DateTime.now(),
                onChange: (String item) {},
                validation: (value) {
                  return Validators.validateFields(value, AppString.OrderDate);
                },
                suffixIcon: Icons.calendar_today_outlined,
                autoValidate: AutovalidateMode.onUserInteraction,
                isEnabled: true,
              ),
              const SizedBox(height: 10.0),
              CustomTextField(
                hintText: AppString.enterOrderBy,
                controller: controller.orderByController.value,
                headingTitle: AppString.OrderBy,
                validator: (value) {
                  return Validators.validateFields(
                      value, "${AppString.please} ${AppString.enterOrderBy}!!");
                },
              ),
              const SizedBox(height: 10.0),
              CustomTextField(
                hintText: AppString.enterRemarks,
                controller: controller.remarksController.value,
                headingTitle: AppString.remarks,
                validator: (value) {
                  return Validators.validateFields(
                      value, "${AppString.please} ${AppString.enterRemarks}!!");
                },
              ),
            ],
          ),)
      ],
    ));
  }

  prqHeadingWidget({required String headingTitle}) {
    return Container(
      height: 30.0,
      width: double.infinity,
      color: AppColors.darkGreyColor.withOpacity(0.4),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.only(left: 16.0),
      child: Text(
        headingTitle.toUpperCase(),
        style: WebxStyle.blackBold16.copyWith(
          fontSize: 16.0,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
