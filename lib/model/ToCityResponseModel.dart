import 'dart:convert';

List<ToCityResponseModel> toCityListModelFromJson(String str) =>
    List<ToCityResponseModel>.from(
        json.decode(str).map((x) => ToCityResponseModel.fromJson(x)));

String toCityListModelToJson(List<ToCityResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<dynamic> toCityToJson(List<ToCityResponseModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class ToCityModel {
  bool? success;
  String? message;
  List<ToCityResponseModel>? data;

  ToCityModel({this.success, this.message, this.data});

  ToCityModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ToCityResponseModel>[];
      json['data'].forEach((v) {
        data!.add(new ToCityResponseModel.fromJson(v));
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

List<dynamic> toCityModelToJson(List<ToCityResponseModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class ToCityResponseModel {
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

  ToCityResponseModel(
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

  ToCityResponseModel.fromJson(Map<String, dynamic> json) {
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
