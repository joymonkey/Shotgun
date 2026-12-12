class LearnerProfile {
  final String learnerId;
  final String name;
  final String learnerCode;
  final String createdBy;
  final int totalDayMinutes;
  final int totalNightMinutes;
  final int latestDriveNumber;
  final DateTime createdTimestamp;
  final DateTime? permitIssueDate;
  final String vehicleIconId;
  final String vehicleColorHex;

  LearnerProfile({
    required this.learnerId,
    required this.name,
    required this.learnerCode,
    required this.createdBy,
    this.totalDayMinutes = 0,
    this.totalNightMinutes = 0,
    this.latestDriveNumber = 0,
    required this.createdTimestamp,
    this.permitIssueDate,
    this.vehicleIconId = 'sedan',
    this.vehicleColorHex = '#1E8E5A',
  });

  LearnerProfile copyWith({
    String? name,
    String? learnerCode,
    String? createdBy,
    int? totalDayMinutes,
    int? totalNightMinutes,
    int? latestDriveNumber,
    DateTime? createdTimestamp,
    DateTime? permitIssueDate,
    bool clearPermitIssueDate = false,
    String? vehicleIconId,
    String? vehicleColorHex,
  }) {
    return LearnerProfile(
      learnerId: learnerId,
      name: name ?? this.name,
      learnerCode: learnerCode ?? this.learnerCode,
      createdBy: createdBy ?? this.createdBy,
      totalDayMinutes: totalDayMinutes ?? this.totalDayMinutes,
      totalNightMinutes: totalNightMinutes ?? this.totalNightMinutes,
      latestDriveNumber: latestDriveNumber ?? this.latestDriveNumber,
      createdTimestamp: createdTimestamp ?? this.createdTimestamp,
      permitIssueDate:
          clearPermitIssueDate ? null : (permitIssueDate ?? this.permitIssueDate),
      vehicleIconId: vehicleIconId ?? this.vehicleIconId,
      vehicleColorHex: vehicleColorHex ?? this.vehicleColorHex,
    );
  }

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
      'permitIssueDate': permitIssueDate?.toIso8601String(),
      'vehicleIconId': vehicleIconId,
      'vehicleColorHex': vehicleColorHex,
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
      permitIssueDate: map['permitIssueDate'] != null &&
              (map['permitIssueDate'] as String).isNotEmpty
          ? DateTime.tryParse(map['permitIssueDate'])
          : null,
      vehicleIconId: (map['vehicleIconId'] as String?)?.isNotEmpty == true
          ? map['vehicleIconId']
          : 'sedan',
      vehicleColorHex: (map['vehicleColorHex'] as String?)?.isNotEmpty == true
          ? map['vehicleColorHex']
          : '#1E8E5A',
    );
  }
}
