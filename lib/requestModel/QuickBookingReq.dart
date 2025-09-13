import 'package:webxpertvelocity/apiServices/api_request.dart';

import '../utils/AppUrls.dart';

class PincodeListRequest extends RemoteRequest {
  PincodeListRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = "https://dtdc.mywebxpress.com/RestService/OperationService.svc/GetPincodeList";
    requestBody = request;
    type = APIRequestType.post;
  }
}

class UpdateQuickBooking extends RemoteRequest {
  UpdateQuickBooking({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}
