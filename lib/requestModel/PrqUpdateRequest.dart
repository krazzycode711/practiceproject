import 'package:webxpertvelocity/apiServices/api_request.dart';

import '../utils/AppUrls.dart';

class PrqUpdateEntry extends RemoteRequest{
  PrqUpdateEntry({required Map<String, dynamic> request}){
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.prqUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}