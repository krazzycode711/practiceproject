import 'dart:convert';

List<PincodeList> pincodeListModelFromJson(String str) =>
    List<PincodeList>.from(
        json.decode(str).map((x) => PincodeList.fromJson(x)));

String pincodeListModelToJson(List<PincodeList> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<dynamic> pincodeModelToJson(List<PincodeList> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class PincodeListModel {
  String? errorMessage;
  bool? isSuccess;
  String? lastFetchedDateTime;
  List<PincodeList>? pincodeList;

  PincodeListModel(
      {this.errorMessage,
        this.isSuccess,
        this.lastFetchedDateTime,
        this.pincodeList});

  PincodeListModel.fromJson(Map<String, dynamic> json) {
    errorMessage = json['ErrorMessage'];
    isSuccess = json['IsSuccess'];
    lastFetchedDateTime = json['LastFetchedDateTime'];
    if (json['PincodeList'] != null) {
      pincodeList = <PincodeList>[];
      json['PincodeList'].forEach((v) {
        pincodeList!.add(new PincodeList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ErrorMessage'] = this.errorMessage;
    data['IsSuccess'] = this.isSuccess;
    data['LastFetchedDateTime'] = this.lastFetchedDateTime;
    if (this.pincodeList != null) {
      data['PincodeList'] = this.pincodeList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PincodeList {
  String? activeFlag;
  String? cityName;
  String? loccode;
  String? oDACategory;
  String? pincode;

  PincodeList(
      {this.activeFlag,
        this.cityName,
        this.loccode,
        this.oDACategory,
        this.pincode});

  PincodeList.fromJson(Map<String, dynamic> json) {
    activeFlag = json['ActiveFlag'];
    cityName = json['CityName'];
    loccode = json['Loccode'];
    oDACategory = json['ODACategory'];
    pincode = json['Pincode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ActiveFlag'] = this.activeFlag;
    data['CityName'] = this.cityName;
    data['Loccode'] = this.loccode;
    data['ODACategory'] = this.oDACategory;
    data['Pincode'] = this.pincode;
    return data;
  }
}
