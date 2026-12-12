class LearnerProfile {
  final String learnerId;
  final String name;
  final String learnerCode;
  final String createdBy;
  final int totalDayMinutes;
  final int totalNightMinutes;
  final int latestDriveNumber;
  final DateTime createdTimestamp;

  LearnerProfile({
    required this.learnerId,
    required this.name,
    required this.learnerCode,
    required this.createdBy,
    this.totalDayMinutes = 0,
    this.totalNightMinutes = 0,
    this.latestDriveNumber = 0,
    required this.createdTimestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'learnerId': learnerId,
      'name': name,
      'learnerCode': learnerCode,
      'createdBy': createdBy,
      'totalDayMinutes': totalDayMinutes,
      'totalNightMinutes': totalNightMinutes,
      'latestDriveNumber': latestDriveNumber,
      'createdTimestamp': createdTimestamp.toIso8601String(),
    };
  }

  factory LearnerProfile.fromMap(Map<String, dynamic> map) {
    return LearnerProfile(
      learnerId: map['learnerId'],
      name: map['name'],
      learnerCode: map['learnerCode'],
      createdBy: map['createdBy'],
      totalDayMinutes: map['totalDayMinutes'] ?? 0,
      totalNightMinutes: map['totalNightMinutes'] ?? 0,
      latestDriveNumber: map['latestDriveNumber'] ?? 0,
      createdTimestamp: DateTime.parse(map['createdTimestamp']),
    );
  }
}
