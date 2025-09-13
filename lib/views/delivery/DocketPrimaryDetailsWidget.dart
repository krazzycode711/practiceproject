import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';

import '../../common_widget/custom_calender_text_field.dart';
import '../../common_widget/custom_dropdown.dart';
import '../../common_widget/custom_text_field.dart';
import '../../common_widget/custom_time_picker_field.dart';
import '../../controllers/DocketDetailsScreenController.dart';
import '../../model/DeliveryLateReason.dart';
import '../../model/DeliveryPartialReason.dart';
import '../../model/MultiLocationStrModel.dart';
import '../../model/UnDeliverReason.dart';
import '../../model/image_model.dart';
import '../../utils/App_Colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_methods.dart';
import '../../utils/my_toast.dart';
import '../imageWidget/ImagesUploadWidget.dart';

class DocketPrimaryDetailsWidget extends StatelessWidget {
  DocketPrimaryDetailsWidget({super.key});

  DocketDetailsScreenController controller =
      Get.put(DocketDetailsScreenController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          children: [
            const SizedBox(height: 10.0),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  CustomTextField(
                    hintText: AppString.enterDocketNo,
                    controller: controller.docketNoController.value,
                    headingTitle: AppString.docketNo,
                    enabled: false,
                  ),
                  const SizedBox(height: 10.0),
                  CustomCalendarTextField(
                    headingText: AppString.docketDate,
                    controller: controller.docketDateController.value,
                    initialDate:
                        DateTime.now().subtract(const Duration(days: 36500)),
                    lastDate: DateTime.now(),
                    activeDate: DateTime.now(),
                    onChange: (String item) {
                      DateTime parsedDate = DateTime.parse(controller.sysDate.value);
                      String sysTmDate = DateFormat('dd/MM/yyyy').format(parsedDate);

                      bool isInvalid = controller.compareDates(item,sysTmDate);
                      if (isInvalid) {
                        String currentDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
                        controller.docketDateController.value.text = currentDate;
                      }
                    },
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
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          hintText: AppString.enterBookedPkg,
                          controller: controller.bookedController.value,
                          headingTitle: AppString.bookedPkg,
                          enabled: false,
                          validator: (value) {
                            return Validators.validateFields(value,
                                "${AppString.please} ${AppString.enterBookedPkg}!!");
                          },
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: CustomTextField(
                          hintText: AppString.enterArrivedPkg,
                          controller: controller.arrivedPkgController.value,
                          headingTitle: AppString.arrivedPkg,
                          enabled: false,
                          validator: (value) {
                            return Validators.validateFields(value,
                                "${AppString.please} ${AppString.enterArrivedPkg}!!");
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10.0),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          hintText: AppString.enterCODcharge,
                          controller: controller.codChargeController.value,
                          headingTitle: AppString.codDodCharge,
                          enabled: false,
                          validator: (value) {
                            return Validators.validateFields(value,
                                "${AppString.please} ${AppString.enterCODcharge}!!");
                          },
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: CustomTextField(
                          hintText: AppString.enterCODPaid,
                          controller: controller.codPaidController.value,
                          headingTitle: AppString.codDodPaid,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            print("check Value :${value}");
                            return Validators.validateFields(value,
                                "${AppString.please} ${AppString.enterCODPaid}!!");
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Obx(
                    () => CustomDropDown(
                      headingTitle: AppString.docketType,
                      validator: (value) {
                        return Validators.validateFields(value,
                            "${AppString.please} ${AppString.seletdocketType}");
                      },
                      arrayList: controller.docketTypeList.isNotEmpty
                          ? multiLocationlToJsonCheck(controller.docketTypeList)
                          : [],
                      originalArrayList: controller.docketTypeList.isNotEmpty
                          ? multiLocationlToJsonCheck(controller.docketTypeList)
                          : [],
                      isLoading: controller.isMutilocationLoading.value,
                      textController: controller.mutliLocationController.value,
                      valueKey: 'multiLocation',
                      hint: AppString.seletdocketType,
                      onChanged: (item) async {
                        final value = MultiLocationStrModel.fromJson(item);
                        controller.selectedmutliLocation.value = value;
                        print("Docket Type Item is ${value.location}");
                        controller.isDeliveryFieldInUse(value.location);
                        if(value.location == "Partial"){

                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  CustomTextField(
                    hintText: AppString.enterdeliveredPkg,
                    controller: controller.deliveredPkgController.value,
                    headingTitle: AppString.DeliveredPkg,
                    keyboardType: TextInputType.number,
                    enabled: controller.idDocketDisable.value,
                    /*onChanged: (value) =>{
                      print("value :${value}"),
                      print("check PKG :${controller.dktList[0].pKGS}"),
                      if(int.parse(value ?? "0") > (controller.dktList[0].pKGS ?? 0)){
                        showToast("please enter valid package..")
                      }else if(int.parse(value) != 0){
                        showToast("please enter valid package..")
                      }
                    },*/
                    validator: (value) {
                      return Validators.validateFields(value,
                          "${AppString.please} ${AppString.enterdeliveredPkg}!!");
                    },
                    onChanged: (value){
                      double aa = double.parse("${controller.onePkgWt}");
                      double bb = double.parse(value);
                      controller.weightController.value.text = "${aa * bb}";
                    },
                  ),
                  const SizedBox(height: 10.0),
                  CustomTextField(
                    hintText: AppString.enterWeight,
                    controller: controller.weightController.value,
                    headingTitle: AppString.weight,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      print("check Value :${value}");
                      return Validators.validateFields(value,
                          "${AppString.please} ${AppString.enterWeight}!!");
                    },
                  ),
                  const SizedBox(height: 10.0),
                  if (controller.isLateReason.value == true)
                    Obx(() {
                      print("Get Late Reason :${controller.isLateReason.value}");
                      return CustomDropDown(
                        headingTitle: AppString.latedeliveryReason,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.selectdeliveryReason}");
                        },
                        arrayList: controller.deliveryLateList.isNotEmpty
                            ? lateReasonToJson(controller.deliveryLateList)
                            : [],
                        originalArrayList:
                            controller.deliveryLateList.isNotEmpty
                                ? lateReasonToJson(controller.deliveryLateList)
                                : [],
                        isLoading: controller.isLateReasonLoading.value,
                        textController: controller.lateListController.value,
                        valueKey: 'codeDesc',
                        hint: AppString.latedeliveryReason,
                        onChanged: (item) async {
                          final value = LateReasonData.fromJson(item);
                          controller.selectedlateReason.value = value;
                          print("Selected Item is ${value.codeDesc}");
                          controller.selectedReason.value =
                              value.codeDesc ?? "";
                          controller.lateReason.value = value.codeDesc ?? "";
                        },
                      );
                    }),
                  if (controller.isLateReason.value == true)
                    const SizedBox(height: 10.0),
                  if (controller.isPartialReason.value == true)
                    Obx(
                      () => CustomDropDown(
                        headingTitle: AppString.PartialReason,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.selectPartialReason}");
                        },
                        arrayList: controller.deliveryPartialList.isNotEmpty
                            ? partialReasonToJson(
                                controller.deliveryPartialList)
                            : [],
                        originalArrayList:
                            controller.deliveryPartialList.isNotEmpty
                                ? partialReasonToJson(
                                    controller.deliveryPartialList)
                                : [],
                        isLoading: controller.isPartialReasonLoading.value,
                        textController: controller.partialListController.value,
                        valueKey: 'codeDesc',
                        hint: AppString.selectPartialReason,
                        onChanged: (item) async {
                          final value = PartialReasonData.fromJson(item);
                          controller.selectedPartialReason.value = value;
                          print("Selected Item is ${value.codeType}");
                          controller.selectedReason.value =
                              value.codeDesc ?? "";
                          controller.partialReason.value = value.codeDesc ?? "";
                        },
                      ),
                    ),
                  if (controller.isPartialReason.value == true)
                    const SizedBox(height: 10.0),
                  if (controller.isUnDeliverReason.value == true)
                    Obx(
                      () => CustomDropDown(
                        headingTitle: AppString.UndeliverReason,
                        validator: (value) {
                          return Validators.validateFields(value,
                              "${AppString.please} ${AppString.selectUndeliverReason}");
                        },
                        arrayList: controller.deliveryUndeliverList.isNotEmpty
                            ? unDeliverReasonToJson(
                                controller.deliveryUndeliverList)
                            : [],
                        originalArrayList:
                            controller.deliveryUndeliverList.isNotEmpty
                                ? unDeliverReasonToJson(
                                    controller.deliveryUndeliverList)
                                : [],
                        isLoading: controller.isUndeliverReasonLoading.value,
                        textController:
                            controller.unDeliverListController.value,
                        valueKey: 'codeDesc',
                        hint: AppString.selectUndeliverReason,
                        onChanged: (item) async {
                          final value = UnDeliverReasonData.fromJson(item);
                          controller.selectedunDeliverReason.value = value;
                          print("Selected Item is ${value.codeType}");
                          controller.selectedReason.value =
                              value.codeDesc ?? "";
                        },
                      ),
                    ),
                  if (controller.isUnDeliverReason.value == true)
                    const SizedBox(height: 10.0),
                  CustomTextField(
                    hintText: AppString.personName,
                    controller: controller.personNameController.value,
                    headingTitle: AppString.personName,
                    validator: (value) {
                      return Validators.validateFields(value,
                          "${AppString.please} ${AppString.enterPersonName}!!");
                    },
                  ),
                  const SizedBox(height: 10.0),
                  CustomTextField(
                    hintText: AppString.remarks,
                    controller: controller.remarksController.value,
                    headingTitle: AppString.remarks,
                    validator: (value) {
                      return Validators.validateFields(value,
                          "${AppString.please} ${AppString.enterRemarks}!!");
                    },
                  ),
                  const SizedBox(height: 10.0),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          hintText: AppString.endKm,
                          controller: controller.endKmController.value,
                          headingTitle: AppString.endKm,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            return Validators.validateFields(value,
                                "${AppString.please} ${AppString.enterEndKm}!!");
                          },
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: coomonImagePick(
                            icon: Icons.camera_alt,
                            onTap: () async {
                              print("Click Image upload");
                              showCameraDialog(context, "POD");
                            }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  ImagesUploadWidget(),
                ],
              ),
            )
          ],
        ));
  }

  showCameraDialog(BuildContext context, String imgType) {
    print("imgType : $imgType");
    if (controller.imageList.length < 3) {
      showDialog<String>(
          context: context,
          builder: (BuildContext context) {
            return SimpleDialog(
              children: <Widget>[
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  child: Text("Select Image source"),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  child: SimpleDialogOption(
                    onPressed: () async {
                      Navigator.pop(context);
                      print("imageList ${controller.imageListValue.value}");
                      print("TAGcamera click");
                      controller.imageListValue.add(
                        ImageListModel(
                            file: await controller.pickGallery(),
                            fileName: "gallery_${controller.idGalleryFile.value}"),
                      );
                      print("Check Imag Value :${controller.imageListValue.length}");
                    },
                    child: const Text('Load from Gallery'),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  child: SimpleDialogOption(
                    onPressed: () async {
                      Navigator.pop(context);
                      controller.imageListValue.add(
                        ImageListModel(
                            file: await controller.pickPhotos(),
                            fileName: "cam_img_${controller.camFile.value}"),
                      );
                    },
                    child: const Text('Use Camera'),
                  ),
                ),
              ],
            );
          });
    } else {
      showToast("you can upload maximum three images...");
    }
  }

  Future<void> permission() async {

    // Only check for storage < Android 13
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;

    if (androidInfo.version.sdkInt >= 33) {
      Map<Permission, PermissionStatus> statuses = await [
        Permission.photos
      ].request();

      print("statuses : ${statuses}");

    } else {
      Map<Permission, PermissionStatus> statuses = await [
        Permission.storage
      ].request();

    }
  }

}
