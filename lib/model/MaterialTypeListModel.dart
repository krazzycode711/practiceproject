
import 'dart:convert';

List<MaterialTypeListModel> materialListModelFromJson(String str) =>
    List<MaterialTypeListModel>.from(
        json.decode(str).map((x) => MaterialTypeListModel.fromJson(x)));

String materialListModelToJson(List<MaterialTypeListModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<dynamic> materialModelToJson(List<MaterialTypeListModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class MaterialTypeListModel {
  bool? success;
  String? message;
  List<MaterialData>? data;

  MaterialTypeListModel({this.success, this.message, this.data});

  MaterialTypeListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <MaterialData>[];
      json['data'].forEach((v) {
        data!.add(new MaterialData.fromJson(v));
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

List<dynamic> materialTypeDataModelToJson(List<MaterialData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class MaterialData {
  String? codeId;
  String? codeDesc;
  String? codeType;
  bool? activeFlag;
  int? companyCode;

  MaterialData(
      {this.codeId,
        this.codeDesc,
        this.codeType,
        this.activeFlag,
        this.companyCode});

  MaterialData.fromJson(Map<String, dynamic> json) {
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
