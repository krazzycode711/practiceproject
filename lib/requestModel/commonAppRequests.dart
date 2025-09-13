import '../apiServices/api_request.dart';
import '../utils/AppUrls.dart';

class UserDetails extends RemoteRequest{

  UserDetails({required Map<String,dynamic> request}){
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }

}


class AuthMobRequest extends RemoteRequest{
  AuthMobRequest({required Map<String,dynamic> request}){
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.getUserMobileApi;
    requestBody = request;
    type =APIRequestType.post;
  }
}