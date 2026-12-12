class CurriculumRubric {
  final String level1Description;
  final String level2Description;
  final String level3Description;

  const CurriculumRubric({
    required this.level1Description,
    required this.level2Description,
    required this.level3Description,
  });

  String getDescriptionForLevel(int level) {
    switch (level) {
      case 1:
        return level1Description;
      case 2:
        return level2Description;
      case 3:
        return level3Description;
      default:
        return '';
    }
  }
}

class CurriculumTask {
  final String id;
  final String title;
  final String description;

  const CurriculumTask({
    required this.id,
    required this.title,
    required this.description,
  });
}

class CurriculumLesson {
  final String id;
  final String lessonNumber;
  final String title;
  final String? shortTitle;
  final String parentCoachingCue;
  final List<CurriculumTask> tasks;
  final CurriculumRubric rubric;

  const CurriculumLesson({
    required this.id,
    required this.lessonNumber,
    required this.title,
    this.shortTitle,
    required this.parentCoachingCue,
    required this.tasks,
    required this.rubric,
  });

  String get displayShortTitle => shortTitle ?? title;
}

class CurriculumPhase {
  final String id;
  final int phaseNumber;
  final String title;
  final String environment;
  final int targetHoursMin;
  final int targetHoursMax;
  final String milestoneBadgeName;
  final String milestoneBadgeDescription;
  final List<CurriculumLesson> lessons;

  const CurriculumPhase({
    required this.id,
    required this.phaseNumber,
    required this.title,
    required this.environment,
    required this.targetHoursMin,
    required this.targetHoursMax,
    required this.milestoneBadgeName,
    required this.milestoneBadgeDescription,
    required this.lessons,
  });

  List<CurriculumTask> get allTasks =>
      lessons.expand((lesson) => lesson.tasks).toList();
}

class TaskEvaluation {
  final String evaluationId;
  final String logId;
  final String learnerId;
  final String taskId;
  final int rating; // 1: Needs Help, 2: Proficient, 3: Independent
  final String notes;
  final DateTime timestamp;

  TaskEvaluation({
    required this.evaluationId,
    required this.logId,
    required this.learnerId,
    required this.taskId,
    required this.rating,
    this.notes = '',
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'evaluationId': evaluationId,
      'logId': logId,
      'learnerId': learnerId,
      'taskId': taskId,
      'rating': rating,
      'notes': notes,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory TaskEvaluation.fromMap(Map<String, dynamic> map) {
    return TaskEvaluation(
      evaluationId: map['evaluationId'] ?? '',
      logId: map['logId'] ?? '',
      learnerId: map['learnerId'] ?? '',
      taskId: map['taskId'] ?? '',
      rating: map['rating'] ?? 0,
      notes: map['notes'] ?? '',
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}

class TaskProgress {
  final String learnerId;
  final String taskId;
  final int highestRating;
  final int lastRating;
  final int timesPracticed;
  final bool isMastered;
  final DateTime? lastPracticedTimestamp;

  TaskProgress({
    required this.learnerId,
    required this.taskId,
    this.highestRating = 0,
    this.lastRating = 0,
    this.timesPracticed = 0,
    this.isMastered = false,
    this.lastPracticedTimestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'learnerId': learnerId,
      'taskId': taskId,
      'highestRating': highestRating,
      'lastRating': lastRating,
      'timesPracticed': timesPracticed,
      'isMastered': isMastered ? 1 : 0,
      'lastPracticedTimestamp': lastPracticedTimestamp?.toIso8601String(),
    };
  }

  factory TaskProgress.fromMap(Map<String, dynamic> map) {
    return TaskProgress(
      learnerId: map['learnerId'] ?? '',
      taskId: map['taskId'] ?? '',
      highestRating: map['highestRating'] ?? 0,
      lastRating: map['lastRating'] ?? 0,
      timesPracticed: map['timesPracticed'] ?? 0,
      isMastered: (map['isMastered'] ?? 0) == 1,
      lastPracticedTimestamp: map['lastPracticedTimestamp'] != null
          ? DateTime.tryParse(map['lastPracticedTimestamp'])
          : null,
    );
  }
}

class LearnerBadge {
  final String badgeId;
  final String learnerId;
  final String phaseId;
  final String badgeName;
  final DateTime earnedTimestamp;

  LearnerBadge({
    required this.badgeId,
    required this.learnerId,
    required this.phaseId,
    required this.badgeName,
    required this.earnedTimestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'badgeId': badgeId,
      'learnerId': learnerId,
      'phaseId': phaseId,
      'badgeName': badgeName,
      'earnedTimestamp': earnedTimestamp.toIso8601String(),
    };
  }

  factory LearnerBadge.fromMap(Map<String, dynamic> map) {
    return LearnerBadge(
      badgeId: map['badgeId'] ?? '',
      learnerId: map['learnerId'] ?? '',
      phaseId: map['phaseId'] ?? '',
      badgeName: map['badgeName'] ?? '',
      earnedTimestamp: DateTime.parse(map['earnedTimestamp']),
    );
  }
}
