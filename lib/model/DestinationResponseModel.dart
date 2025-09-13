import 'dart:convert';

List<DestinationResponseModel> billingListModelFromJson(String str) =>
    List<DestinationResponseModel>.from(
        json.decode(str).map((x) => DestinationResponseModel.fromJson(x)));

String destinationListModelToJson(List<DestinationResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<dynamic> destinationToJson(List<DestinationResponseModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class DestinationModel {
  bool? success;
  String? message;
  List<DestinationResponseModel>? data;

  DestinationModel({this.success, this.message, this.data});

  DestinationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DestinationResponseModel>[];
      json['data'].forEach((v) {
        data!.add(new DestinationResponseModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

List<dynamic> destinationModelToJson(List<DestinationResponseModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class DestinationResponseModel {
  String? locCode;
  String? locName;
  String? reportLoc;
  int? locPincode;
  String? locRegion;
  String? locCountry;
  String? locCity;
  String? locState;
  int? locStateId;
  int? companyCode;

  DestinationResponseModel({this.locCode,
    this.locName,
    this.reportLoc,
    this.locPincode,
    this.locRegion,
    this.locCountry,
    this.locCity,
    this.locState,
    this.locStateId,
    this.companyCode});

  DestinationResponseModel.fromJson(Map<String, dynamic> json) {
    locCode = json['locCode'];
    locName = json['locName'];
    reportLoc = json['reportLoc'];
    locPincode = json['locPincode'];
    locRegion = json['locRegion'];
    locCountry = json['locCountry'];
    locCity = json['locCity'];
    locState = json['locState'];
    locStateId = json['locStateId'];
    companyCode = json['companyCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['locCode'] = this.locCode;
    data['locName'] = this.locName;
    data['reportLoc'] = this.reportLoc;
    data['locPincode'] = this.locPincode;
    data['locRegion'] = this.locRegion;
    data['locCountry'] = this.locCountry;
    data['locCity'] = this.locCity;
    data['locState'] = this.locState;
    data['locStateId'] = this.locStateId;
    data['companyCode'] = this.companyCode;
    return data;
  }
}

