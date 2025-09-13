class QuickReq {
  String? action;
  Data? data;

  QuickReq({this.action, this.data});

  QuickReq.fromJson(Map<String, dynamic> json) {
    action = json['Action'];
    data = json['Data'] != null ? new Data.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Action'] = this.action;
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? companyCode;
  String? docType;
  String? branch;
  int? finYear;
  DataChange? dataChange;
  String? party;

  Data(
      {this.companyCode,
        this.docType,
        this.branch,
        this.finYear,
        this.dataChange,
        this.party});

  Data.fromJson(Map<String, dynamic> json) {
    companyCode = json['companyCode'];
    docType = json['docType'];
    branch = json['branch'];
    finYear = json['finYear'];
    dataChange = json['data_change'] != null
        ? new DataChange.fromJson(json['data_change'])
        : null;
    party = json['party'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyCode'] = this.companyCode;
    data['docType'] = this.docType;
    data['branch'] = this.branch;
    data['finYear'] = this.finYear;
    if (this.dataChange != null) {
      data['data'] = this.dataChange!.toJson();
    }
    data['party'] = this.party;
    return data;
  }
}

class DataChange {
  int? cID;
  String? dKTNO;
  String? dKTDT;
  String? pAYTYP;
  String? pAYTYPNM;
  String? mATTYP;
  String? mATTYPNM;
  String? bPARTY;
  String? bPARTYNM;
  String? oRGN;
  String? cLOC;
  bool? iSCOM;
  String? dEST;
  String? fCT;
  String? tCT;
  String? vEHNO;
  int? pKGS;
  int? aCTWT;
  int? cHRWT;
  int? cFTTOT;
  String? eNTDT;
  String? eNTBY;
  String? eNTLOC;
  int? oSTS;
  String? oSTSN;
  String? mOD;
  String? cURR;

  DataChange(
      {this.cID,
        this.dKTNO,
        this.dKTDT,
        this.mATTYP,
        this.mATTYPNM,
        this.pAYTYP,
        this.pAYTYPNM,
        this.bPARTY,
        this.bPARTYNM,
        this.oRGN,
        this.cLOC,
        this.iSCOM,
        this.dEST,
        this.fCT,
        this.tCT,
        this.vEHNO,
        this.pKGS,
        this.aCTWT,
        this.cHRWT,
        this.cFTTOT,
        this.eNTDT,
        this.eNTBY,
        this.eNTLOC,
        this.oSTS,
        this.oSTSN,
        this.mOD,
        this.cURR});

  DataChange.fromJson(Map<String, dynamic> json) {
    cID = json['cID'];
    dKTNO = json['dKTNO'];
    dKTDT = json['dKTDT'];
    mATTYP = json['mATTYP'];
    mATTYPNM = json['mATTYPNM'];
    pAYTYP = json['pAYTYP'];
    pAYTYPNM = json['pAYTYPNM'];
    bPARTY = json['bPARTY'];
    bPARTYNM = json['bPARTYNM'];
    oRGN = json['oRGN'];
    cLOC = json['cLOC'];
    iSCOM = json['iSCOM'];
    dEST = json['dEST'];
    fCT = json['fCT'];
    tCT = json['tCT'];
    vEHNO = json['vEHNO'];
    pKGS = json['pKGS'];
    aCTWT = json['aCTWT'];
    cHRWT = json['cHRWT'];
    cFTTOT = json['cFTTOT'];
    eNTDT = json['eNTDT'];
    eNTBY = json['eNTBY'];
    eNTLOC = json['eNTLOC'];
    oSTS = json['oSTS'];
    oSTSN = json['oSTSN'];
    mOD = json['mOD'];
    cURR = json['cURR'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cID'] = this.cID;
    data['dKTNO'] = this.dKTNO;
    data['dKTDT'] = this.dKTDT;
    data['mATTYP'] = this.mATTYP;
    data['mATTYPNM'] = this.mATTYPNM;
    data['pAYTYP'] = this.pAYTYP;
    data['pAYTYPNM'] = this.pAYTYPNM;
    data['bPARTY'] = this.bPARTY;
    data['bPARTYNM'] = this.bPARTYNM;
    data['oRGN'] = this.oRGN;
    data['cLOC'] = this.cLOC;
    data['iSCOM'] = this.iSCOM;
    data['dEST'] = this.dEST;
    data['fCT'] = this.fCT;
    data['tCT'] = this.tCT;
    data['vEHNO'] = this.vEHNO;
    data['pKGS'] = this.pKGS;
    data['aCTWT'] = this.aCTWT;
    data['cHRWT'] = this.cHRWT;
    data['cFTTOT'] = this.cFTTOT;
    data['eNTDT'] = this.eNTDT;
    data['eNTBY'] = this.eNTBY;
    data['eNTLOC'] = this.eNTLOC;
    data['oSTS'] = this.oSTS;
    data['oSTSN'] = this.oSTSN;
    data['mOD'] = this.mOD;
    data['cURR'] = this.cURR;
    return data;
  }
}
