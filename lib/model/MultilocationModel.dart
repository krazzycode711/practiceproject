class MultilocationModel {
  bool? success;
  String? message;
  List<MultiLocationData>? data;

  MultilocationModel({this.success, this.message, this.data});

  MultilocationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <MultiLocationData>[];
      json['data'].forEach((v) {
        data!.add(new MultiLocationData.fromJson(v));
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

List<dynamic> multiLocationlToJson(List<MultiLocationData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class MultiLocationData {
  List<String>? multiLocation;

  MultiLocationData({this.multiLocation});

  MultiLocationData.fromJson(Map<String, dynamic> json) {
    multiLocation = json['multiLocation'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['multiLocation'] = this.multiLocation;
    return data;
  }
}
