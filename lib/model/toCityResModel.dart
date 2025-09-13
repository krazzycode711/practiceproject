class ToCityResModel {
  bool? success;
  String? message;
  List<CityToData>? data;

  ToCityResModel({this.success, this.message, this.data});

  ToCityResModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CityToData>[];
      json['data'].forEach((v) {
        data!.add(new CityToData.fromJson(v));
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

List<dynamic> toCityDataToJson(List<CityToData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class CityToData {
  int? pIN;
  int? sT;
  String? cT;

  CityToData({this.pIN, this.sT, this.cT});

  CityToData.fromJson(Map<String, dynamic> json) {
    pIN = json['PIN'];
    sT = json['ST'];
    cT = json['CT'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PIN'] = this.pIN;
    data['ST'] = this.sT;
    data['CT'] = this.cT;
    return data;
  }
}

/*class CityToData {
  String? cT;

  CityToData({this.cT});

  CityToData.fromJson(Map<String, dynamic> json) {
    cT = json['CT'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['CT'] = this.cT;
    return data;
  }
}*/
