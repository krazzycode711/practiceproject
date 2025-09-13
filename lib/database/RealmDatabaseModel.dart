import 'package:realm/realm.dart';
// part 'RealmDatabaseModel.g.dart';
part 'RealmDatabaseModel.realm.dart';

@RealmModel()
class _DeliveryUpdateRM{
  String? uId;
  String? sId;
  int? cID;
  @PrimaryKey()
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
  String? sTSTM;
  String? bookingDate;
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
  bool? IsScan;
}

@RealmModel()
class _DocketsRM{
  String? uId;
  String? sId;
  int? cID;
  @PrimaryKey()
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
  String? dktpKGS;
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
  String? aPPHNO;
  String? aPPRMK;
  String? aPNM;
  String? cFTRATO;
  String? cONTRACT;
  String? cD_E;
  String? nM_E;
  String? cT_E;
  String? pIN_E;
  String? aDD_E;
  String? gST_E;
  String? mOB_E;
  String? tEL_E;
  String? aDDCD_E;
  String? cD_N;
  String? nM_N;
  String? cT_N;
  String? pIN_N;
  String? aDD_N;
  String? gST_N;
  String? mOB_N;
  String? tEL_N;
  String? aDDCD_N;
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
  bool? IsDocketScan;
}

@RealmModel()
class _DocketsBookRM{
  String? uId;
  String? docketNo;
  String? dktDate;
  String? docketDate;
}

@RealmModel()
class _PaybaseTypeDataRM {
  @PrimaryKey()
  late String codeId;

  late String codeDesc;
  late String codeType;
  late bool activeFlag;
  late int companyCode;
}

@RealmModel()
class _MaterialDataRm {
  @PrimaryKey()
  late String codeId;

  late String codeDesc;
  late String codeType;
  late bool activeFlag;
  late int companyCode;
}

@RealmModel()
class _BillingPartyDataRm {
  @PrimaryKey()
  late String customerCode;

  late String customerName;
  late String city;
  late String state;
  late String Country;
  late int companyCode;
}

@RealmModel()
class _DestinationDataRm {
  @PrimaryKey()
  late int locPincode;

  late String locCode;
  late String locName;
  // late String reportLoc;
  late String locRegion;
  late String locCountry;
  late String locCity;
  late String locState;
  late int locStateId;
  late int companyCode;
}

@RealmModel()
class _FromCityDataRm {
  @PrimaryKey()
  late int locPincode;

  late String locCode;
  late String locName;
  // late String reportLoc;
  late String locRegion;
  late String locCountry;
  late String locCity;
  late String locState;
  late int locStateId;
  late int companyCode;
}

@RealmModel()
class _ToCityDataRm {
  @PrimaryKey()
  late int locPincode;

  late String locCode;
  late String locName;
  // late String reportLoc;
  late String locRegion;
  late String locCountry;
  late String locCity;
  late String locState;
  late int locStateId;
  late int companyCode;
}
