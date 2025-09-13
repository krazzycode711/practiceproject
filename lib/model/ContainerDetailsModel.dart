class ContainerDetailsModel {
  bool? success;
  String? message;
  List<ContainerData>? data;

  ContainerDetailsModel({this.success, this.message, this.data});

  ContainerDetailsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ContainerData>[];
      json['data'].forEach((v) {
        data!.add(new ContainerData.fromJson(v));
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

List<dynamic> containerToJson(List<ContainerData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class ContainerData {
  int? companyCode;
  String? containerCode;
  String? containerName;
  String? containerType;
  String? loadCapacity;
  bool? activeFlag;

  ContainerData(
      {this.companyCode,
        this.containerCode,
        this.containerName,
        this.containerType,
        this.loadCapacity,
        this.activeFlag});

  ContainerData.fromJson(Map<String, dynamic> json) {
    companyCode = json['companyCode'];
    containerCode = json['containerCode'];
    containerName = json['containerName'];
    containerType = json['containerType'];
    loadCapacity = json['loadCapacity'];
    activeFlag = json['activeFlag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyCode'] = this.companyCode;
    data['containerCode'] = this.containerCode;
    data['containerName'] = this.containerName;
    data['containerType'] = this.containerType;
    data['loadCapacity'] = this.loadCapacity;
    data['activeFlag'] = this.activeFlag;
    return data;
  }
}
