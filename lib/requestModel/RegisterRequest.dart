import '../apiServices/api_request.dart';
import '../utils/AppUrls.dart';

class RegisterRequest extends RemoteRequest{

  RegisterRequest({required Map<String,dynamic> request}){
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.registerApi;
    requestBody = request;
    type = APIRequestType.post;
  }

}