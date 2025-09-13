import 'package:get/get.dart';
import 'package:webxpertvelocity/views/podupload/podUploadScreen.dart';
import '../bindings/DashboardBinding.dart';
import '../bindings/DocketDeliveryUpdateBinding.dart';
import '../bindings/DocketDetailsBinding.dart';
import '../bindings/DocketMapBinding.dart';
import '../bindings/DocketSummaryBinding.dart';
import '../bindings/LoginScreenBinding.dart';
import '../bindings/OtpScreenBinding.dart';
import '../bindings/PRQ_updateBinding.dart';
import '../bindings/SplashScreenBinding.dart';
import '../bindings/ebBookBinding.dart';
import '../bindings/ebBookBindingNew.dart';
import '../bindings/mobileBinding.dart';
import '../bindings/podUploadBinding.dart';
import '../bindings/quick_booking_binding.dart';
import '../bindings/register_screen_binding.dart';
import '../views/AuthenticateScreen/AuthenticateUserScreen.dart';
import '../views/AuthenticateScreen/OtpLoginSimpleRoute.dart';
import '../views/AuthenticateScreen/login_simple_green.dart';
import '../views/Quick_Booking/QuickBookingScreen.dart';
import '../views/SplashScreen.dart';
import '../views/bookDocketSummary/DocketSummaryScreen.dart';
import '../views/dashboard/DashboardScreen.dart';
import '../views/delivery/DocketDeliveryScreen.dart';
import '../views/delivery/DocketetailsScreen.dart';
import '../views/ebillBooking/eEayBillBookScreen.dart';
import '../views/ewayBillDetails/EwayBillDetailScreen.dart';
import '../views/mapScreen/DocketMapScreen.dart';
import '../views/otpAuthentication/mobileScreen.dart';
import '../views/prq_entry/PrqUpdateScreen.dart';
import '../views/register_screen/RegisterScreen.dart';

class webxAppRouts{
  webxAppRouts._();

  static const splashScreen = "/splashScreen";
  static const loginScreen = "/loginScreen";
  static const otpScreen = "/OTPScreen";
  static const dashboardScreen = "/dashboardScreen";
  static const registerScreen = "/registerScreen";
  static const settingScreen = "/settingScreen";
  static const changePasswordScreen = "/changePasswordScreen";
  static const quickBookingScreen = "/quickBookingScreen";
  static const docketMAPScreen = "/docketMAPScreen";
  static const deliveryUpdateScreen = "/deliveryUpdateScreen";
  static const prqUpdateScreen = "/prqUpdateScreen";
  static const docketDeliveryDetails = "/deliveryDetails";
  static const docketSummany = "/docketSummany";
  static const podUpload = "/podUpload";
  static const ebBooking = "/ebBooking";
  static const ebBookingnew = "/ebBookingnew";
  static const mobilescreen = "/mobilescreen";

  static final routes = [
    GetPage(name: splashScreen,
      page: () => const SplashScreen(),
      binding: SplashScreenBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: registerScreen,
      page: () => const RegisterScreen(),
      binding: RegisterScreenBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: otpScreen,
      page: () => OtpLoginSimpleRoute(),
      binding: OtpScreenbinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: loginScreen,
      page: () => const LoginSimpleGreenRoute(),
      binding: LoginScreenBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: dashboardScreen,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: quickBookingScreen,
      page: () => const QuickBookingScreen(),
      binding: QuickBookingBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: docketMAPScreen,
      page: () => DocketMapScreen(),
      binding: DocketMapBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: docketDeliveryDetails,
      page: () => const DocketetailsScreen(),
      binding: DocketDetailsBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: prqUpdateScreen,
      page: () => const PrqUpdateScreen(),
      binding: PRQ_updateBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: deliveryUpdateScreen,
      page: () => DocketDeliveryScreen(),
      binding: DocketDeliveryUpdateBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: docketSummany,
      page: () => DocketSummaryScreen(),
      binding: DocketSummaryBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: podUpload,
      page: () => PodUploadScreen(),
      binding: PodUploadBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: ebBooking,
      page: () => EbBookScreen(),
      binding: EbBookBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: ebBookingnew,
      page: () => EwayBillDetailScreen(),
      binding: EbBookBindingNew(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: mobilescreen,
      page: () => MobileScreen(),
      binding: MobileBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
  ];
}