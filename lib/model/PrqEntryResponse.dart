class PrqEntryResponse {
  PrqEntryResponse({
    required this.success,
    required this.message,
    required this.data,
  });
  late final bool success;
  late final String message;
  late final Data data;

  PrqEntryResponse.fromJson(Map<String, dynamic> json){
    success = json['success'];
    message = json['message'];
    data = Data.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['success'] = success;
    _data['message'] = message;
    _data['data'] = data.toJson();
    return _data;
  }
}

class Data {
  Data({
    required this.result,
    required this.connection,
    required this.ops,
    required this.insertedCount,
    required this.insertedId,
    required this.n,
    required this.electionId,
    required this.opTime,
    required this.ok,
    required this.operationTime,
  });
  late final Result result;
  late final Connection connection;
  late final List<Ops> ops;
  late final int insertedCount;
  late final String insertedId;
  late final int n;
  late final String electionId;
  late final OpTime opTime;
  late final int ok;
  late final String operationTime;

  Data.fromJson(Map<String, dynamic> json){
    result = Result.fromJson(json['result']);
    connection = Connection.fromJson(json['connection']);
    ops = List.from(json['ops']).map((e)=>Ops.fromJson(e)).toList();
    insertedCount = json['insertedCount'];
    insertedId = json['insertedId'];
    n = json['n'];
    electionId = json['electionId'];
    opTime = OpTime.fromJson(json['opTime']);
    ok = json['ok'];
    operationTime = json['operationTime'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['result'] = result.toJson();
    _data['connection'] = connection.toJson();
    _data['ops'] = ops.map((e)=>e.toJson()).toList();
    _data['insertedCount'] = insertedCount;
    _data['insertedId'] = insertedId;
    _data['n'] = n;
    _data['electionId'] = electionId;
    _data['opTime'] = opTime.toJson();
    _data['ok'] = ok;
    _data['operationTime'] = operationTime;
    return _data;
  }
}

class Result {
  Result({
    required this.n,
    required this.electionId,
    required this.opTime,
    required this.ok,
    required this.operationTime,
  });
  late final int n;
  late final String electionId;
  late final OpTime opTime;
  late final int ok;
  late final String operationTime;

  Result.fromJson(Map<String, dynamic> json){
    n = json['n'];
    electionId = json['electionId'];
    opTime = OpTime.fromJson(json['opTime']);
    ok = json['ok'];
    operationTime = json['operationTime'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['n'] = n;
    _data['electionId'] = electionId;
    _data['opTime'] = opTime.toJson();
    _data['ok'] = ok;
    _data['operationTime'] = operationTime;
    return _data;
  }
}

class OpTime {
  OpTime({
    required this.ts,
    required this.t,
  });
  late final String ts;
  late final int t;

  OpTime.fromJson(Map<String, dynamic> json){
    ts = json['ts'];
    t = json['t'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['ts'] = ts;
    _data['t'] = t;
    return _data;
  }
}

class Signature {
  Signature({
    required this.hash,
    required this.keyId,
  });
  late final String hash;
  late final String keyId;

  Signature.fromJson(Map<String, dynamic> json){
    hash = json['hash'];
    keyId = json['keyId'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['hash'] = hash;
    _data['keyId'] = keyId;
    return _data;
  }
}

class Connection {
  Connection({
    required this.id,
    required this.address,
    required this.bson,
    required this.socketTimeout,
    required this.host,
    required this.port,
    required this.monitorCommands,
    required this.closed,
    required this.destroyed,
    required this.helloOk,
    required this.lastIsMasterMS,
  });
  late final int _eventsCount;
  late final int id;
  late final String address;
  late final Bson bson;
  late final int socketTimeout;
  late final String host;
  late final int port;
  late final bool monitorCommands;
  late final bool closed;
  late final bool destroyed;
  late final bool helloOk;
  late final int lastIsMasterMS;

  Connection.fromJson(Map<String, dynamic> json){
    _eventsCount = json['_eventsCount'];
    id = json['id'];
    address = json['address'];
    bson = Bson.fromJson(json['bson']);
    socketTimeout = json['socketTimeout'];
    host = json['host'];
    port = json['port'];
    monitorCommands = json['monitorCommands'];
    closed = json['closed'];
    destroyed = json['destroyed'];
    helloOk = json['helloOk'];
    lastIsMasterMS = json['lastIsMasterMS'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['_eventsCount'] = _eventsCount;
    _data['id'] = id;
    _data['address'] = address;
    _data['bson'] = bson.toJson();
    _data['socketTimeout'] = socketTimeout;
    _data['host'] = host;
    _data['port'] = port;
    _data['monitorCommands'] = monitorCommands;
    _data['closed'] = closed;
    _data['destroyed'] = destroyed;
    _data['helloOk'] = helloOk;
    _data['lastIsMasterMS'] = lastIsMasterMS;
    return _data;
  }
}

class Bson {
  Bson();

  Bson.fromJson(Map json);

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    return _data;
  }
}

class Ops {
  Ops({
    this.pRQNO,
    this.bPARTY,
    this.pICKDT,
    this.cARTYP,
    this.cNTYP,
    this.cNTSIZE,
    this.vEHSIZENM,
    this.vEHSIZE,
    this.pHNO,
    this.pADD,
    this.fCITY,
    this.tCITY,
    this.bRCD,
    this.pAYTYP,
    this.cONTRAMT,
    this.oDRNO,
    this.oDRDT,
    this.oDRBY,
    this.rMKS,
    this.sIZE,
    this.cID,
    this.bPARTYNM,
    this.pADDNM,
    this.cARTYPNM,
    this.pAYTYPNM,
    this.cNTYPNM,
    this.sTS,
    this.sTSNM,
    this.docNo,
    this.eNTDT,
    this.eNTLOC,
    this.eNTBY,
    this.id,
  });

  String? pRQNO;
  String? bPARTY;
  String? pICKDT;
  String? cARTYP;
  String? cNTYP;
  int? cNTSIZE;
  String? vEHSIZENM;
  int? vEHSIZE;
  int? pHNO;
  String? pADD;
  String? fCITY;
  String? tCITY;
  String? bRCD;
  String? pAYTYP;
  int? cONTRAMT;
  int? oDRNO;
  String? oDRDT;
  String? oDRBY;
  String? rMKS;
  int? sIZE;
  int? cID;
  String? bPARTYNM;
  String? pADDNM;
  String? cARTYPNM;
  String? pAYTYPNM;
  String? cNTYPNM;
  int? sTS;
  String? sTSNM;
  String? docNo;
  String? eNTDT;
  String? eNTLOC;
  String? eNTBY;
  String? id;

  Ops.fromJson(Map<String, dynamic> json) {
    pRQNO = json['pRQNO']?.toString();
    bPARTY = json['bPARTY']?.toString();
    pICKDT = json['pICKDT']?.toString();
    cARTYP = json['cARTYP']?.toString();
    cNTYP = json['cNTYP']?.toString();
    cNTSIZE = json['cNTSIZE'] is int ? json['cNTSIZE'] : int.tryParse(json['cNTSIZE']?.toString() ?? '');
    vEHSIZENM = json['vEHSIZENM']?.toString();
    vEHSIZE = json['vEHSIZE'] is int ? json['vEHSIZE'] : int.tryParse(json['vEHSIZE']?.toString() ?? '');
    pHNO = json['pHNO'] is int ? json['pHNO'] : int.tryParse(json['pHNO']?.toString() ?? '');
    pADD = json['pADD']?.toString();
    fCITY = json['fCITY']?.toString();
    tCITY = json['tCITY']?.toString();
    bRCD = json['bRCD']?.toString();
    pAYTYP = json['pAYTYP']?.toString();
    cONTRAMT = json['cONTRAMT'] is int ? json['cONTRAMT'] : int.tryParse(json['cONTRAMT']?.toString() ?? '');
    oDRNO = json['oDRNO'] is int ? json['oDRNO'] : int.tryParse(json['oDRNO']?.toString() ?? '');
    oDRDT = json['oDRDT']?.toString();
    oDRBY = json['oDRBY']?.toString();
    rMKS = json['rMKS']?.toString();
    sIZE = json['sIZE'] is int ? json['sIZE'] : int.tryParse(json['sIZE']?.toString() ?? '');
    cID = json['cID'] is int ? json['cID'] : int.tryParse(json['cID']?.toString() ?? '');
    bPARTYNM = json['bPARTYNM']?.toString();
    pADDNM = json['pADDNM']?.toString();
    cARTYPNM = json['cARTYPNM']?.toString();
    pAYTYPNM = json['pAYTYPNM']?.toString();
    cNTYPNM = json['cNTYPNM']?.toString();
    sTS = json['sTS'] is int ? json['sTS'] : int.tryParse(json['sTS']?.toString() ?? '');
    sTSNM = json['sTSNM']?.toString();
    docNo = json['docNo']?.toString();
    eNTDT = json['eNTDT']?.toString();
    eNTLOC = json['eNTLOC']?.toString();
    eNTBY = json['eNTBY']?.toString();
    id = json['_id']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      'pRQNO': pRQNO,
      'bPARTY': bPARTY,
      'pICKDT': pICKDT,
      'cARTYP': cARTYP,
      'cNTYP': cNTYP,
      'cNTSIZE': cNTSIZE,
      'vEHSIZENM': vEHSIZENM,
      'vEHSIZE': vEHSIZE,
      'pHNO': pHNO,
      'pADD': pADD,
      'fCITY': fCITY,
      'tCITY': tCITY,
      'bRCD': bRCD,
      'pAYTYP': pAYTYP,
      'cONTRAMT': cONTRAMT,
      'oDRNO': oDRNO,
      'oDRDT': oDRDT,
      'oDRBY': oDRBY,
      'rMKS': rMKS,
      'sIZE': sIZE,
      'cID': cID,
      'bPARTYNM': bPARTYNM,
      'pADDNM': pADDNM,
      'cARTYPNM': cARTYPNM,
      'pAYTYPNM': pAYTYPNM,
      'cNTYPNM': cNTYPNM,
      'sTS': sTS,
      'sTSNM': sTSNM,
      'docNo': docNo,
      'eNTDT': eNTDT,
      'eNTLOC': eNTLOC,
      'eNTBY': eNTBY,
      '_id': id,
    };
  }
}