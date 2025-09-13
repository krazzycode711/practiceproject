import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:webxpertvelocity/utils/PageNavigationService.dart';
import 'package:webxpertvelocity/utils/WebxStyle.dart';
import 'package:webxpertvelocity/utils/webxAppRouts.dart';
import 'package:webxpertvelocity/views/SplashScreen.dart';
import 'bindings/SplashScreenBinding.dart';

Position? getPosition;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  await getCurrentPermissionLocation();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({this.isDarkMode, super.key});
  final bool? isDarkMode;

  @override
  Widget build(BuildContext context) {
    final themeValue = isDarkMode ?? false;
    return GetMaterialApp(
      title: 'Velocity',
      debugShowCheckedModeBanner: false,
      navigatorKey: PageNavigationService.navigatorKey,
      theme: WebxStyle.lightTheme,
      darkTheme: WebxStyle.darkTheme,
      themeMode: themeValue ? ThemeMode.dark : ThemeMode.light,
      home: const SplashScreen(),
      initialBinding: SplashScreenBinding(),
      getPages: webxAppRouts.routes,
    );
  }
}

getCurrentPermissionLocation() async {
  LocationPermission permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    } else if (permission == LocationPermission.deniedForever) {
      await openAppSettings();
    } else {
      await getCurrentLatLong();
    }
  } else {
    await getCurrentLatLong();
  }
}

getCurrentLatLong() async {
  Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high);
  print("All LongLat ${position.latitude.toString()}");
  getPosition = position;
  return position;
}
