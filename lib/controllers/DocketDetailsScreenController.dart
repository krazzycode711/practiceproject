import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:realm/realm.dart';
import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../database/RealmDatabaseModel.dart';
import '../model/DeliveryLateReason.dart';
import '../model/DeliveryPartialReason.dart';
import '../model/MultiLocationStrModel.dart';
import '../model/MultilocationModel.dart';
import '../model/UnDeliverReason.dart';
import '../model/image_model.dart';
import '../requestModel/DeliveryUpdateRequest.dart';
import '../requestModel/DocketDeliveryReq.dart';
import '../utils/AppUrls.dart';
import '../utils/app_string.dart';
import '../utils/common_methods.dart';
import '../utils/my_colors.dart';
import '../utils/my_text.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';
import 'package:image/image.dart' as img;
import 'package:http/http.dart' as http;
import 'package:webxpertvelocity/utils/webxAppRouts.dart';

class DocketDetailsScreenController extends GetxController {
  Rx<GlobalKey<FormState>> dDetailsformKey = GlobalKey<FormState>().obs;
  late APIResult result;
  late Realm realm;
  RxInt dType = 0.obs;
  RxString strDeliveryType = "".obs;
  RxString selectedReason = "".obs;
  RxString lateReason = "".obs;
  RxString partialReason = "".obs;
  RxString dktNo = "".obs;
  RxString pkgWeight = "".obs;
  RxString arrPkg = "".obs;
  RxString sysDate = "".obs;
  RxString onePkgWt = "".obs;
  RxBool isLoading = false.obs;
  RxBool isButtonDisable = true.obs;
  RxBool isSigImageLoading = false.obs;
  RxBool isDRSupdate = false.obs;
  RxBool isLateReasonLoading = false.obs;
  RxBool isPartialReasonLoading = false.obs;
  RxBool isUpdateDocketLoading = false.obs;
  RxBool isUndeliverReasonLoading = false.obs;
  RxBool isMutilocationLoading = false.obs;
  RxBool isPartialReason = false.obs;
  RxBool isUnDeliverReason = false.obs;
  RxBool isLateReason = false.obs;
  RxBool idDocketDisable = false.obs;
  BuildContext? context;

  File? image;
  RxString path = "".obs;
  RxList<String> imageList = <String>[].obs;
  RxList<ImageListModel> imageListValue = <ImageListModel>[].obs;
  Rx<ImagePicker> picker = ImagePicker().obs;
  RxInt camFile = 0.obs;
  RxInt imgCounter = 0.obs;
  RxInt idGalleryFile = 0.obs;

  Rx<TextEditingController> docketNoController = TextEditingController().obs;
  Rx<TextEditingController> docketDateController = TextEditingController().obs;
  Rx<TextEditingController> docketTimeController = TextEditingController().obs;
  Rx<TextEditingController> bookedController = TextEditingController().obs;
  Rx<TextEditingController> arrivedPkgController = TextEditingController().obs;
  Rx<TextEditingController> deliveredPkgController =
      TextEditingController().obs;
  Rx<TextEditingController> codChargeController = TextEditingController().obs;
  Rx<TextEditingController> codPaidController = TextEditingController().obs;
  Rx<TextEditingController> weightController = TextEditingController().obs;
  Rx<TextEditingController> personNameController = TextEditingController().obs;
  Rx<TextEditingController> remarksController = TextEditingController().obs;
  Rx<TextEditingController> endKmController = TextEditingController().obs;
  RxList<MultiLocationStrModel> docketTypeList = <MultiLocationStrModel>[].obs;
  Rx<TextEditingController> lateListController = TextEditingController().obs;
  RxList<LateReasonData> deliveryLateList = <LateReasonData>[].obs;
  RxList<LateReasonData> deliveryLateOrg = <LateReasonData>[].obs;
  Rx<LateReasonData> selectedlateReason = LateReasonData().obs;

  Rx<TextEditingController> mutliLocationController =
      TextEditingController().obs;
  RxList<MultiLocationData> mutliLocationList = <MultiLocationData>[].obs;
  RxList<MultiLocationStrModel> mList = <MultiLocationStrModel>[].obs;
  Rx<MultiLocationStrModel> selectedmutliLocation = MultiLocationStrModel().obs;

  Rx<TextEditingController> partialListController = TextEditingController().obs;
  RxList<PartialReasonData> deliveryPartialList = <PartialReasonData>[].obs;
  RxList<PartialReasonData> deliveryPartialOrg = <PartialReasonData>[].obs;
  Rx<PartialReasonData> selectedPartialReason = PartialReasonData().obs;

  Rx<TextEditingController> unDeliverListController =
      TextEditingController().obs;
  RxList<UnDeliverReasonData> deliveryUndeliverList =
      <UnDeliverReasonData>[].obs;
  RxList<UnDeliverReasonData> deliveryUnDeliverOrg =
      <UnDeliverReasonData>[].obs;
  Rx<UnDeliverReasonData> selectedunDeliverReason = UnDeliverReasonData().obs;
  RxList<DocketsRM> dktList = <DocketsRM>[].obs;
  RxList<DeliveryUpdateRM> dktHDRList = <DeliveryUpdateRM>[].obs;
  RxList<String> imgBlobeList = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    dktNo.value = Get.arguments;
    docketNoController.value.text = dktNo.toString();
    print("Docket No :${dktNo}");
    databaseConfig(dktNo.value);
    multipleAPIcall();
  }

  multipleAPIcall() async {
    await getLateReasonRequest(searchVal: "");
    await getPartialReasonRequest(searchVal: "");
    await getUnDeliverReasonRequest(searchVal: "");

    docketTypeList.add(new MultiLocationStrModel(location: "Success"));
    docketTypeList.add(new MultiLocationStrModel(location: "Partial"));
    docketTypeList.add(new MultiLocationStrModel(location: "UnDeliver"));
    docketTypeList.add(new MultiLocationStrModel(location: "Late"));
  }

  getLateReasonRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad late Reason");

    Map<String, dynamic> requestBody = {
      "Action": "CarriarType",
      "Data": {"companyCode": cCode, "codeType": "LTDEP"}
    };
    print("getLateReasonRequest :${requestBody.toString()}");
    await quickBookingApisCall(
      DeliveryReasonRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.deliverylateReason,
    );
  }

  getPartialReasonRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad late Reason");

    Map<String, dynamic> requestBody = {
      "Action": "CarriarType",
      "Data": {"companyCode": cCode, "codeType": "PART_D"}
    };
    await quickBookingApisCall(
      DeliveryReasonRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.deliverypartialReason,
    );
  }

  getUnDeliverReasonRequest({required String searchVal}) async {
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad late Reason");

    Map<String, dynamic> requestBody = {
      "Action": "CarriarType",
      "Data": {"companyCode": cCode, "codeType": "UNDELY"}
    };
    await quickBookingApisCall(
      DeliveryReasonRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.deliveryUndeliverReason,
    );
  }

  Future<void> quickBookingApisCall(RemoteRequest remoteRequest,
      ApiDataSource apiDataSource, bool? isFormData, String? apiName) async {
    print("API Name :${apiName}");
    apiName == AppString.deliverylateReason
        ? isLateReasonLoading(true)
        : apiName == AppString.deliverypartialReason
            ? isPartialReasonLoading(true)
            : apiName == AppString.deliveryupdate
                ? isUpdateDocketLoading(true)
                : apiName == AppString.deliveryUndeliverReason
                    ? isUndeliverReasonLoading(true)
                    : isLoading(true);

    try {
      result = await apiDataSource.makeRequest(remoteRequest, apiName!,
          isFormData: isFormData!);
      if (result.statusCode == 200) {
        if (apiName == AppString.deliverylateReason) {
          deliveryLateReasonBind(result: result);
        } else if (apiName == AppString.deliverypartialReason) {
          deliveryPartialReasonBind(result: result);
        } else if (apiName == AppString.deliveryupdate) {
          deliveryResponse(result: result);
        } else if (apiName == AppString.deliveryUndeliverReason) {
          UndeliverReasonBind(result: result);
        }
      } else {
        CommonMethods.errorSnackBar(await response(result));
      }
    } on SocketException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } catch (e) {
      print("Catce error Reason $e");
    }

    apiName == AppString.deliverylateReason
        ? isLateReasonLoading(false)
        : apiName == AppString.deliverypartialReason
            ? isPartialReasonLoading(false)
            : apiName == AppString.deliveryupdate
                ? isUpdateDocketLoading(false)
                : apiName == AppString.deliveryUndeliverReason
                    ? isUndeliverReasonLoading(false)
                    : isLoading(false);
  }

  deliveryLateReasonBind({required APIResult result}) {
    print("Late Delivery :${result.runtimeType}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        deliveryLateList.add(
          LateReasonData(
              codeId: element['codeId'],
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
      });
    }
  }

  deliveryPartialReasonBind({required APIResult result}) {
    print("PartialReason :${result.runtimeType}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        deliveryPartialList.add(
          PartialReasonData(
              codeId: element['codeId'],
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
      });
    }
  }

  deliveryResponse({required APIResult result}) async {
    Navigator.of(context!).pop();
    isButtonDisable.value = true;
    print("Docket Dcoket No :${dktNo.value}");
    String? uName = await PreferenceUtils()
        .getStringPreference(PreferenceConstant.userName);
    print("Docket UserName :${uName}");

    RealmResults<DocketsRM> model = realm
        .all<DocketsRM>()
        .query(
            'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query('dKTNO == "${dktNo.value}"');
    // print("Read Model :${jsonEncode(model)}");
    if (model != null) {
      realm.write(() {
        model[0].IsDocketScan = true;
      });
    }

    RealmResults<DeliveryUpdateRM> m = realm
        .all<DeliveryUpdateRM>()
        .query(
            'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query('dKTNO == "${dktNo.value}"');

    // print("Read Model-1 :${jsonEncode(model)}");
    if (m != null) {
      realm.write(() {
        m[0].IsScan = true;
      });
    }

    BuildContext? getXContext = Get.context;
    showDialog(
        context: getXContext!, builder: (_) => CustomEventDialog(dktNo.value));
  }

  UndeliverReasonBind({required APIResult result}) {
    print("paybaseType :${result.runtimeType}");
    if (result.data["data"].length != 0) {
      result.data["data"].forEach((element) {
        deliveryUndeliverList.add(
          UnDeliverReasonData(
              codeId: element['codeId'],
              codeDesc: element['codeDesc'],
              codeType: element['codeType'],
              activeFlag: element['activeFlag'],
              companyCode: element['companyCode']),
        );
      });
    }
  }

  isDeliveryFieldInUse(String? location) {
    if (location == "Success") {
      dType.value = 10;
      strDeliveryType.value = location ?? "";
      isPartialReason.value = false;
      isUnDeliverReason.value = false;
      isLateReason.value = false;
      deliveredPkgController.value.text = dktList[0].dktpKGS.toString();
      idDocketDisable.value = false;
    } else if (location == "Partial") {
      dType.value = 12;
      strDeliveryType.value = location ?? "";
      isPartialReason.value = true;
      isUnDeliverReason.value = false;
      isLateReason.value = false;
      idDocketDisable.value = true;
    } else if (location == "UnDeliver") {
      dType.value = 11;
      strDeliveryType.value = location ?? "";
      isPartialReason.value = false;
      isUnDeliverReason.value = true;
      isLateReason.value = false;
      deliveredPkgController.value.text = "0";
      idDocketDisable.value = false;
    } else if (location == "Late") {
      print("set Late Reason :${location}");
      dType.value = 0;
      strDeliveryType.value = location ?? "";
      isPartialReason.value = false;
      isUnDeliverReason.value = false;
      isLateReason.value = true;
      idDocketDisable.value = true;
    }
  }

  getDataFromDcoket(String dktNo) async {
    print("Dkt No :${dktNo}");
    var dkt = realm
        .all<DocketsRM>()
        .query(
            'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query('dKTNO == "${dktNo}"')
        .query("IsDocketScan == false");
    print("get Docket Value :${dkt}");
    if (dkt.length != 0) {
      dktList.addAll(dkt);
    }
    var hdrdkt = realm
        .all<DeliveryUpdateRM>()
        .query(
            'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"')
        .query('dKTNO == "${dktNo}"')
        .query("IsScan == false");
    if (hdrdkt.length != 0) {
      dktHDRList.addAll(hdrdkt);
    }
    sysDate.value = dktHDRList[0].bookingDate ?? "";

    bookedController.value.text = dktList[0].dktpKGS.toString();
    arrivedPkgController.value.text = dktList[0].dktpKGS.toString();
    codChargeController.value.text = "${0}";

    pkgWeight.value = dktList[0].aCTWT.toString();
    arrPkg.value = dktList[0].dktpKGS.toString();

    onePkgWt.value = "${double.parse("$pkgWeight") / double.parse("$arrPkg")}";
    print("One pkg pkgWeight :${pkgWeight.value}");
  }

  databaseConfig(String dktNo) async {
    final config = Configuration.local(
        [DeliveryUpdateRM.schema, DocketsRM.schema],
        schemaVersion: AppUrls.databaseVersion,
        path: await absolutePath("webXTmsDB.realm"));
    realm = Realm(config);

    getDataFromDcoket(dktNo);
  }

  updateDelivery(BuildContext context) async {
    this.context = context;
    lineScaleLoader(context);
    isUpdateDocketLoading(true);
    print("imageListValue :${imageListValue.value.length}");
    final isValidate = dDetailsformKey.value.currentState?.validate();
    if (isValidate != true) {
      isButtonDisable.value = true;
      Navigator.of(context).pop();
      return;
    }

    print("Docket Type :${mutliLocationController.value.text}");
    if (mutliLocationController.value.text == "Partial") {
      print("Docket Type2 :${deliveredPkgController.value.text}");
      print("Docket Type1 :${dktList[0].dktpKGS}");
      if (int.parse(deliveredPkgController.value.text ?? "0") >
          int.parse(dktList[0].dktpKGS ?? "0")) {
        showToast("please enter valid package..");
        isButtonDisable.value = true;
        Navigator.of(context).pop();
        return;
      } else if (int.parse(deliveredPkgController.value.text ?? "0") == 0) {
        showToast("please enter valid package..");
        isButtonDisable.value = true;
        Navigator.of(context).pop();
        return;
      }
    }
    for (var img in imageListValue) {
      imagesUpload(img.file, img.fileName);
    }
  }

  Future<Map<String, dynamic>> getDocketRequest() async {
    print("Generate Request DRS");
    String utcDate =
        "${docketDateController.value.text.toString() ?? ""} ${docketTimeController.value.text.toString() ?? ""}";
    print("get Date :${utcDate}");
    DateFormat inputFormat = DateFormat("dd/MM/yyyy h:mm a");
    DateTime dateTime = inputFormat.parseLoose(utcDate);
    DateTime utcDateTime = dateTime.toUtc();
    String utcDatestr = "${utcDateTime}";

    DocketDeliveryReq dock = DocketDeliveryReq();
    DeliveryReqData req = DeliveryReqData();

    dock.action = "DeliveryUpdateV1";
    req.mODBY = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.userName) ??
        "";
    req.mODDT = utcDatestr;
    req.mODLOC = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    req.dKTNO = dktList[0].dKTNO;
    req.pKGS = dktList[0].dktpKGS;
    req.wT = dktList[0].aCTWT;
    req.sFX = dktHDRList[0].sFX;
    req.dPKGS = deliveredPkgController.value.text.toString() ?? "";
    if (isDRSupdate == true) {
      req.iSDEL = true;
    } else {
      req.iSDEL = false;
    }
    req.dLSTS = 4;
    req.dLSTSNM = "Closed";
    req.dLTYP = "${dType.value ?? "0"}";
    req.dLTYPNM = strDeliveryType.value;
    req.dLRES = selectedReason.value;
    req.dLREL = "";
    req.dLPER = "";
    req.person = personNameController.value.text.toString() ?? "";
    req.reason = selectedReason.value;
    req.ltReason = lateReason.value;
    req.delParRes = partialReason.value;
    req.pod = imgBlobeList[0];
    req.dRSNO = dktHDRList[0].dRSNO;
    req.dRSDT = dktHDRList[0].eNTDT;
    req.statusCd = "${dType.value ?? '0'}";
    req.status = strDeliveryType.value;
    req.remarks = remarksController.value.text.toString() ?? "";
    req.bookedPkgs = deliveredPkgController.value.text.toString() ?? "0";
    req.arrivedPkgs = arrivedPkgController.value.text.toString() ?? "0";
    req.deliveryPkgs = deliveredPkgController.value.text.toString() ?? "";
    req.cODDODCharges = codChargeController.value.text.toString();
    req.codDodPaid = codPaidController.value.text.toString();
    req.dWT = weightController.value.text.toString();
    req.dateTime = utcDatestr;
    req.startKm = endKmController.value.text.toString();
    req.branch = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.branchCode) ??
        "";
    req.timeZone = "Asia/Kolkata";
    req.companyCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    dock.data = req;
    Map<String, dynamic> data = dock.toJson();

    return data;
  }

  pickPhotos() async {
    print("check pickPhotos");
    try {
      isSigImageLoading(true);
      // XFile? image = await picker.value.pickImage(source: ImageSource.camera);
      XFile? image = await picker.value.pickImage(source: ImageSource.camera);
      print("Path-1 :${image!.path}");
      // if (image!.path.isNotEmpty) {
      //   await imagesUpload(
      //     image: File(image.path),
      //   );
      // }
      print("Path :${image.path}");
      return File(image.path);
    } catch (e) {
      isSigImageLoading(false);
    }
  }

  pickGallery() async {
    try {
      isSigImageLoading(true);
      XFile? image = await picker.value.pickImage(source: ImageSource.gallery);
      print("check path :${image!.path}");
      // if (image!.path.isNotEmpty) {
      //   await imagesUpload(
      //     image: File(image.path),
      //   );
      // }
      print("Return path :${image.path}");
      return File(image.path);
    } catch (e) {
      isSigImageLoading(false);
    }
  }

  /*imagesUpload(File filePath1, String fileName,) async {
    final String uploadUrl = AppUrls.imageUpload;
    var decodeImg = img.decodeImage(filePath1.readAsBytesSync());
    var encodeImage = img.encodeJpg(decodeImg!, quality: 100);
    isLoading(true);
    var finalImage = File(filePath1.path)..writeAsBytesSync(encodeImage);
    print("Image List :${finalImage.toString()}");

    String token = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.apiToken) ??
        "";
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
    request.headers['Authorization'] = 'Bearer $token';
    request.fields['companyCode'] = '${cCode}';
    request.fields['docType'] = 'DRS';
    request.fields['docGroup'] = 'Operations';
    request.fields['docNo'] = '${docketNoController.value.text}';
    request.files
        .add(await http.MultipartFile.fromPath('file', filePath1.path));

    print("Upload Image Req :${request}");

    try {
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode == 200) {
        print('File uploaded successfully :${response.body}');
        print('File upload failed with status ${response.statusCode}');
        String url = json.decode(response.body)["url"];
        print("Image Blobe :${url}");
        // RxString imgData = RxString(url);
        imgBlobeList.add(url);

        isLoading(false);
        if (imageListValue.length > 0) {
          imgCounter++;
          print("Img list Count :${imageListValue.length}");
          print("Img Counter :${imgCounter.value}");
          if (imageListValue.length == imgCounter.value) {
            print("Call Docket Update API");
            await quickBookingApisCall(
              DeliveryDetailsUpdateEntry(request: await getDocketRequest()),
              ApiDataSource(),
              false,
              AppString.deliveryupdate,
            );
          }
        }
      } else {
        isLoading(false);
        print('File upload failed with status ${response.statusCode}');
      }
    } catch (e) {
      // Handle error
      isLoading(false);
      print('Error uploading file: $e');
    }
  }*/

  imagesUpload(File filePath1, String fileName,) async {
    final String uploadUrl = AppUrls.imageUpload;

    // Decode the image
    var decodedImage = img.decodeImage(filePath1.readAsBytesSync());
    if (decodedImage == null) {
      print("Error decoding the image.");
      return;
    }

    var compressedImageBytes = img.encodeJpg(decodedImage, quality: 60);

    var compressedImageFile = File(filePath1.path)
      ..writeAsBytesSync(compressedImageBytes);

    print("Compressed Image Path: ${compressedImageFile.path}");

    String token = await PreferenceUtils()
            .getStringPreference(PreferenceConstant.apiToken) ??
        "";
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;


    var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
    request.headers['Authorization'] = 'Bearer $token';
    request.fields['companyCode'] = '$cCode';
    request.fields['docType'] = 'DRS';
    request.fields['docGroup'] = 'Operations';
    request.fields['docNo'] = '${docketNoController.value.text}';
    request.files.add(
        await http.MultipartFile.fromPath('file', compressedImageFile.path));

    print("Upload Image Request: $request");

    try {
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode == 200) {
        print('File uploaded successfully: ${response.body}');
        String url = json.decode(response.body)["url"];
        imgBlobeList.add(url);

        isLoading(false);
        if (imageListValue.length > 0) {
          imgCounter++;
          if (imageListValue.length == imgCounter.value) {
            await quickBookingApisCall(
              DeliveryDetailsUpdateEntry(request: await getDocketRequest()),
              ApiDataSource(),
              false,
              AppString.deliveryupdate,
            );
          }
        }
      } else {
        isLoading(false);
        print('File upload failed with status ${response.statusCode}');
      }
    } catch (e) {
      isLoading(false);
      print('Error uploading file: $e');
    }
  }

  bool compareDates(String item, String sysTmDate) {
    try {
      DateTime parsedSysDate = DateFormat('dd/MM/yyyy').parse(sysTmDate);
      DateTime selectedDate = DateFormat('dd/MM/yyyy').parse(item);
      print("sysTmDate :${sysTmDate}");
      if (selectedDate.isBefore(parsedSysDate)) {
        showToast("Arrived date can't be less than delivery date");
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("Error parsing dates: $e");
      return false;
    }
  }
}

class CustomEventDialog extends StatefulWidget {
  String dktNo;

  CustomEventDialog(this.dktNo, {Key? key}) : super(key: key);

  @override
  CustomEventDialogState createState() => new CustomEventDialogState();
}

class CustomEventDialogState extends State<CustomEventDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 160,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          color: Colors.white,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Wrap(
            children: <Widget>[
              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                color: Colors.lightGreen[400],
                child: Column(
                  children: <Widget>[
                    Container(height: 10),
                    Icon(Icons.verified_user, color: Colors.white, size: 80),
                    Container(height: 10),
                    // Text("${widget.dktNo}", style: MyText.title(context)!.copyWith(color: Colors.white)),
                    Text("${widget.dktNo}",
                        textAlign: TextAlign.center,
                        style: MyText.subhead(context)!
                            .copyWith(color: Colors.white)),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                child: Column(
                  children: <Widget>[
                    Text("Docket deliver successfully..",
                        textAlign: TextAlign.center,
                        style: MyText.subhead(context)!
                            .copyWith(color: MyColors.grey_60)),
                    Container(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen[500],
                        elevation: 0,
                        padding:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 40),
                        shape: RoundedRectangleBorder(
                            borderRadius: new BorderRadius.circular(18.0)),
                      ),
                      child: Text("Ok", style: TextStyle(color: Colors.white)),
                      onPressed: () {
                        Navigator.of(context).pop();
                        // MyToast.show("Get Started clicked", context);
                        Get.offAndToNamed(webxAppRouts.dashboardScreen);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
