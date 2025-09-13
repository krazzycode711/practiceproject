class DocketDetails {
  String docketNo;
  String vehicleNo;
  String statusName;
  String arrivalTime;
  String cLocation;
  int? totWeight;
  int? totPkg;
  final String? podUrl;

  DocketDetails({
    required this.docketNo,
    required this.vehicleNo,
    required this.statusName,
    required this.arrivalTime,
    required this.cLocation,
    required this.totWeight,
    required this.totPkg,
    this.podUrl,
  });

  factory DocketDetails.fromJson(Map<String, dynamic> json) {
    return DocketDetails(
      docketNo: json['dKTNO'] ?? "N/A",
      vehicleNo: json['vEHNO'] ?? "N/A",
      statusName: json['sTSNM'] ?? "N/A",
      arrivalTime: json['aRVTM'] ?? "N/A",
      cLocation: json['cLOC'] ?? "N/A",
      totWeight: json['tOTWT'] ?? "N/A",
      totPkg: json['tOTPKG'] ?? "N/A",
      podUrl: json['pOD'],
    );
  }
}


class DocketDetailsPodModel {
  bool? success;
  String? message;
  List<Data>? data;

  DocketDetailsPodModel({this.success, this.message, this.data});

  DocketDetailsPodModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  String? sId;
  int? cID;
  String? dKTNO;
  int? sFX;
  String? cLOC;
  String? cNO;
  String? nLoc;
  String? pRS;
  String? lS;
  String? mF;
  String? tHC;
  String? dRS;
  int? tOTWT;
  int? tOTPKG;
  String? vEHNO;
  String? aRRDT;
  int? aRRPKG;
  int? aRRWT;
  String? dEPPKG;
  String? dEPWT;
  String? dEPDT;
  String? sFXBAS;
  int? sTS;
  String? sTSNM;
  String? sTSTM;
  int? oPSSTS;
  bool? iSDEL;
  String? dELDT;
  String? dELPKG;
  String? dELWT;
  String? dELRES;
  String? dELPER;
  String? dELREL;
  String? eNTDT;
  String? eNTLOC;
  String? eNTBY;
  String? aRVTM;
  String? pOD;
  String? rBY;
  String? rMRK;

  Data(
      {this.sId,
        this.cID,
        this.dKTNO,
        this.sFX,
        this.cLOC,
        this.cNO,
        this.nLoc,
        this.pRS,
        this.lS,
        this.mF,
        this.tHC,
        this.dRS,
        this.tOTWT,
        this.tOTPKG,
        this.vEHNO,
        this.aRRDT,
        this.aRRPKG,
        this.aRRWT,
        this.dEPPKG,
        this.dEPWT,
        this.dEPDT,
        this.sFXBAS,
        this.sTS,
        this.sTSNM,
        this.sTSTM,
        this.oPSSTS,
        this.iSDEL,
        this.dELDT,
        this.dELPKG,
        this.dELWT,
        this.dELRES,
        this.dELPER,
        this.dELREL,
        this.eNTDT,
        this.eNTLOC,
        this.eNTBY,
        this.aRVTM,
        this.pOD,
        this.rBY,
        this.rMRK});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    cID = json['cID'];
    dKTNO = json['dKTNO'];
    sFX = json['sFX'];
    cLOC = json['cLOC'];
    cNO = json['cNO'];
    nLoc = json['nLoc'];
    pRS = json['pRS'];
    lS = json['lS'];
    mF = json['mF'];
    tHC = json['tHC'];
    dRS = json['dRS'];
    tOTWT = json['tOTWT'];
    tOTPKG = json['tOTPKG'];
    vEHNO = json['vEHNO'];
    aRRDT = json['aRRDT'];
    aRRPKG = json['aRRPKG'];
    aRRWT = json['aRRWT'];
    dEPPKG = json['dEPPKG'];
    dEPWT = json['dEPWT'];
    dEPDT = json['dEPDT'];
    sFXBAS = json['sFXBAS'];
    sTS = json['sTS'];
    sTSNM = json['sTSNM'];
    sTSTM = json['sTSTM'];
    oPSSTS = json['oPSSTS'];
    iSDEL = json['iSDEL'];
    dELDT = json['dELDT'];
    dELPKG = json['dELPKG'];
    dELWT = json['dELWT'];
    dELRES = json['dELRES'];
    dELPER = json['dELPER'];
    dELREL = json['dELREL'];
    eNTDT = json['eNTDT'];
    eNTLOC = json['eNTLOC'];
    eNTBY = json['eNTBY'];
    aRVTM = json['aRVTM'];
    pOD = json['pOD'];
    rBY = json['rBY'];
    rMRK = json['rMRK'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['cID'] = this.cID;
    data['dKTNO'] = this.dKTNO;
    data['sFX'] = this.sFX;
    data['cLOC'] = this.cLOC;
    data['cNO'] = this.cNO;
    data['nLoc'] = this.nLoc;
    data['pRS'] = this.pRS;
    data['lS'] = this.lS;
    data['mF'] = this.mF;
    data['tHC'] = this.tHC;
    data['dRS'] = this.dRS;
    data['tOTWT'] = this.tOTWT;
    data['tOTPKG'] = this.tOTPKG;
    data['vEHNO'] = this.vEHNO;
    data['aRRDT'] = this.aRRDT;
    data['aRRPKG'] = this.aRRPKG;
    data['aRRWT'] = this.aRRWT;
    data['dEPPKG'] = this.dEPPKG;
    data['dEPWT'] = this.dEPWT;
    data['dEPDT'] = this.dEPDT;
    data['sFXBAS'] = this.sFXBAS;
    data['sTS'] = this.sTS;
    data['sTSNM'] = this.sTSNM;
    data['sTSTM'] = this.sTSTM;
    data['oPSSTS'] = this.oPSSTS;
    data['iSDEL'] = this.iSDEL;
    data['dELDT'] = this.dELDT;
    data['dELPKG'] = this.dELPKG;
    data['dELWT'] = this.dELWT;
    data['dELRES'] = this.dELRES;
    data['dELPER'] = this.dELPER;
    data['dELREL'] = this.dELREL;
    data['eNTDT'] = this.eNTDT;
    data['eNTLOC'] = this.eNTLOC;
    data['eNTBY'] = this.eNTBY;
    data['aRVTM'] = this.aRVTM;
    data['pOD'] = this.pOD;
    data['rBY'] = this.rBY;
    data['rMRK'] = this.rMRK;
    return data;
  }
}
