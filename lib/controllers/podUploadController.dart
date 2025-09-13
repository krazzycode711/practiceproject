import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../model/docketDetailsPodModel.dart';
import '../requestModel/customer_name_request.dart';
import '../utils/AppUrls.dart';
import '../utils/app_string.dart';
import '../utils/common_methods.dart';
import '../utils/logisticsLoader.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';
import 'package:image/image.dart' as img;
import 'package:http/http.dart' as http;

class PodUploadController extends GetxController {
  Rx<GlobalKey<FormState>> quickformKey = GlobalKey<FormState>().obs;
  late APIResult result;
  RxBool isImageLoaded = true.obs;
  RxBool isDktLoading = false.obs;
  RxBool isLoading = false.obs;
  RxString imgUrl = "".obs,docketNo = "".obs,vehicleNo = "".obs,status = "".obs,tOTPKG = "".obs,tOTWT = "".obs,cLOC = "".obs;

  var imageFile = Rx<File?>(null);
  final ImagePicker picker = ImagePicker();

  Rx<TextEditingController> docketNoController = TextEditingController().obs;


  getDocketDetails() {
    print("Generate Docket Details Req");
    Get.dialog(
      const LogisticsLoader(message: ""),
      barrierDismissible: false,
    );

    final isValidate = quickformKey.value.currentState?.validate();
    print("check Update :${isValidate}");
    if (isValidate != true) {
      return;
    }

    getDocketDetailsReq(docketNoController.value.text);
  }

  getDocketDetailsReq(String dktNo) async {
    print("docket No :${dktNo}");
    int cCode = await PreferenceUtils()
            .getIntPreference(PreferenceConstant.companyCode) ??
        0;

    Map<String, dynamic> req = {
      "Action": "docketDetails",
      "Data": {"companyCode": cCode, "dktNo": "${dktNo}"}
    };

    await podUploadApiCall(
      DocketDetailsRequest(request: req),
      ApiDataSource(),
      false,
      AppString.getdocketDetails,
    );
  }

  podUploadApiCall(RemoteRequest remoteRequest, ApiDataSource apiDataSource,
      bool? isFormData, String? apiName) async {
    print("API Docket Details :${apiName}");

    apiName == AppString.getdocketDetails
        ? isDktLoading(true)
        : isLoading(true);

    try {
      result = await apiDataSource.makeRequest(remoteRequest, apiName!,isFormData: isFormData!);

      if(result.statusCode == 200){
        if(apiName == AppString.getdocketDetails){
          docketDetailsRes(result: result);
        }
      }else {
        CommonMethods.errorSnackBar(await response(result));
      }
    } on SocketException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } catch (e) {
      print("Catce docket details: $e");
    }

    apiName == AppString.getdocketDetails
        ? isDktLoading(false)
        : isLoading(false);
  }

  docketDetailsRes({required APIResult result}) {
    print("Docket Details Response");

    // Check if result.data is already a Map
    Map<String, dynamic> dktRes;
    if (result.data is String) {
      dktRes = jsonDecode(result.data);
    } else if (result.data is Map<String, dynamic>) {
      dktRes = result.data;
    } else {
      print("Invalid response format");
      return;
    }
    Get.back();

    if (dktRes['success'] == true) {
      List<dynamic> dataList = dktRes['data'];
      if (dataList.isNotEmpty) {
        DocketDetails docketDetails = DocketDetails.fromJson(dataList[0]);
        imgUrl.value = "${docketDetails.podUrl}";
        docketNo.value = "${docketDetails.docketNo}";
        vehicleNo.value = "${docketDetails.vehicleNo}";
        status.value = "${docketDetails.statusName}";
        tOTPKG.value = "${docketDetails.totPkg}";
        tOTWT.value = "${docketDetails.totWeight}";
        cLOC.value = "${docketDetails.cLocation}";
      }
    } else {
      print("Failed to retrieve docket details");
    }
  }


  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      await Future.delayed(Duration(milliseconds: 500));
      imgUrl.value = pickedFile.path;
    }
  }

  finalPodUpdate(BuildContext context,String imgPath) {
    print("final update POD :${imgPath}");
    File imageFile = File(imgPath);
    imagesUpload(context,imageFile);
  }

  Future<void> imagesUpload(BuildContext context,File filePath1) async {

    Map<String, double> location = await CommonMethods.getComLatLong();
    print("Latitude: ${location['latitude']}, Longitude: ${location['longitude']}");

    final String uploadUrl = AppUrls.podUpload;

    print("Original Image Path: ${filePath1.path}");

    // Show Loader Dialog
    Get.dialog(
      const LogisticsLoader(message: ""),
      barrierDismissible: false,
    );

    try {
      // Decode the image
      var decodedImage = img.decodeImage(await filePath1.readAsBytes());
      if (decodedImage == null) {
        print("Error decoding the image.");
        Get.back(); // Close Loader
        return;
      }

      // Compress the image
      var compressedImageBytes = img.encodeJpg(decodedImage, quality: 70);

      // Store compressed image in a temp file
      Directory tempDir = await getTemporaryDirectory();
      File compressedImageFile =
      File("${tempDir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg");
      await compressedImageFile.writeAsBytes(compressedImageBytes);

      print("Compressed Image Path: ${compressedImageFile.path}");
      String? token = await PreferenceUtils().getStringPreference(PreferenceConstant.apiToken);
      int? cCode = await PreferenceUtils().getIntPreference(PreferenceConstant.companyCode);

      if (token == null || token.isEmpty || cCode == null) {
        Get.back();
        return;
      }

      var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
      request.headers['Authorization'] = 'Bearer $token';
      request.fields['companyCode'] = cCode.toString();
      request.fields['docGroup'] = 'newtms';
      request.fields['docType'] = 'POD';
      request.fields['docNo'] = docketNoController.value.text;
      request.fields['dKTNO'] = docketNoController.value.text;
      request.fields['Action'] = 'podupload';
      request.fields['IsDocWise'] = 'true';
      request.fields['latitude'] = "${location['latitude']}";
      request.fields['longitude'] = "${location['longitude']}";

      request.files.add(await http.MultipartFile.fromPath('file', compressedImageFile.path));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        print('File uploaded successfully: ${response.body}');


        String uploadedUrl = json.decode(response.body)["url"];
        imgUrl.value = "$uploadedUrl?t=${DateTime.now().millisecondsSinceEpoch}";
        if (await compressedImageFile.exists()) {
          await compressedImageFile.delete();
        }
        print('File upload failed with status');
        Get.back();
        Future.delayed(Duration.zero, () {
          CommonMethods.showSuccessDialog(context, "${json.decode(response.body)["message"]}");
        });

      } else {
        showToast("${json.decode(response.body)["message"]}");
      }
    } catch (e) {
      print('Error uploading file: $e');
    } finally {
      Get.back();
    }
  }


/*imagesUpload(File filePath1) async {
    final String uploadUrl = AppUrls.podUpload;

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
    request.fields['docGroup'] = 'newtms';
    request.fields['docType'] = 'POD';
    request.fields['docNo'] = '${docketNoController.value.text}';
    request.fields['dKTNO'] = '${docketNoController.value.text}';
    request.files.add(await http.MultipartFile.fromPath('file', compressedImageFile.path));
    request.fields['Action'] = 'podupload';
    request.fields['IsDocWise'] = 'true';

    print("Upload Image Request: $request");

    try {
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode == 200) {
        print('File uploaded successfully: ${response.body}');
        String url = json.decode(response.body)["url"];
        isLoading(false);

      } else {
        isLoading(false);
        print('File upload failed with status ${response.statusCode}');
      }
    } catch (e) {
      isLoading(false);
      print('Error uploading file: $e');
    }
  }*/
}
