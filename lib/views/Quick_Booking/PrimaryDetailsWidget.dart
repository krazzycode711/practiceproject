import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webxpertvelocity/controllers/QuickBookingScreenController.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';
import 'package:webxpertvelocity/utils/app_string.dart';

import '../../common_widget/custom_calender_text_field.dart';
import '../../common_widget/custom_dropdown.dart';
import '../../common_widget/custom_searchable_dropdown.dart';
import '../../common_widget/custom_text_field.dart';
import '../../common_widget/custom_time_picker_field.dart';
import '../../model/BillingPartyModel.dart';
import '../../model/DestinationResponseModel.dart';
import '../../model/FromCityResponseModel.dart';
import '../../model/MaterialTypeListModel.dart';
import '../../model/PaybaseTypeListModel.dart';
import '../../model/ToCityResponseModel.dart';
import '../../utils/App_Colors.dart';
import '../../utils/common_methods.dart';

class PrimaryDetailsWidget extends StatelessWidget {
  PrimaryDetailsWidget({super.key});

  QuickBookingScreenController controller =
      Get.put(QuickBookingScreenController());

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // quickBookingHeadingWidget(headingTitle: AppString.primaryDetails),
        const SizedBox(height: 10.0),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomCalendarTextField(
                headingText: AppString.docketDate,
                controller: controller.docketDateController.value,
                initialDate:
                    DateTime.now().subtract(const Duration(days: 36500)),
                lastDate: DateTime.now(),
                activeDate: DateTime.now(),
                onChange: (String item) {},
                validation: (value) {
                  return Validators.validateFields(
                      value, AppString.pleaseSelectDocketDate);
                },
                suffixIcon: Icons.calendar_today_outlined,
                autoValidate: AutovalidateMode.onUserInteraction,
                isEnabled: true,
              ),
              const SizedBox(height: 10.0),
              CustomTimePickerTextField(
                headingText: AppString.dockeTime,
                controller: controller.docketTimeController.value,
                initialDate:
                    DateTime.now().subtract(const Duration(days: 36500)),
                lastDate: DateTime.now(),
                activeDate: DateTime.now(),
                onChange: (String item) {},
                validation: (value) {
                  return Validators.validateFields(value,
                      "${AppString.please} ${AppString.selectDockeTime}");
                },
                suffixIcon: Icons.watch_later_outlined,
                autoValidate: AutovalidateMode.onUserInteraction,
                isEnabled: true,
              ),
              const SizedBox(height: 10.0),
              CustomTextField(
                hintText: AppString.strComputerized,
                controller: controller.docketNoController.value,
                headingTitle: AppString.docketNo,
                enabled: false,
                /*validator: (value) {
                  return Validators.validateFields(value,
                      "${AppString.please} ${AppString.enterDocketNo}!!");
                },*/
              ),
              Obx(
                () => Row(
                  children: <Widget>[
                    /*Checkbox(
                      checkColor: Colors.greenAccent,
                      activeColor: Colors.red,
                      value: controller.valuefirst.value,
                      onChanged: (value) {
                        controller.valuefirst.value = value!;
                      },
                    ),*/
                    Checkbox(
                      value: controller.IsWalkIn.value,
                      onChanged: (value) {
                        print("On Tick :${value}");
                        controller.IsWalkIn.value = value!;
                        controller.paybaseListController.value.text = "";
                      },
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Walk In',
                      style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Obx(
                () => CustomDropDown(
                  headingTitle: AppString.PaybaseType,
                  validator: (value) {
                    return Validators.validateFields(value,
                        "${AppString.please} ${AppString.selectpaybaseType}");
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
                  hint: AppString.selectPaymentType,
                  onChanged: (item) async {
                    final value = PaybaseTypeData.fromJson(item);
                    controller.selectedPaybaseType.value = value;
                    controller.paybaseCode.value = value.codeId!;
                    print("Selected Item is ${value.codeType}");
                    print("Selected pabaseCode : ${value.codeId}");
                    if (controller.IsWalkIn.value &&
                        (value.codeDesc ?? "").toLowerCase() == "tbb") {
                      showToast("TBB is not allowed for WalkIn customer.");
                      controller.paybaseListController.value.text = "";
                    }
                  },
                ),
              ),
              const SizedBox(height: 10.0),
              Obx(() {
                return controller.IsWalkIn.value
                    ? CustomTextField(
                        hintText: AppString.billingParty,
                        controller: controller.billingPartyController.value,
                        headingTitle: AppString.billingParty,
                        validator: (value) {
                          if (controller.IsWalkIn.value) {
                            return Validators.validateFields(value,
                                "${AppString.please} ${AppString.billingParty}!!");
                          }
                        },
                      )
                    : CustomSearchableDropDown(
                        headingTitle: AppString.billingParty,
                        callApi: (searchText) {
                          controller.getBillingPartyTypeRequest(
                              searchVal: searchText!);
                        },
                        validator: (value) {
                          if (!controller.IsWalkIn.value) {
                            return Validators.validateFields(value,
                                "${AppString.please} ${AppString.pleaseSelectBillingParty}");
                          }
                        },
                        arrayList: billingPartyModelToJson(
                            controller.billingPartyList),
                        // Just the list, no Obx wrapping
                        originalArrayList: billingPartyModelToJson(
                            controller.billingPartyList),
                        isLoading: controller.isContractPartyLoading.value,
                        textController: controller.billingPartyController.value,
                        valueKey: 'customerName',
                        hint: AppString.selectbillingParty,
                        onChanged: (item) {
                          if (item != null) {
                            final value = BillingParty.fromJson(item);
                            controller.selectedBillingParty.value = value;
                            controller.billcode.value = value.customerCode!;
                          }
                        },
                      );
              }),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      hintText: AppString.origin,
                      controller: controller.originNoController.value,
                      headingTitle: AppString.origin,
                      enabled: false,
                      /*validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.enterOriginNo}!!");
                      },*/
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: Obx(
                      () => CustomSearchableDropDown(
                        headingTitle: AppString.fromCity,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.pleaseSelectfromCity}");
                        },
                        callApi: (searchText) {
                          log("Api Call fromCity");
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
                ],
              ),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => CustomSearchableDropDown(
                        headingTitle: AppString.toCity,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.pleaseSelectToCity}");
                        },
                        callApi: (searchText) {
                          log("Api Call ToCity");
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
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: Obx(
                      () => CustomSearchableDropDown(
                        headingTitle: AppString.destination,
                        callApi: (searchText) {
                          log("Api Call destination");
                          controller.getDestinationRequest(
                              searchVal: searchText.toString());
                        },
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.pleaseSelectDestination}");
                        },
                        arrayList:
                            destinationModelToJson(controller.destinationList),
                        originalArrayList:
                            destinationModelToJson(controller.destinationList),
                        isLoading: controller.isDestinationLoading.value,
                        textController: controller.destinationController.value,
                        valueKey: 'locName',
                        hint: AppString.selectDestination,
                        onChanged: (item) {
                          final value = DestinationResponseModel.fromJson(item);
                          controller.selectedDestination.value = value;
                          log("destination CompanyName: ${controller.selectedDestination.value.locName}");
                          log("destination CompanyCode: ${controller.selectedDestination.value.locCode}");
                          controller.destinationCode.value = value.locCode!;
                          // controller.bindToCityData(controller.selectedDestination.value.locName);
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      hintText: AppString.enterVehicleNo,
                      controller: controller.vehicleNoController.value,
                      headingTitle: AppString.vehicleNo,
                      /*validator: (value) {
                    return Validators.validateFields(value,
                        "${AppString.please} ${AppString.enterVehicleNo}!!");
                                    },*/
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: CustomTextField(
                        hintText: AppString.enterNoPkg,
                        controller: controller.noOfPkgController.value,
                        headingTitle: AppString.noofPkg,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.enterPKGNo}!!");
                        }),
                  ),
                ],
              ),
              const SizedBox(height: 10.0),
              Obx(
                () => CustomDropDown(
                  headingTitle: AppString.MaterialType,
                  validator: (value) {
                    return Validators.validateFields(value,
                        "${AppString.please} ${AppString.selectMaterialType}");
                  },
                  arrayList: controller.materialList.isNotEmpty
                      ? materialTypeDataModelToJson(controller.materialList)
                      : [],
                  originalArrayList: controller.materialList.isNotEmpty
                      ? materialTypeDataModelToJson(controller.materialList)
                      : [],
                  isLoading: controller.ismaterialLoading.value,
                  textController: controller.materialListController.value,
                  valueKey: 'codeDesc',
                  hint: AppString.selectMaterialType,
                  onChanged: (item) async {
                    final value = MaterialData.fromJson(item);
                    controller.selectedmaterialType.value = value;
                    controller.materialCode.value = value.codeId!;
                    print("Selected Item is ${value.codeType}");
                    print("Selected pabaseCode : ${value.codeId}");
                  },
                ),
              ),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      hintText: AppString.enterActualWeight,
                      controller: controller.actualWeightController.value,
                      headingTitle: AppString.actualWeight,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.enterActualWeight}!!");
                      },
                      onChanged: (value) {
                        controller.strActualWight.value = int.parse(value) ?? 0;
                        print(
                            "Actual weight :${controller.strChargeWight.value}");
                        print("charge weight :${value}");
                      },
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: CustomTextField(
                      hintText: AppString.enterChargeWeight,
                      controller: controller.chargeWeightController.value,
                      headingTitle: AppString.chargeWeight,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.enterChargeWeight}!!");
                      },
                      focusNode: FocusNode(),
                      onFocusChange: (hasFocus) {
                        print("check Focus $hasFocus");
                        if (!hasFocus) {
                          if (controller.strActualWight.value >
                              controller.strChargeWight.value) {
                            showToast(
                                "ChargeWight should not be less than ActualWight.");
                            controller.chargeWeightController.value.clear();
                            return;
                          }
                        }
                      },
                      onChanged: (value) {
                        controller.strChargeWight.value = int.parse(value) ?? 0;
                        print(
                            "Actual weight :${controller.strActualWight.value}");
                        print("charge weight :${value}");
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10.0),
              Visibility(
                visible: false,
                child: Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        hintText: AppString.enterHeight,
                        controller: controller.heightController.value,
                        headingTitle: AppString.height,
                        keyboardType: TextInputType.number,
                        /*validator: (value) {
                      return Validators.validateFields(value,
                          "${AppString.please} ${AppString.enterVehicleNo}!!");
                                      },*/
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Expanded(
                      child: CustomTextField(
                        hintText: AppString.entwidth,
                        controller: controller.widthController.value,
                        headingTitle: AppString.widthPkg,
                        keyboardType: TextInputType.number,
                        // validator: (value) {
                        //   return Validators.validateFields(value,
                        //       "${AppString.please} ${AppString.entwidth}!!");
                        // }
                      ),
                    ),
                  ],
                ),
              ),
              // const SizedBox(height: 10.0),
              Visibility(
                visible: false,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  // Align bottom of both widgets
                  children: [
                    Expanded(
                      flex: 2,
                      child: CustomTextField(
                        hintText: AppString.entLenght,
                        controller: controller.lenghtController.value,
                        headingTitle: AppString.lenghtPkg,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        height: 50, // Match this to your text field height
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () async {
                            await controller.getCheckDimenstionData();
                          },
                          icon: Icon(Icons.straighten),
                          // Change to any relevant icon
                          label: Text('Get Dimension'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  quickBookingHeadingWidget({required String headingTitle}) {
    return Container(
      height: 30.0,
      width: double.infinity,
      color: AppColors.darkGreyColor.withOpacity(0.4),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.only(left: 16.0),
      child: Text(
        headingTitle.toUpperCase(),
        style: WebxStyle.blackBold16.copyWith(
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
