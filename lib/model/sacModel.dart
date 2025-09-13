class SacModel {
  bool? success;
  String? message;
  List<SacData>? sacData;

  SacModel({this.success, this.message, this.sacData});

  SacModel.fromJson(Map<String, dynamic> json) {
    success = json['success'] == true || json['success'] == "true";
    message = json['message']?.toString();
    if (json['data'] != null) {
      sacData = <SacData>[];
      json['data'].forEach((v) {
        sacData!.add(SacData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = success;
    data['message'] = message;
    if (sacData != null) {
      data['data'] = sacData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

/// Convert List<SacData> -> List<Map> for dropdown
List<dynamic> sacModelToJson(List<SacData> data) =>
    List<dynamic>.from(data.map((x) {
      final map = x.toJson();
      map['label'] = "${x.sHCD ?? ''} : ${x.sNM ?? ''} (${x.gSTRT ?? ''}%)";
      return map;
    }));

class SacData {
  String? sId;
  String? tYP;
  String? sHCD;
  String? sID;
  String? sNM;
  String? gSTRT;

  SacData({this.sId, this.tYP, this.sHCD, this.sID, this.sNM, this.gSTRT});

  SacData.fromJson(Map<String, dynamic> json) {
    sId = json['_id']?.toString();
    tYP = json['TYP']?.toString();
    sHCD = json['SHCD']?.toString();
    sID = json['SID']?.toString();
    sNM = json['SNM']?.toString();
    gSTRT = json['GSTRT']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['_id'] = sId;
    data['TYP'] = tYP;
    data['SHCD'] = sHCD;
    data['SID'] = sID;
    data['SNM'] = sNM;
    data['GSTRT'] = gSTRT;
    return data;
  }
}
