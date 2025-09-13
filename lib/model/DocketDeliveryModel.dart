class DocketDeliveryModel {
  bool? success;
  String? message;
  List<DeliveryUpdateData>? data;

  DocketDeliveryModel({this.success, this.message, this.data});

  DocketDeliveryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DeliveryUpdateData>[];
      json['data'].forEach((v) {
        data!.add(new DeliveryUpdateData.fromJson(v));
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
/*
List<dynamic> deliveryModelToJson(List<DeliveryUpdateData> data) =>
    List<dynamic>.from(data.map((x) => x.toJson()));*/

class DeliveryUpdateData {
  String? sId;
  int? cID;
  String? dKTNO;
  String? sFX;
  String? cLOC;
  String? oRGN;
  String? dEST;
  String? aCTWT;
  String? cHRWT;
  String? pKGS;
  String? cFTTOT;
  String? vEHNO;
  String? sTS;
  String? sTSNM;
  String? bookingDate;
  String? sTSTM;
  String? oPSSTS;
  bool? iSDEL;
  String? eNTDT;
  String? eNTLOC;
  String? eNTBY;
  String? mODBY;
  String? mODDT;
  String? mODLOC;
  String? lSNO;
  String? mFNO;
  String? tHC;
  String? dRSNO;
  Dockets? dockets;

  DeliveryUpdateData(
      {this.sId,
        this.cID,
        this.dKTNO,
        this.sFX,
        this.cLOC,
        this.oRGN,
        this.dEST,
        this.aCTWT,
        this.cHRWT,
        this.pKGS,
        this.cFTTOT,
        this.vEHNO,
        this.sTS,
        this.sTSNM,
        this.bookingDate,
        this.sTSTM,
        this.oPSSTS,
        this.iSDEL,
        this.eNTDT,
        this.eNTLOC,
        this.eNTBY,
        this.mODBY,
        this.mODDT,
        this.mODLOC,
        this.lSNO,
        this.mFNO,
        this.tHC,
        this.dRSNO,
        this.dockets});

  DeliveryUpdateData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    cID = json['cID'];
    dKTNO = json['dKTNO'];
    sFX = convertToString(json['sFX']);
    cLOC = json['cLOC'];
    oRGN = json['oRGN'];
    dEST = json['dEST'];
    aCTWT = convertToString(json['aCTWT']);
    cHRWT = convertToString(json['cHRWT']);
    pKGS = convertToString(json['pKGS']);
    cFTTOT = convertToString(json['cFTTOT']);
    vEHNO = json['vEHNO'];
    sTS = convertToString(json['sTS']);
    sTSNM = json['sTSNM'];
    bookingDate = json['bookingDate'];
    sTSTM = json['sTSTM'];
    oPSSTS = json['oPSSTS'];
    iSDEL = json['iSDEL'];
    eNTDT = json['eNTDT'];
    eNTLOC = json['eNTLOC'];
    eNTBY = json['eNTBY'];
    mODBY = json['mODBY'];
    mODDT = json['mODDT'];
    mODLOC = json['mODLOC'];
    lSNO = json['lSNO'];
    mFNO = json['mFNO'];
    tHC = json['tHC'];
    dRSNO = json['dRSNO'];
    dockets = json['dockets'] != null ? new Dockets.fromJson(json['dockets']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['cID'] = this.cID;
    data['dKTNO'] = this.dKTNO;
    data['sFX'] = this.sFX;
    data['cLOC'] = this.cLOC;
    data['oRGN'] = this.oRGN;
    data['dEST'] = this.dEST;
    data['aCTWT'] = this.aCTWT;
    data['cHRWT'] = this.cHRWT;
    data['pKGS'] = this.pKGS;
    data['cFTTOT'] = this.cFTTOT;
    data['vEHNO'] = this.vEHNO;
    data['sTS'] = this.sTS;
    data['sTSNM'] = this.sTSNM;
    data['bookingDate'] = this.bookingDate;
    data['sTSTM'] = this.sTSTM;
    data['oPSSTS'] = this.oPSSTS;
    data['iSDEL'] = this.iSDEL;
    data['eNTDT'] = this.eNTDT;
    data['eNTLOC'] = this.eNTLOC;
    data['eNTBY'] = this.eNTBY;
    data['mODBY'] = this.mODBY;
    data['mODDT'] = this.mODDT;
    data['mODLOC'] = this.mODLOC;
    data['lSNO'] = this.lSNO;
    data['mFNO'] = this.mFNO;
    data['tHC'] = this.tHC;
    data['dRSNO'] = this.dRSNO;
    if (this.dockets != null) {
      data['dockets'] = this.dockets!.toJson();
    }
    return data;
  }

  String convertToString(dynamic value) {
    if (value == null) {
      return "0.0"; // Return a default string for null values
    }
    if (value is int || value is double) {
      return value.toString(); // Convert int or double to string
    }
    return "0.0"; // Fallback in case value is neither int nor double
  }
}

class Dockets {
  String? sId;
  int? cID;
  String? dKTNO;
  String? dKTDT;
  String? pAYTYP;
  String? pAYTYPNM;
  String? bPARTY;
  String? bPARTYNM;
  String? oRGN;
  String? cLOC;
  bool? iSCOM;
  String? dEST;
  String? fCT;
  String? tCT;
  String? vEHNO;
  String? pKGS;
  String? aCTWT;
  String? cHRWT;
  String? cFTTOT;
  String? eNTDT;
  String? eNTBY;
  String? eNTLOC;
  String? oSTS;
  String? oSTSN;
  String? mOD;
  String? cURR;
  String? docNo;
  APP? aPP;
  String? cFTRATO;
  String? cONTRACT;
  CSGE? cSGE;
  CSGE? cSGN;
  String? eDD;
  String? fRTAMT;
  String? fRTRT;
  String? fRTRTY;
  String? fRTRTYN;
  String? fSTS;
  String? fSTSN;
  String? gROAMT;
  String? gSTAMT;
  String? gSTCHAMT;
  String? iNVTOT;
  bool? iSAPP;
  bool? iSLOCAL;
  bool? iSODA;
  bool? iSVOL;
  String? oTHAMT;
  String? pARTQTY;
  String? pKGTY;
  String? pKGTYN;
  String? rCM;
  String? rSKTY;
  String? rSKTYN;
  String? sVCTYP;
  String? sVCTYPN;
  String? tOTAMT;
  String? tRNMOD;
  String? tRNMODNM;

  Dockets(
      {this.sId,
        this.cID,
        this.dKTNO,
        this.dKTDT,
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
        this.cURR,
        this.docNo,
        this.aPP,
        this.cFTRATO,
        this.cONTRACT,
        this.cSGE,
        this.cSGN,
        this.eDD,
        this.fRTAMT,
        this.fRTRT,
        this.fRTRTY,
        this.fRTRTYN,
        this.fSTS,
        this.fSTSN,
        this.gROAMT,
        this.gSTAMT,
        this.gSTCHAMT,
        this.iNVTOT,
        this.iSAPP,
        this.iSLOCAL,
        this.iSODA,
        this.iSVOL,
        this.oTHAMT,
        this.pARTQTY,
        this.pKGTY,
        this.pKGTYN,
        this.rCM,
        this.rSKTY,
        this.rSKTYN,
        this.sVCTYP,
        this.sVCTYPN,
        this.tOTAMT,
        this.tRNMOD,
        this.tRNMODNM});

  Dockets.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    cID = json['cID'];
    dKTNO = json['dKTNO'];
    dKTDT = json['dKTDT'];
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
    pKGS = convertToString(json['pKGS']);
    aCTWT = convertToString(json['aCTWT']);
    cHRWT = convertToString(json['cHRWT']);
    cFTTOT = convertToString(json['cFTTOT']);
    eNTDT = json['eNTDT'];
    eNTBY = json['eNTBY'];
    eNTLOC = json['eNTLOC'];
    oSTS = convertToString(json['oSTS']);
    oSTSN = json['oSTSN'];
    mOD = json['mOD'];
    cURR = json['cURR'];
    docNo = json['docNo'];
    aPP = json['aPP'] != null ? new APP.fromJson(json['aPP']) : null;
    cFTRATO = convertToString(json['cFTRATO']);
    cONTRACT = json['cONTRACT'];
    cSGE = json['cSGE'] != null ? new CSGE.fromJson(json['cSGE']) : null;
    cSGN = json['cSGN'] != null ? new CSGE.fromJson(json['cSGN']) : null;
    eDD = json['eDD'];
    fRTAMT = convertToString(json['fRTAMT']);
    fRTRT = convertToString(json['fRTRT']);
    fRTRTY = json['fRTRTY'];
    fRTRTYN = json['fRTRTYN'];
    fSTS = convertToString(json['fSTS']);
    fSTSN = json['fSTSN'];
    gROAMT = convertToString(json['gROAMT']);
    gSTAMT = convertToString(json['gSTAMT']);
    gSTCHAMT = convertToString(json['gSTCHAMT']);
    iNVTOT = convertToString(json['iNVTOT']);
    iSAPP = json['iSAPP'];
    iSLOCAL = json['iSLOCAL'];
    iSODA = json['iSODA'];
    iSVOL = json['iSVOL'];
    oTHAMT = convertToString(json['oTHAMT']);
    pARTQTY = convertToString(json['pARTQTY']);
    pKGTY = json['pKGTY'];
    pKGTYN = json['pKGTYN'];
    rCM = json['rCM'];
    rSKTY = json['rSKTY'];
    rSKTYN = json['rSKTYN'];
    sVCTYP = json['sVCTYP'];
    sVCTYPN = json['sVCTYPN'];
    tOTAMT = convertToString(json['tOTAMT']);
    tRNMOD = json['tRNMOD'];
    tRNMODNM = json['tRNMODNM'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['cID'] = this.cID;
    data['dKTNO'] = this.dKTNO;
    data['dKTDT'] = this.dKTDT;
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
    data['docNo'] = this.docNo;
    if (this.aPP != null) {
      data['aPP'] = this.aPP!.toJson();
    }
    data['cFTRATO'] = this.cFTRATO;
    data['cONTRACT'] = this.cONTRACT;
    if (this.cSGE != null) {
      data['cSGE'] = this.cSGE!.toJson();
    }
    if (this.cSGN != null) {
      data['cSGN'] = this.cSGN!.toJson();
    }
    data['eDD'] = this.eDD;
    data['fRTAMT'] = this.fRTAMT;
    data['fRTRT'] = this.fRTRT;
    data['fRTRTY'] = this.fRTRTY;
    data['fRTRTYN'] = this.fRTRTYN;
    data['fSTS'] = this.fSTS;
    data['fSTSN'] = this.fSTSN;
    data['gROAMT'] = this.gROAMT;
    data['gSTAMT'] = this.gSTAMT;
    data['gSTCHAMT'] = this.gSTCHAMT;
    data['iNVTOT'] = this.iNVTOT;
    data['iSAPP'] = this.iSAPP;
    data['iSLOCAL'] = this.iSLOCAL;
    data['iSODA'] = this.iSODA;
    data['iSVOL'] = this.iSVOL;
    data['oTHAMT'] = this.oTHAMT;
    data['pARTQTY'] = this.pARTQTY;
    data['pKGTY'] = this.pKGTY;
    data['pKGTYN'] = this.pKGTYN;
    data['rCM'] = this.rCM;
    data['rSKTY'] = this.rSKTY;
    data['rSKTYN'] = this.rSKTYN;
    data['sVCTYP'] = this.sVCTYP;
    data['sVCTYPN'] = this.sVCTYPN;
    data['tOTAMT'] = this.tOTAMT;
    data['tRNMOD'] = this.tRNMOD;
    data['tRNMODNM'] = this.tRNMODNM;
    return data;
  }

  double parseToDouble(dynamic value) {
    if (value == null) {
      return 0.0;
    }
    if (value is int) {
      return value.toDouble();
    }
    if (value is double) {
      return value;
    }
    return double.tryParse(value.toString()) ?? 0.0;
  }
  String convertToString(dynamic value) {
    if (value == null) {
      return "0.0"; // Return a default string for null values
    }
    if (value is int || value is double) {
      return value.toString(); // Convert int or double to string
    }
    return "0.0"; // Fallback in case value is neither int nor double
  }
}

class APP {
  String? aPPHNO;
  String? aPPRMK;
  String? aPNM;

  APP({this.aPPHNO, this.aPPRMK, this.aPNM});

  APP.fromJson(Map<String, dynamic> json) {
    aPPHNO = json['aPPHNO'];
    aPPRMK = json['aPPRMK'];
    aPNM = json['aPNM'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aPPHNO'] = this.aPPHNO;
    data['aPPRMK'] = this.aPPRMK;
    data['aPNM'] = this.aPNM;
    return data;
  }
}

class CSGE {
  String? cD;
  String? nM;
  String? cT;
  String? pIN;
  String? aDD;
  String? gST;
  String? mOB;
  String? tEL;
  String? aDDCD;

  CSGE(
      {this.cD,
        this.nM,
        this.cT,
        this.pIN,
        this.aDD,
        this.gST,
        this.mOB,
        this.tEL,
        this.aDDCD});

  CSGE.fromJson(Map<String, dynamic> json) {
    cD = json['cD'];
    nM = json['nM'];
    cT = json['cT'];
    pIN = convertToString(json['pIN']);
    aDD = convertToString(json['aDD']);
    gST = "";
    // gST = json['gST'];
    mOB = convertToString(json['mOB']);
    tEL = convertToString(json['tEL']);
    aDDCD = json['aDDCD'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cD'] = this.cD;
    data['nM'] = this.nM;
    data['cT'] = this.cT;
    data['pIN'] = this.pIN;
    data['aDD'] = this.aDD;
    data['gST'] = this.gST;
    data['mOB'] = this.mOB;
    data['tEL'] = this.tEL;
    data['aDDCD'] = this.aDDCD;
    return data;
  }

  String convertToString(dynamic value) {
    if (value == null) {
      return "0.0"; // Return a default string for null values
    }
    if (value is int || value is double) {
      return value.toString(); // Convert int or double to string
    }
    return "0.0"; // Fallback in case value is neither int nor double
  }
}
