class AppUrls{
  AppUrls._();
  static const String baseUrl = 'https://tms-api.beta.mywebxpress.com/v1/operation/'; //BETA
  // static const String baseUrl = 'https://tms-api.mywebxpress.com/v1/operation/'; //LIVE
  static const registerApi = '';

  // static const AppStatus = 'Live';
  static const AppStatus = 'Test';

  static const databaseVersion = 7;

  // ----------------------------Authentication service----------------------------------

  static const String getUserLoginApi = "https://tms-api.beta.mywebxpress.com/v1/auth/login"; //BETA
  // static const String getUserLoginApi = "https://tms-api.mywebxpress.com/v1/auth/login"; //Live

  // static const String getUserMobileApi = "https://tms-api.mywebxpress.com/v1/auth/MobileLogin"; //Live
  static const String getUserMobileApi = "https://tms-api.beta.mywebxpress.com/v1/auth/MobileLogin"; //BETA

  static const String commonBaseUrl = 'https://tms-api.beta.mywebxpress.com/v1/generic/mobileServices'; //BETA
  // static const String commonBaseUrl = 'https://tms-api.mywebxpress.com/v1/generic/mobileServices'; //LIVE

  static const String podUpload = 'https://tms-api.beta.mywebxpress.com/v1/generic/mobileServices/upload';  //BETA
  // static const String podUpload = 'https://tms-api.mywebxpress.com/v1/generic/mobileServices/upload';  //LIVE

  static const String imageUpload = 'https://tms-api.beta.mywebxpress.com/v1/blob/upload';  //BETA
  // static const String imageUpload = 'https://tms-api.mywebxpress.com/v1/blob/upload'; //LIVE

  static const String getUrl = 'https://tms-api.beta.mywebxpress.com/v1/generic/get'; //BETA
  // static const String getUrl = 'https://tms-api.mywebxpress.com/v1/generic/get'; //LIVE

  static const String ebCreateUrl = '${baseUrl}docket/ltl/create';
  static const String ebUrl = '${baseUrl}getEwayBillDetails';
  static const String prqUrl = '${baseUrl}prq/create';


}