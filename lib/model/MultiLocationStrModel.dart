List<dynamic> multiLocationlToJsonCheck(List<MultiLocationStrModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class MultiLocationStrModel{
  String? location;

  MultiLocationStrModel({this.location});

  MultiLocationStrModel.fromJson(Map<String, dynamic> json) {
    location = json['multiLocation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['multiLocation'] = this.location;
    return data;
  }
}