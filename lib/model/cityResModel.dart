class CityResModel {
  bool? success;
  String? message;
  List<CityData>? data;

  CityResModel({this.success, this.message, this.data});

  CityResModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CityData>[];
      json['data'].forEach((v) {
        data!.add(new CityData.fromJson(v));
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
List<dynamic> cityDataToJson(List<CityData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class CityData {
  int? pIN;
  int? sT;
  String? cT;

  CityData({this.pIN, this.sT, this.cT});

  CityData.fromJson(Map<String, dynamic> json) {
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
/*class CityResModel {
  bool? success;
  String? message;
  List<CityData>? data;

  CityResModel({this.success, this.message, this.data});

  CityResModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CityData>[];
      json['data'].forEach((v) {
        data!.add(new CityData.fromJson(v));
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

List<dynamic> cityDataToJson(List<CityData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class CityData {
  String? cT;

  CityData({this.cT});

  CityData.fromJson(Map<String, dynamic> json) {
    cT = json['CT'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['CT'] = this.cT;
    return data;
  }
}*/
