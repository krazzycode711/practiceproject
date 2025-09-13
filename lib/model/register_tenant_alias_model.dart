// To parse this JSON data, do
//
//     final registerTenantAliasModel = registerTenantAliasModelFromJson(jsonString);

import 'dart:convert';

List<RegisterTenantAliasModel> registerTenantAliasModelFromJson(String str) =>
    List<RegisterTenantAliasModel>.from(
        json.decode(str).map((x) => RegisterTenantAliasModel.fromJson(x)));

String registerTenantAliasModelToJson(List<RegisterTenantAliasModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RegisterTenantAliasModel {
  String? organizationName;
  String? organizationPrefix;
  String? organizationId;
  String? companyImage;
  String? mobileAppLogo;
  dynamic tagLine;

  RegisterTenantAliasModel({
    this.organizationName,
    this.organizationPrefix,
    this.organizationId,
    this.companyImage,
    this.mobileAppLogo,
    this.tagLine,
  });

  factory RegisterTenantAliasModel.fromJson(Map<String, dynamic> json) =>
      RegisterTenantAliasModel(
        organizationName: json["OrganizationName"],
        organizationPrefix: json["OrganizationPrefix"],
        organizationId: json["OrganizationId"],
        companyImage: json["CompanyImage"],
        mobileAppLogo: json["MobileAppLogo"],
        tagLine: json["TagLine"],
      );

  Map<String, dynamic> toJson() => {
        "OrganizationName": organizationName,
        "OrganizationPrefix": organizationPrefix,
        "OrganizationId": organizationId,
        "CompanyImage": companyImage,
        "MobileAppLogo": mobileAppLogo,
        "TagLine": tagLine,
      };
}
