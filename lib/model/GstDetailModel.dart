class GstDetailModel {
  final String id;
  final int cID;
  final String custCode;
  final String custName;
  final String custPhone;
  final String altPhone;
  final String address;
  final String gstNo;
  final String location;
  final String entryBy;
  final DateTime entryDate;
  final String entryLocation;

  GstDetailModel({
    required this.id,
    required this.cID,
    required this.custCode,
    required this.custName,
    required this.custPhone,
    required this.altPhone,
    required this.address,
    required this.gstNo,
    required this.location,
    required this.entryBy,
    required this.entryDate,
    required this.entryLocation,
  });

  factory GstDetailModel.fromJson(Map<String, dynamic> json) {
    return GstDetailModel(
      id: json['_id'],
      cID: json['cID'],
      custCode: json['cUSTCD'],
      custName: json['cUSTNM'],
      custPhone: json['cUSTPH'].toString(),
      altPhone: json['aLTPH'] ?? '',
      address: json['aDD'],
      gstNo: json['gSTNO'],
      location: json['lOC'],
      entryBy: json['eNTBY'],
      entryDate: DateTime.parse(json['eNTDT']),
      entryLocation: json['eNTLOC'],
    );
  }
}
