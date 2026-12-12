class SupervisorAccess {
  final String accessId;
  final String learnerId;
  final String supervisorUid;
  final String role; // "primary" or "secondary"
  final DateTime addedTimestamp;

  SupervisorAccess({
    required this.accessId,
    required this.learnerId,
    required this.supervisorUid,
    required this.role,
    required this.addedTimestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'accessId': accessId,
      'learnerId': learnerId,
      'supervisorUid': supervisorUid,
      'role': role,
      'addedTimestamp': addedTimestamp.toIso8601String(),
    };
  }

  factory SupervisorAccess.fromMap(Map<String, dynamic> map) {
    return SupervisorAccess(
      accessId: map['accessId'],
      learnerId: map['learnerId'],
      supervisorUid: map['supervisorUid'],
      role: map['role'],
      addedTimestamp: DateTime.parse(map['addedTimestamp']),
    );
  }
}
