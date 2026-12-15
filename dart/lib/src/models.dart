/// Response models for the Unit Converter API.

/// API Response wrapper.
class UnitconverterResponse {
  final String status;
  final dynamic error;
  final UnitconverterData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UnitconverterResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UnitconverterResponse.fromJson(Map<String, dynamic> json) => UnitconverterResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UnitconverterData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Unit Converter API.

class UnitconverterData {
  UnitconverterDataResult? result;
  UnitconverterDataUnitdefinitions? unitDefinitions;
  UnitconverterDataConversions? conversions;

  UnitconverterData({
    this.result,
    this.unitDefinitions,
    this.conversions,
  });

  factory UnitconverterData.fromJson(Map<String, dynamic> json) => UnitconverterData(
      result: json['result'] != null ? UnitconverterDataResult.fromJson(json['result']) : null,
      unitDefinitions: json['unitDefinitions'] != null ? UnitconverterDataUnitdefinitions.fromJson(json['unitDefinitions']) : null,
      conversions: json['conversions'] != null ? UnitconverterDataConversions.fromJson(json['conversions']) : null,
    );
}

class UnitconverterDataResult {
  num? result;
  String? from;
  String? to;

  UnitconverterDataResult({
    this.result,
    this.from,
    this.to,
  });

  factory UnitconverterDataResult.fromJson(Map<String, dynamic> json) => UnitconverterDataResult(
      result: json['result'],
      from: json['from'],
      to: json['to'],
    );
}

class UnitconverterDataUnitdefinitions {
  UnitconverterDataUnitdefinitionsFrom? from;
  UnitconverterDataUnitdefinitionsTo? to;

  UnitconverterDataUnitdefinitions({
    this.from,
    this.to,
  });

  factory UnitconverterDataUnitdefinitions.fromJson(Map<String, dynamic> json) => UnitconverterDataUnitdefinitions(
      from: json['from'] != null ? UnitconverterDataUnitdefinitionsFrom.fromJson(json['from']) : null,
      to: json['to'] != null ? UnitconverterDataUnitdefinitionsTo.fromJson(json['to']) : null,
    );
}

class UnitconverterDataUnitdefinitionsFrom {
  String? abbr;
  String? measure;
  String? system;
  String? singular;
  String? plural;
  dynamic variant;

  UnitconverterDataUnitdefinitionsFrom({
    this.abbr,
    this.measure,
    this.system,
    this.singular,
    this.plural,
    this.variant,
  });

  factory UnitconverterDataUnitdefinitionsFrom.fromJson(Map<String, dynamic> json) => UnitconverterDataUnitdefinitionsFrom(
      abbr: json['abbr'],
      measure: json['measure'],
      system: json['system'],
      singular: json['singular'],
      plural: json['plural'],
      variant: json['variant'],
    );
}

class UnitconverterDataUnitdefinitionsTo {
  String? abbr;
  String? measure;
  String? system;
  String? singular;
  String? plural;
  dynamic variant;

  UnitconverterDataUnitdefinitionsTo({
    this.abbr,
    this.measure,
    this.system,
    this.singular,
    this.plural,
    this.variant,
  });

  factory UnitconverterDataUnitdefinitionsTo.fromJson(Map<String, dynamic> json) => UnitconverterDataUnitdefinitionsTo(
      abbr: json['abbr'],
      measure: json['measure'],
      system: json['system'],
      singular: json['singular'],
      plural: json['plural'],
      variant: json['variant'],
    );
}

class UnitconverterDataConversions {
  num? mcg;
  num? mg;
  num? g;
  num? kg;
  num? mt;
  num? oz;
  num? lb;
  num? t;
  num? st;

  UnitconverterDataConversions({
    this.mcg,
    this.mg,
    this.g,
    this.kg,
    this.mt,
    this.oz,
    this.lb,
    this.t,
    this.st,
  });

  factory UnitconverterDataConversions.fromJson(Map<String, dynamic> json) => UnitconverterDataConversions(
      mcg: json['mcg'],
      mg: json['mg'],
      g: json['g'],
      kg: json['kg'],
      mt: json['mt'],
      oz: json['oz'],
      lb: json['lb'],
      t: json['t'],
      st: json['st'],
    );
}

class UnitconverterRequest {
  double value;
  String from;
  String to;
  int? precision;
  bool? conversions;

  UnitconverterRequest({
    required this.value,
    required this.from,
    required this.to,
    this.precision,
    this.conversions,
  });

  Map<String, dynamic> toJson() => {
      'value': value,
      'from': from,
      'to': to,
      if (precision != null) 'precision': precision,
      if (conversions != null) 'conversions': conversions,
    };
}
