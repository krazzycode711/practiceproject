class DocketDeliveryReq {
  String? action;
  DeliveryReqData? data;

  DocketDeliveryReq({this.action, this.data});

  DocketDeliveryReq.fromJson(Map<String, dynamic> json) {
    action = json['Action'];
    data = json['Data'] != null ? new DeliveryReqData.fromJson(json['Data']) : null;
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

class DeliveryReqData {
  String? mODBY;
  String? mODDT;
  String? mODLOC;
  String? dKTNO;
  String? pKGS;
  int? vOL;
  String? wT;
  String? sFX;
  String? dPKGS;
  String? dVOL;
  String? dWT;
  bool? iSDEL;
  int? dLSTS;
  String? dLSTSNM;
  String? dLTYP;
  String? dLTYPNM;
  String? dLRES;
  String? dLREL;
  String? dLPER;
  String? person;
  String? reason;
  String? ltReason;
  String? delParRes;
  String? pod;
  String? dRSNO;
  String? dRSDT;
  String? statusCd;
  String? status;
  String? remarks;
  String? bookedPkgs;
  String? arrivedPkgs;
  String? deliveryPkgs;
  String? cODDODCharges;
  String? codDodPaid;
  String? dateTime;
  String? startKm;
  String? branch;
  String? timeZone;
  int? companyCode;

  DeliveryReqData(
      {this.mODBY,
        this.mODDT,
        this.mODLOC,
        this.dKTNO,
        this.pKGS,
        this.vOL,
        this.wT,
        this.sFX,
        this.dPKGS,
        this.dVOL,
        this.dWT,
        this.iSDEL,
        this.dLSTS,
        this.dLSTSNM,
        this.dLTYP,
        this.dLTYPNM,
        this.dLRES,
        this.dLREL,
        this.dLPER,
        this.person,
        this.reason,
        this.ltReason,
        this.delParRes,
        this.pod,
        this.dRSNO,
        this.dRSDT,
        this.statusCd,
        this.status,
        this.remarks,
        this.bookedPkgs,
        this.arrivedPkgs,
        this.deliveryPkgs,
        this.cODDODCharges,
        this.codDodPaid,
        this.dateTime,
        this.startKm,
        this.branch,
        this.timeZone,
        this.companyCode});

  DeliveryReqData.fromJson(Map<String, dynamic> json) {
    mODBY = json['mODBY'];
    mODDT = json['mODDT'];
    mODLOC = json['mODLOC'];
    dKTNO = json['dKTNO'];
    pKGS = json['pKGS'];
    vOL = json['vOL'];
    wT = json['wT'];
    sFX = json['sFX'];
    dPKGS = json['dPKGS'];
    dVOL = json['dVOL'];
    dWT = json['dWT'];
    iSDEL = json['iSDEL'];
    dLSTS = json['dLSTS'];
    dLSTSNM = json['dLSTSNM'];
    dLTYP = json['dLTYP'];
    dLTYPNM = json['dLTYPNM'];
    dLRES = json['dLRES'];
    dLREL = json['dLREL'];
    dLPER = json['dLPER'];
    person = json['person'];
    reason = json['reason'];
    ltReason = json['ltReason'];
    delParRes = json['delParRes'];
    pod = json['pod'];
    dRSNO = json['dRSNO'];
    dRSDT = json['dRSDT'];
    statusCd = json['statusCd'];
    status = json['status'];
    remarks = json['remarks'];
    bookedPkgs = json['bookedPkgs'];
    arrivedPkgs = json['arrivedPkgs'];
    deliveryPkgs = json['deliveryPkgs'];
    cODDODCharges = json['cODDODCharges'];
    codDodPaid = json['codDodPaid'];
    dateTime = json['dateTime'];
    startKm = json['startKm'];
    branch = json['branch'];
    timeZone = json['timeZone'];
    companyCode = json['companyCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mODBY'] = this.mODBY;
    data['mODDT'] = this.mODDT;
    data['mODLOC'] = this.mODLOC;
    data['dKTNO'] = this.dKTNO;
    data['pKGS'] = this.pKGS;
    data['vOL'] = this.vOL;
    data['wT'] = this.wT;
    data['sFX'] = this.sFX;
    data['dPKGS'] = this.dPKGS;
    data['dVOL'] = this.dVOL;
    data['dWT'] = this.dWT;
    data['iSDEL'] = this.iSDEL;
    data['dLSTS'] = this.dLSTS;
    data['dLSTSNM'] = this.dLSTSNM;
    data['dLTYP'] = this.dLTYP;
    data['dLTYPNM'] = this.dLTYPNM;
    data['dLRES'] = this.dLRES;
    data['dLREL'] = this.dLREL;
    data['dLPER'] = this.dLPER;
    data['person'] = this.person;
    data['reason'] = this.reason;
    data['ltReason'] = this.ltReason;
    data['delParRes'] = this.delParRes;
    data['pod'] = this.pod;
    data['dRSNO'] = this.dRSNO;
    data['dRSDT'] = this.dRSDT;
    data['statusCd'] = this.statusCd;
    data['status'] = this.status;
    data['remarks'] = this.remarks;
    data['bookedPkgs'] = this.bookedPkgs;
    data['arrivedPkgs'] = this.arrivedPkgs;
    data['deliveryPkgs'] = this.deliveryPkgs;
    data['cODDODCharges'] = this.cODDODCharges;
    data['codDodPaid'] = this.codDodPaid;
    data['dateTime'] = this.dateTime;
    data['startKm'] = this.startKm;
    data['branch'] = this.branch;
    data['timeZone'] = this.timeZone;
    data['companyCode'] = this.companyCode;
    return data;
  }
}
