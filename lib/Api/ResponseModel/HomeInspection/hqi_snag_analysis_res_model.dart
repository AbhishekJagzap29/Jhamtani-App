
class HqiSnagAnalysisResponse {
  final String status;
  final String message;

  final int flatSiteVisitId;
  final String reference;

  final int projectId;
  final String projectName;

  final int towerId;
  final String towerName;

  final int flatId;
  final String flatName;

  final String visitDate;

  final int totalSnags;
  final int totalDesnags;
  final int pendingSnags;

  final double closureRate;

  final HqiSeverityWiseModel severityWise;
  final List<HqiTradeWiseModel> tradeWise;
  final HqiProposedSeverityModel proposedSeverity;

  HqiSnagAnalysisResponse({
    required this.status,
    required this.message,
    required this.flatSiteVisitId,
    required this.reference,
    required this.projectId,
    required this.projectName,
    required this.towerId,
    required this.towerName,
    required this.flatId,
    required this.flatName,
    required this.visitDate,
    required this.totalSnags,
    required this.totalDesnags,
    required this.pendingSnags,
    required this.closureRate,
    required this.severityWise,
    required this.tradeWise,
    required this.proposedSeverity,
  });

  factory HqiSnagAnalysisResponse.fromJson(Map<String, dynamic> json) {
    return HqiSnagAnalysisResponse(
      status: json['status'] ?? '',
      message: json['message'] ?? '',

      flatSiteVisitId: json['flat_site_visit_id'] ?? 0,
      reference: json['reference'] ?? '',

      projectId: json['project_id'] ?? 0,
      projectName: json['project_name'] ?? '',

      towerId: json['tower_id'] ?? 0,
      towerName: json['tower_name'] ?? '',

      flatId: json['flat_id'] ?? 0,
      flatName: json['flat_name'] ?? '',

      visitDate: json['visit_date'] ?? '',

      totalSnags: json['total_snags'] ?? 0,
      totalDesnags: json['total_desnags'] ?? 0,
      pendingSnags: json['pending_snags'] ?? 0,

      closureRate: (json['closure_rate'] ?? 0).toDouble(),

      severityWise: HqiSeverityWiseModel.fromJson(
        json['severity_wise'] ?? {},
      ),

      tradeWise: (json['trade_wise'] as List? ?? [])
          .map((e) => HqiTradeWiseModel.fromJson(e))
          .toList(),

      proposedSeverity: HqiProposedSeverityModel.fromJson(
        json['proposed_severity'] ?? {},
      ),
    );
  }
}

// SEVERITY WISE MODEL
class HqiSeverityWiseModel {
  final int high;
  final int moderate;
  final int low;
  final int critical;
  final int aesthetic;

  HqiSeverityWiseModel({
    required this.high,
    required this.moderate,
    required this.low,
    required this.critical,
    required this.aesthetic,
  });

  factory HqiSeverityWiseModel.fromJson(Map<String, dynamic> json) {
    return HqiSeverityWiseModel(
      high: json['high'] ?? 0,
      moderate: json['moderate'] ?? 0,
      low: json['low'] ?? 0,
      critical: json['critical'] ?? 0,
      aesthetic: json['aesthetic'] ?? 0,
    );
  }
}

// TRADE WISE MODEL
class HqiTradeWiseModel {
  final String trade;
  final int count;

  HqiTradeWiseModel({
    required this.trade,
    required this.count,
  });

  factory HqiTradeWiseModel.fromJson(Map<String, dynamic> json) {
    return HqiTradeWiseModel(
      trade: json['trade'] ?? '',
      count: json['count'] ?? 0,
    );
  }
}

// PROPOSED SEVERITY MODEL
class HqiProposedSeverityModel {
  final int minor;
  final int major;
  final int critical;

  HqiProposedSeverityModel({
    required this.minor,
    required this.major,
    required this.critical,
  });

  factory HqiProposedSeverityModel.fromJson(Map<String, dynamic> json) {
    return HqiProposedSeverityModel(
      minor: json['minor'] ?? 0,
      major: json['major'] ?? 0,
      critical: json['critical'] ?? 0,
    );
  }
}
