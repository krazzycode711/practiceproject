import 'package:webxpertvelocity/apiServices/api_request.dart';

import '../utils/AppUrls.dart';

class DeliveryReq extends RemoteRequest {
  DeliveryReq({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class DeliveryReasonRequest extends RemoteRequest {
  DeliveryReasonRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class DeliveryDetailsUpdateEntry extends RemoteRequest {
  DeliveryDetailsUpdateEntry({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}
