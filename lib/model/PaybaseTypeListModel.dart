import 'dart:convert';

List<PaybaseTypeListModel> paymentListModelFromJson(String str) =>
    List<PaybaseTypeListModel>.from(
        json.decode(str).map((x) => PaybaseTypeListModel.fromJson(x)));

String paybaseListModelToJson(List<PaybaseTypeListModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<dynamic> paybaseModelToJson(List<PaybaseTypeListModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class PaybaseTypeListModel {
  bool? success;
  String? message;
  List<PaybaseTypeData>? data;

  PaybaseTypeListModel({this.success, this.message, this.data});

  PaybaseTypeListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <PaybaseTypeData>[];
      json['data'].forEach((v) {
        data!.add(new PaybaseTypeData.fromJson(v));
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

List<dynamic> paybaseTypeDataModelToJson(List<PaybaseTypeData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class PaybaseTypeData {
  String? codeId;
  String? codeDesc;
  String? codeType;
  bool? activeFlag;
  int? companyCode;

  PaybaseTypeData({this.codeId,this.codeDesc, this.codeType, this.activeFlag, this.companyCode});

  PaybaseTypeData.fromJson(Map<String, dynamic> json) {
    codeId = json['codeId'];
    codeDesc = json['codeDesc'];
    codeType = json['codeType'];
    activeFlag = json['activeFlag'];
    companyCode = json['companyCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['codeId'] = this.codeId;
    data['codeDesc'] = this.codeDesc;
    data['codeType'] = this.codeType;
    data['activeFlag'] = this.activeFlag;
    data['companyCode'] = this.companyCode;
    return data;
  }
}

