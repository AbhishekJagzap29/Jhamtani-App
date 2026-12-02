// class HqiStateCountResponse {
//   final String status;
//   final String message;

//   final int projectId;
//   final String projectName;

//   final int totalFlats;
//   final int totalObservations;
//   final int completed;
//   final int progress;
//   final int pendingFlats;

//   final List<HqiTowerCountModel> towers;

//   HqiStateCountResponse({
//     required this.status,
//     required this.message,
//     required this.projectId,
//     required this.projectName,
//     required this.totalFlats,
//     required this.totalObservations,
//     required this.completed,
//     required this.progress,
//     required this.towers,
//     required this.pendingFlats,
//   });

//   factory HqiStateCountResponse.fromJson(
//     Map<String, dynamic> json,
//   ) {
//     return HqiStateCountResponse(
//       status: json['status']?.toString() ?? '',
//       message: json['message']?.toString() ?? '',

//       projectId: _toInt(json['project_id']),
//       projectName: json['project_name']?.toString() ?? '',

//       totalFlats: _toInt(json['total_flats']),
//       totalObservations: _toInt(json['total_observations']),
//       completed: _toInt(json['completed']),
//       progress: _toInt(json['progress']),
//       pendingFlats: _toInt(json['pending_flats']),

//       towers: json['towers'] is List
//           ? (json['towers'] as List)
//               .whereType<Map>()
//               .map(
//                 (item) => HqiTowerCountModel.fromJson(
//                   Map<String, dynamic>.from(item),
//                 ),
//               )
//               .toList()
//           : [],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'status': status,
//       'message': message,
//       'project_id': projectId,
//       'project_name': projectName,
//       'total_flats': totalFlats,
//       'total_observations': totalObservations,
//       'completed': completed,
//       'progress': progress,
//       'towers': towers.map((e) => e.toJson()).toList(),
//       'pending_flats': pendingFlats,
//     };
//   }

//   static int _toInt(dynamic value) {
//     if (value == null) return 0;
//     if (value is int) return value;
//     if (value is num) return value.toInt();

//     return int.tryParse(value.toString()) ?? 0;
//   }
// }

// // --------------------------------------------------
// // TOWER MODEL
// // --------------------------------------------------

// class HqiTowerCountModel {
//   final int towerId;
//   final String towerName;

//   final int totalFlats;
//   final int totalObservations;
//   final int completed;
//   final int progress;
//   final int draft;
//   final int pendingFlats;



//   final List<HqiFlatCountModel> flats;

//   HqiTowerCountModel({
//     required this.towerId,
//     required this.towerName,
//     required this.totalFlats,
//     required this.totalObservations,
//     required this.completed,
//     required this.progress,
//     required this.flats,
//     required this.draft,
//     required this.pendingFlats,
//   });

//   factory HqiTowerCountModel.fromJson(
//     Map<String, dynamic> json,
//   ) {
//     return HqiTowerCountModel(
//       towerId: HqiStateCountResponse._toInt(
//         json['tower_id'],
//       ),
//       towerName: json['tower_name']?.toString() ?? '',

//       totalFlats: HqiStateCountResponse._toInt(
//         json['total_flats'],
//       ),
//       totalObservations: HqiStateCountResponse._toInt(
//         json['total_observations'],
//       ),
//       completed: HqiStateCountResponse._toInt(
//         json['completed'],
//       ),

//              draft: HqiStateCountResponse._toInt(json['draft']),

//       progress: HqiStateCountResponse._toInt(
//         json['progress'],
//       ),

// pendingFlats: HqiStateCountResponse._toInt(json['pending_flats']),

//       flats: json['flats'] is List
//           ? (json['flats'] as List)
//               .whereType<Map>()
//               .map(
//                 (item) => HqiFlatCountModel.fromJson(
//                   Map<String, dynamic>.from(item),
//                 ),
//               )
//               .toList()
//           : [],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'tower_id': towerId,
//       'tower_name': towerName,
//       'total_flats': totalFlats,
//       'total_observations': totalObservations,
//       'completed': completed,
//       'progress': progress,
//       'draft':draft,
//       'flats': flats.map((e) => e.toJson()).toList(),
//       'pending_flats': pendingFlats,
//     };
//   }
// }

// // --------------------------------------------------
// // FLAT MODEL
// // --------------------------------------------------

// class HqiFlatCountModel {
//   final int flatId;
//   final String flatName;

//   final int totalObservations;
//   final int completed;
//   final int progress;
//   final int pendingFlats;

//   HqiFlatCountModel({
//     required this.flatId,
//     required this.flatName,
//     required this.totalObservations,
//     required this.completed,
//     required this.progress,
//     required this.pendingFlats,
//   });

//   factory HqiFlatCountModel.fromJson(
//     Map<String, dynamic> json,
//   ) {
//     return HqiFlatCountModel(
//       flatId: HqiStateCountResponse._toInt(
//         json['flat_id'],
//       ),
//       flatName: json['flat_name']?.toString() ?? '',

//       totalObservations: HqiStateCountResponse._toInt(
//         json['total_observations'],
//       ),
//       completed: HqiStateCountResponse._toInt(
//         json['completed'],
//       ),
//       progress: HqiStateCountResponse._toInt(
//         json['progress'],
//       ),

//       pendingFlats: HqiStateCountResponse._toInt(json['pending_flats'],),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'flat_id': flatId,
//       'flat_name': flatName,
//       'total_observations': totalObservations,
//       'completed': completed,
//       'progress': progress,
//       'pending_flats': pendingFlats,
//     };
//   }
// }





















class HqiStateCountResponse {
  final String status;
  final String message;

  final int projectId;
  final String projectName;

  final int totalFlats;
  final int totalObservations;
  final int completed;
  final int progress;
  final int pendingFlats;

  final List<HqiTowerCountModel> towers;

  HqiStateCountResponse({
    required this.status,
    required this.message,
    required this.projectId,
    required this.projectName,
    required this.totalFlats,
    required this.totalObservations,
    required this.completed,
    required this.progress,
    required this.pendingFlats,
    required this.towers,
  });

  factory HqiStateCountResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return HqiStateCountResponse(
      status: json['status']?.toString() ?? '',
      message: json['message']?.toString() ?? '',

      projectId: _toInt(json['project_id']),
      projectName: json['project_name']?.toString() ?? '',

      totalFlats: _toInt(json['total_flats']),
      totalObservations: _toInt(json['total_observations']),
      completed: _toInt(json['completed']),
      progress: _toInt(json['progress']),
      pendingFlats: _toInt(json['pending_flats']),

      towers: json['towers'] is List
          ? (json['towers'] as List)
              .whereType<Map>()
              .map(
                (item) => HqiTowerCountModel.fromJson(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'project_id': projectId,
      'project_name': projectName,
      'total_flats': totalFlats,
      'total_observations': totalObservations,
      'completed': completed,
      'progress': progress,
      'pending_flats': pendingFlats,
      'towers': towers.map((e) => e.toJson()).toList(),
    };
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is num) return value.toInt();

    return int.tryParse(value.toString()) ?? 0;
  }
}

// --------------------------------------------------
// TOWER MODEL
// --------------------------------------------------

class HqiTowerCountModel {
  final int towerId;
  final String towerName;

  final int totalFlats;
  final int totalObservations;
  final int completed;
  final int progress;
  final int draft;
  final int pendingFlats;

  final List<HqiFlatCountModel> flats;

  HqiTowerCountModel({
    required this.towerId,
    required this.towerName,
    required this.totalFlats,
    required this.totalObservations,
    required this.completed,
    required this.progress,
    required this.draft,
    required this.pendingFlats,
    required this.flats,
  });

  factory HqiTowerCountModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return HqiTowerCountModel(
      towerId: HqiStateCountResponse._toInt(
        json['tower_id'],
      ),
      towerName: json['tower_name']?.toString() ?? '',

      totalFlats: HqiStateCountResponse._toInt(
        json['total_flats'],
      ),
      totalObservations: HqiStateCountResponse._toInt(
        json['total_observations'],
      ),
      completed: HqiStateCountResponse._toInt(
        json['completed'],
      ),
      progress: HqiStateCountResponse._toInt(
        json['progress'],
      ),
      draft: HqiStateCountResponse._toInt(
        json['draft'],
      ),
      pendingFlats: HqiStateCountResponse._toInt(
        json['pending_flats'],
      ),

      flats: json['flats'] is List
          ? (json['flats'] as List)
              .whereType<Map>()
              .map(
                (item) => HqiFlatCountModel.fromJson(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tower_id': towerId,
      'tower_name': towerName,
      'total_flats': totalFlats,
      'total_observations': totalObservations,
      'completed': completed,
      'progress': progress,
      'draft': draft,
      'pending_flats': pendingFlats,
      'flats': flats.map((e) => e.toJson()).toList(),
    };
  }
}

// --------------------------------------------------
// FLAT MODEL
// --------------------------------------------------

class HqiFlatCountModel {
  final int flatId;
  final String flatName;

  final int totalObservations;
  final int completed;
  final int progress;
  final int pendingFlats;

  HqiFlatCountModel({
    required this.flatId,
    required this.flatName,
    required this.totalObservations,
    required this.completed,
    required this.progress,
    required this.pendingFlats,
  });

  factory HqiFlatCountModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return HqiFlatCountModel(
      flatId: HqiStateCountResponse._toInt(
        json['flat_id'],
      ),
      flatName: json['flat_name']?.toString() ?? '',

      totalObservations: HqiStateCountResponse._toInt(
        json['total_observations'],
      ),
      completed: HqiStateCountResponse._toInt(
        json['completed'],
      ),
      progress: HqiStateCountResponse._toInt(
        json['progress'],
      ),
      pendingFlats: HqiStateCountResponse._toInt(
        json['pending_flats'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flat_id': flatId,
      'flat_name': flatName,
      'total_observations': totalObservations,
      'completed': completed,
      'progress': progress,
      'pending_flats': pendingFlats,
    };
  }
}
