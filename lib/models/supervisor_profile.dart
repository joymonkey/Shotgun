class SupervisorProfile {
  final String supervisorId;
  final String name;
  final String initials;
  final String relationship;
  final bool isDefault;
  final DateTime createdTimestamp;

  const SupervisorProfile({
    required this.supervisorId,
    required this.name,
    this.initials = '',
    this.relationship = 'Parent / Guardian',
    this.isDefault = false,
    required this.createdTimestamp,
  });

  String get displayInitials {
    if (initials.trim().isNotEmpty) return initials.trim().toUpperCase();
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  SupervisorProfile copyWith({
    String? name,
    String? initials,
    String? relationship,
    bool? isDefault,
  }) {
    return SupervisorProfile(
      supervisorId: supervisorId,
      name: name ?? this.name,
      initials: initials ?? this.initials,
      relationship: relationship ?? this.relationship,
      isDefault: isDefault ?? this.isDefault,
      createdTimestamp: createdTimestamp,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'supervisorId': supervisorId,
      'name': name,
      'initials': initials,
      'relationship': relationship,
      'isDefault': isDefault ? 1 : 0,
      'createdTimestamp': createdTimestamp.toIso8601String(),
    };
  }

  factory SupervisorProfile.fromMap(Map<String, dynamic> map) {
    return SupervisorProfile(
      supervisorId: map['supervisorId'] ?? '',
      name: map['name'] ?? '',
      initials: map['initials'] ?? '',
      relationship: map['relationship'] ?? 'Parent / Guardian',
      isDefault: (map['isDefault'] ?? 0) == 1,
      createdTimestamp: DateTime.tryParse(map['createdTimestamp'] ?? '') ?? DateTime.now(),
    );
  }
}
