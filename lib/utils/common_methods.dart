import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:math';
import 'package:archive/archive.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';
import '../utils/app_colors.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app_string.dart';
import 'my_colors.dart';

class CommonMethods {
  CommonMethods._();


  static showToast({required String title, required dynamic message}) {
    return Get.showSnackbar(
      GetSnackBar(
        title: title,
        message: '$message',
        duration: const Duration(seconds: 2),
      ),
    );
  }

  static errorSnackBar(message, {String? title}) {
    return Get.snackbar(
      title ?? "Error",
      "$message",
      // snackPosition: SnackPosition.BOTTOM,
      colorText: AppColors.whiteColor,
      borderRadius: 10,
      backgroundColor: AppColors.redColor,
    );
  }

  static sucessSnackBar({required String message}) {
    return Get.snackbar(
      "Success",
      message,
      snackPosition: SnackPosition.TOP,
      colorText: AppColors.whiteColor,
      borderRadius: 10,
      backgroundColor: AppColors.greenColor,
    );
  }

  static String getFormatedDate(
      {required String? dateString, String? customDateFormat}) {
    if (dateString == null) return '';
    try {
      final dateValue = DateTime.parse(dateString);
      final formatedDate =
          DateFormat(customDateFormat ?? 'dd/MM/yyyy').format(dateValue);
      return formatedDate;
    } catch (e) {

      return '';
    }
  }

  static String getTimeFromDate(
      {required String? dateTimeString,
      required BuildContext context,
      String? customDateFormat}) {
    if (dateTimeString == null) return '';
    try {
      final dateTimeValue = DateTime.parse(dateTimeString);
      final selectedTime = TimeOfDay.fromDateTime(dateTimeValue);
      final formatedTime = selectedTime.format(context);
      return formatedTime;
    } catch (e) {

      return '';
    }
  }

  static Future<void> commonAlertDialog(
      {required String message, Future<void> Function()? onOkay}) async {
    await Get.dialog(AlertDialog(
      content: Text(
        message,
        style: WebxStyle.blackRegular16,
      ),
      actions: [
        InkWell(
            onTap: () async {
              if (onOkay != null) {
                await onOkay();
              }
              Get.back();
            },
            child: const Padding(
              padding: EdgeInsets.all(10),
              child: Text(AppString.okay),
            ))
      ],
    ));
  }

  static Color hexColor({required String? hexString}) {
    if (hexString == null) {
      return AppColors.primaryColor;
    }
    try {
      if (hexString.contains('#')) {
        final hexText = hexString.replaceAll('#', '');
        return Color(int.parse('0XFF$hexText'));
      }
    } catch (e) {

    }
    return AppColors.primaryColor;
  }

  static getCommonDateFormate({required String date}) {
    return DateFormat("dd/MM/yyyy").format(DateTime.parse(date));
  }

  static getCommonDateimeFormate({required String date}) {
    return DateFormat("dd/MM/yyyy hh:mm a").format(DateTime.parse(date));
  }

  static getCommonShowTextWithValue(
      {required String heading, required String value, TextStyle? style}) {
    return Text(
      "$heading: $value",
      style: style ??
          WebxStyle.blackBold16.copyWith(
            fontWeight: FontWeight.w500,
          ),
    );
  }

  static getTimePickerFormate({required String time}) {
    return DateFormat.jm().format(DateFormat("hh:mm:ss").parse(time));
  }

  static generateOtp() {
    final random = Random();
    int otp = 100000 + random.nextInt(900000); // Range: 100000 to 999999
    return otp.toString();
  }

  static writelog(String text) async {
    Directory? directory = await getExternalStorageDirectory();
    final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    var deviceData = await deviceInfoPlugin.androidInfo;
    if(Platform.isAndroid){
      await Permission.storage.request().isGranted;
    }

    File file;
    if(!(await Directory('/data/user/0/com.webx.newwebxvelocity/app_flutter/webxpress').exists())) {
      directory = await Directory('/data/user/0/com.webx.newwebxvelocity/app_flutter/webxpress').create(recursive: true);
      print(directory.path);
    }
    directory = await Directory('/data/user/0/com.webx.newwebxvelocity/app_flutter/webxpress').create(recursive: true);
    file = File(directory.path + "/webxpress-${currentDateDDMMYY()}.jpeg");
    await Permission.storage.request().isGranted;
    return file.writeAsString("\n$text",mode: FileMode.append);
  }

  static String currentDateDDMMYY(){
    String currentDate = DateFormat('dd_MM_yy',"en").format(DateTime.now());
    return currentDate;
  }

  static shareLogFile() async {
    try{
      initializeDateFormatting();
      final appDir = await getTemporaryDirectory();
      print("check path :${appDir}");
      String date = DateFormat('dd_MMM_yyyy_hh_mm_ss',"en").format(DateTime.now());
      final zipPath = '${appDir.path}/webXpressLog${date}.zip';
      final documentsDir = Directory('/data/user/0/com.webx.newwebxvelocity/app_flutter/webxpress');
      final archive = Archive();
      final files = documentsDir.listSync().whereType<File>().toList();
      files.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
      for (final file in files.take(3)) {
        if (file is File) {
          final bytes = await file.readAsBytes();
          archive.addFile(ArchiveFile.noCompress(
              file.path.replaceAll('/data/user/0/com.webx.newwebxvelocity/app_flutter/webxpress', ''),
              bytes.length,
              bytes));
        }
      }

      final zipFile = File(zipPath);
      final zipData = ZipEncoder().encode(archive);
      await zipFile.writeAsBytes(zipData!);
      final email = Email(
        body: 'Please find attached the Documents folder as a zip file.',
        subject: 'velocity log',
        recipients: ['rinkesh@webxpress.in'],
        cc: ['saroj_jha@webxpress.in'],
        attachmentPaths: [zipPath],
        isHTML: false,
      );

      await FlutterEmailSender.send(email);
      sucessSnackBar(message: 'Email sent successfully.');
      Timer(
          const Duration(seconds: 5),
              () => {
            File(zipPath).delete()
          });
    }catch(e){
      print("share Log error :${e.toString()}");
    }
  }

  static deleteLogFile() async {
    print("Delete");
    initializeDateFormatting();
    List<FileSystemEntity> fileList;
    String dir = "/data/user/0/com.webx.newwebxvelocity/app_flutter/webxpress";

    String pdfDirectory = '$dir/';
    if(await Directory('$dir').exists()){
      final myDir = new Directory(pdfDirectory);
      fileList = myDir.listSync(recursive: true, followLinks: false);

      for (var folder in fileList) {
        print("folder : $folder");
        String folderName = folder.path
            .split("\/")
            .last;
        String folderdate = folderName
            .split("-")
            .last;
        String oldDate = folderdate
            .split(".")
            .first;

        final difference = DateFormat('dd_MM_yy',"en")
            .parse(currentDateDDMMYY())
            .difference(DateFormat('dd_MM_yy',"en").parse(oldDate))
            .inDays;
        // print("difference $folderName : $difference");

        if (difference > 7) {
          folder.delete();
        }
      }
    }
  }

  static launchURL() async{
    final Uri url = Uri.parse('https://www.webxpress.in/');
    if (!await launchUrl(url)) {
    throw Exception('Could not launch $url');
    }
  }

  static void showSuccessDialog(BuildContext context, String message) {
    print("showSuccessDialog");
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, size: 80, color: Colors.green), // Success Icon
              const SizedBox(height: 10),
              Text(
                "Success",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("OK", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<Map<String, double>> getComLatLong() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
          'Location permissions are permanently denied, please enable them in settings.');
    }

    // Get current position
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    return {
      "latitude": position.latitude,
      "longitude": position.longitude
    };
  }

  static formHeadingWidget({required String headingTitle}) {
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

  static formHeadingWidgetwithSwitch({required String headingTitle}) {}

}

List<Color> kDefaultRainbowColors = const [
  Colors.indigo,
  Colors.indigoAccent,
  Colors.blue,
  Colors.indigoAccent,
  Colors.blue,
  Colors.indigoAccent,
  Colors.indigo,
];

Future<String> absolutePath(String fileName) async {
  final appDocsDirectory = await getApplicationDocumentsDirectory();
  // print("Image Path :${appDocsDirectory}");
  final realmDirectory = '${appDocsDirectory.path}/TMS';
  if (!Directory(realmDirectory).existsSync()) {
    await Directory(realmDirectory).create(recursive: true);
  }
  return "$realmDirectory/$fileName";
}

class Validators {
  static String? validateFields(String? str, String? customAlert,
      [FocusNode? focusNodeForRegDate]) {
    String value = (str ?? "").trim();
    if (value.isEmpty) {
      return customAlert ?? AppString.pleaseFillUpThisField;
    } else {
      return null;
    }
  }
}

showToast(String text) {
  Fluttertoast.showToast(
      msg: text,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      toastLength: Toast.LENGTH_LONG,
      fontSize: 16
  );
}

dateUtcConvert(String? strDate){
  DateFormat inputFormat = DateFormat("dd/MM/yyyy h:mm a");
  DateTime dateTime = inputFormat.parseLoose(strDate!);
  DateTime utcDateTime = dateTime.toUtc();
  String utcDatestr = "${utcDateTime}";
  print("get UTC Date :${utcDatestr}");
  return utcDatestr;
}

lineScaleLoader(context) {
  return showDialog(
      barrierDismissible: false,
      context: context,
      barrierColor: Color(0x00ffffff),
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: EdgeInsets.all(0.4),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Container(
              decoration: BoxDecoration(
                //color: Theme.of(context).hoverColor,
                borderRadius: BorderRadius.circular(7),
              ),
              width: 60,
              height: 60,
              child: Center(
                child: LoadingIndicator(
                  indicatorType: Indicator.lineScale,
                  colors: kDefaultRainbowColors,
                  strokeWidth: 4.0,
                ),
              ),
            ),
          ),
        );
      });
}

void consoleLog(message) {

}
