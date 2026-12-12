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
    this.verified = true,
  });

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
      'verified': verified ? 1 : 0,
    };
  }

  factory DriveLog.fromMap(Map<String, dynamic> map) {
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
      verified: map['verified'] == 1,
    );
  }
}
