class DeliveryLateReason {
  bool? success;
  String? message;
  List<LateReasonData>? data;

  DeliveryLateReason({this.success, this.message, this.data});

  DeliveryLateReason.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <LateReasonData>[];
      json['data'].forEach((v) {
        data!.add(new LateReasonData.fromJson(v));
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

List<dynamic> lateReasonToJson(List<LateReasonData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class LateReasonData {
  String? codeId;
  String? codeDesc;
  String? codeType;
  bool? activeFlag;
  int? companyCode;

  LateReasonData(
      {this.codeId,
        this.codeDesc,
        this.codeType,
        this.activeFlag,
        this.companyCode});

  LateReasonData.fromJson(Map<String, dynamic> json) {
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
