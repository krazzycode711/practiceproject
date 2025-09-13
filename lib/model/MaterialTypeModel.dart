class MaterialTypeModel {
  bool? success;
  String? message;
  List<MaterialTypeData>? data;

  MaterialTypeModel({this.success, this.message, this.data});

  MaterialTypeModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <MaterialTypeData>[];
      json['data'].forEach((v) {
        data!.add(new MaterialTypeData.fromJson(v));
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

List<dynamic> mTypeModelToJson(List<MaterialTypeData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class MaterialTypeData {
  String? sId;
  String? codeId;
  String? codeDesc;
  bool? activeFlag;
  String? codeType;
  String? entryBy;
  String? entryDate;
  int? cID;
  int? companyCode;

  MaterialTypeData(
      {this.sId,
        this.codeId,
        this.codeDesc,
        this.activeFlag,
        this.codeType,
        this.entryBy,
        this.entryDate,
        this.cID,
        this.companyCode});

  MaterialTypeData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    codeId = json['codeId'];
    codeDesc = json['codeDesc'];
    activeFlag = json['activeFlag'];
    codeType = json['codeType'];
    entryBy = json['entryBy'];
    entryDate = json['entryDate'];
    cID = json['cID'];
    companyCode = json['companyCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['codeId'] = this.codeId;
    data['codeDesc'] = this.codeDesc;
    data['activeFlag'] = this.activeFlag;
    data['codeType'] = this.codeType;
    data['entryBy'] = this.entryBy;
    data['entryDate'] = this.entryDate;
    data['cID'] = this.cID;
    data['companyCode'] = this.companyCode;
    return data;
  }
}
