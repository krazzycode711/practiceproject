import 'dart:convert';

List<FromCityResponseModel> fromCityListModelFromJson(String str) =>
    List<FromCityResponseModel>.from(
        json.decode(str).map((x) => FromCityResponseModel.fromJson(x)));

String fromCityListModelToJson(List<FromCityResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<dynamic> fromCityModelToJson(List<FromCityResponseModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class FromCityResponseModel {
  bool? success;
  String? message;
  List<FromCityData>? data;

  FromCityResponseModel({this.success, this.message, this.data});

  FromCityResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <FromCityData>[];
      json['data'].forEach((v) {
        data!.add(new FromCityData.fromJson(v));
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

List<dynamic> fromCityDataToJson(List<FromCityData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class FromCityData {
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

  FromCityData(
      {this.locCode,
        this.locName,
        this.reportLoc,
        this.locPincode,
        this.locRegion,
        this.locCountry,
        this.locCity,
        this.locState,
        this.locStateId,
        this.companyCode});

  FromCityData.fromJson(Map<String, dynamic> json) {
    final dynamic code = json['locCode'];
    locCode = code != null ? code.toString() : null;

    locName = json['locName'];
    reportLoc = json['reportLoc'];
    locPincode = json['locPincode'] is int ? json['locPincode'] : int.tryParse(json['locPincode']?.toString() ?? '');
    locRegion = json['locRegion'];
    locCountry = json['locCountry'];
    locCity = json['locCity'];
    locState = json['locState'];
    locStateId = json['locStateId'] is int ? json['locStateId'] : int.tryParse(json['locStateId']?.toString() ?? '');
    companyCode = json['companyCode'] is int ? json['companyCode'] : int.tryParse(json['companyCode']?.toString() ?? '');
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

