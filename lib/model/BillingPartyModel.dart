import 'dart:convert';

List<BillingPartyModel> billingListModelFromJson(String str) =>
    List<BillingPartyModel>.from(
        json.decode(str).map((x) => BillingPartyModel.fromJson(x)));

String billingListModelToJson(List<BillingPartyModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<dynamic> billingModelToJson(List<BillingPartyModel> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class BillingPartyModel {
  bool? success;
  String? message;
  List<BillingParty>? data;

  BillingPartyModel({this.success, this.message, this.data});

  BillingPartyModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <BillingParty>[];
      json['data'].forEach((v) {
        data!.add(new BillingParty.fromJson(v));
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

List<dynamic> billingPartyModelToJson(List<BillingParty> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));

class BillingParty {
  String? customerName;
  int? pinCode;
  String? city;
  String? state;
  String? country;
  String? customerCode;
  int? companyCode;

  BillingParty(
      {this.customerName,
        this.pinCode,
        this.city,
        this.state,
        this.country,
        this.customerCode,
        this.companyCode});

  BillingParty.fromJson(Map<String, dynamic> json) {
    customerName = json['customerName'];
    pinCode = json['PinCode'];
    city = json['city'];
    state = json['state'];
    country = json['Country'];
    customerCode = json['customerCode'];
    companyCode = json['companyCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerName'] = this.customerName;
    data['PinCode'] = this.pinCode;
    data['city'] = this.city;
    data['state'] = this.state;
    data['Country'] = this.country;
    data['customerCode'] = this.customerCode;
    data['companyCode'] = this.companyCode;
    return data;
  }
}

