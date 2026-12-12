class DriveLog {
  final String logId;
  final String learnerId;
  final int driveNumber;
  final String supervisorUid;
  final String supervisorName;
  final DateTime startTime;
  final DateTime endTime;
  final int dayMinutes;
  final int nightMinutes;
  final String weather;
  final String notes;
  final String location;
  final List<String> roadTypes;
  final bool verified;

  DriveLog({
    required this.logId,
    required this.learnerId,
    required this.driveNumber,
    required this.supervisorUid,
    required this.supervisorName,
    required this.startTime,
    required this.endTime,
    required this.dayMinutes,
    required this.nightMinutes,
    this.weather = '',
    this.notes = '',
    this.location = '',
    this.roadTypes = const [],
    this.verified = true,
  });

  DriveLog copyWith({
    String? logId,
    String? learnerId,
    int? driveNumber,
    String? supervisorUid,
    String? supervisorName,
    DateTime? startTime,
    DateTime? endTime,
    int? dayMinutes,
    int? nightMinutes,
    String? weather,
    String? notes,
    String? location,
    List<String>? roadTypes,
    bool? verified,
  }) {
    return DriveLog(
      logId: logId ?? this.logId,
      learnerId: learnerId ?? this.learnerId,
      driveNumber: driveNumber ?? this.driveNumber,
      supervisorUid: supervisorUid ?? this.supervisorUid,
      supervisorName: supervisorName ?? this.supervisorName,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      dayMinutes: dayMinutes ?? this.dayMinutes,
      nightMinutes: nightMinutes ?? this.nightMinutes,
      weather: weather ?? this.weather,
      notes: notes ?? this.notes,
      location: location ?? this.location,
      roadTypes: roadTypes ?? this.roadTypes,
      verified: verified ?? this.verified,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'logId': logId,
      'learnerId': learnerId,
      'driveNumber': driveNumber,
      'supervisorUid': supervisorUid,
      'supervisorName': supervisorName,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'dayMinutes': dayMinutes,
      'nightMinutes': nightMinutes,
      'weather': weather,
      'notes': notes,
      'location': location,
      'roadTypes': roadTypes.join(','),
      'verified': verified ? 1 : 0,
    };
  }

  factory DriveLog.fromMap(Map<String, dynamic> map) {
    final rawRoadTypes = map['roadTypes'];
    List<String> parsedRoadTypes = const [];
    if (rawRoadTypes is List) {
      parsedRoadTypes = rawRoadTypes
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .toList();
    } else if (rawRoadTypes is String && rawRoadTypes.trim().isNotEmpty) {
      parsedRoadTypes = rawRoadTypes
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }

    return DriveLog(
      logId: map['logId'],
      learnerId: map['learnerId'],
      driveNumber: map['driveNumber'],
      supervisorUid: map['supervisorUid'],
      supervisorName: map['supervisorName'],
      startTime: DateTime.parse(map['startTime']),
      endTime: DateTime.parse(map['endTime']),
      dayMinutes: map['dayMinutes'] ?? 0,
      nightMinutes: map['nightMinutes'] ?? 0,
      weather: map['weather'] ?? '',
      notes: map['notes'] ?? '',
      location: map['location'] ?? '',
      roadTypes: parsedRoadTypes,
      verified: map['verified'] == 1 || map['verified'] == true,
    );
  }
}
