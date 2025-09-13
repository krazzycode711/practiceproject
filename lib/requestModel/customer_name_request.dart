import 'package:webxpertvelocity/utils/AppUrls.dart';

import '../apiServices/api_request.dart';

class CustomerNameRequest extends RemoteRequest {
  CustomerNameRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class CustomerGetPayTypeRequest extends RemoteRequest {
  CustomerGetPayTypeRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.getUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class CustomerMaterialTypeRequest extends RemoteRequest {
  CustomerMaterialTypeRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.getUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class CarriarTypeRequest extends RemoteRequest {
  CarriarTypeRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class TruckTypeRequest extends RemoteRequest {
  TruckTypeRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class BillingPartyRequest extends RemoteRequest {
  BillingPartyRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class GSTDetailsRequest extends RemoteRequest {
  GSTDetailsRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class FromCityRequest extends RemoteRequest {
  FromCityRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class FromCityOriginRequest extends RemoteRequest {
  FromCityOriginRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class DocketDetailsRequest extends RemoteRequest {
  DocketDetailsRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.commonBaseUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class EwayBillRequest extends RemoteRequest {
  EwayBillRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.ebUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}

class EwayBillBookeRequest extends RemoteRequest {
  EwayBillBookeRequest({required Map<String, dynamic> request}) {
    initialize(request);
  }

  void initialize(Map<String, dynamic> request) {
    url = AppUrls.ebCreateUrl;
    requestBody = request;
    type = APIRequestType.post;
  }
}
