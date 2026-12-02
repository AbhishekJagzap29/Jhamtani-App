
class HqiTowerSnaggingProgressResponse {
  String? status;
  String? message;
  int? projectId;
  String? projectName;
  int? totalTowers;
  List<HqiTowerSnaggingProgressData>? data;

  HqiTowerSnaggingProgressResponse({
    this.status,
    this.message,
    this.projectId,
    this.projectName,
    this.totalTowers,
    this.data,
  });

  HqiTowerSnaggingProgressResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    projectId = json['project_id'];
    projectName = json['project_name'];
    totalTowers = json['total_towers'];

    if (json['data'] != null) {
      data = <HqiTowerSnaggingProgressData>[];
      json['data'].forEach((v) {
        data!.add(HqiTowerSnaggingProgressData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'project_id': projectId,
      'project_name': projectName,
      'total_towers': totalTowers,
      'data': data?.map((v) => v.toJson()).toList(),
    };
  }
}

class HqiTowerSnaggingProgressData {
  int? towerId;
  String? towerName;
  int? completed;
  int? total;
  double? progress;

  HqiTowerSnaggingProgressData({
    this.towerId,
    this.towerName,
    this.completed,
    this.total,
    this.progress,
  });

  HqiTowerSnaggingProgressData.fromJson(Map<String, dynamic> json) {
    towerId = json['tower_id'];
    towerName = json['tower_name'];
    completed = json['completed'];
    total = json['total'];
    progress = (json['progress'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    return {
      'tower_id': towerId,
      'tower_name': towerName,
      'completed': completed,
      'total': total,
      'progress': progress,
    };
  }
}
