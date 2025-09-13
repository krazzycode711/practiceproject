import 'package:webxpertvelocity/apiServices/api_request.dart';

import '../utils/AppUrls.dart';

class AuthRequest extends RemoteRequest{
  AuthRequest({required Map<String,dynamic> request}){
      initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.getUserLoginApi;
    requestBody = request;
    type =APIRequestType.post;
  }
}

