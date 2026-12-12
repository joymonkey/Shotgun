import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../data/database_helper.dart';
import '../data/curriculum_data.dart';
import '../models/curriculum.dart';

class CurriculumProvider extends ChangeNotifier {
  static const _kActiveEvals = 'active_drive_evals_json';
  final DatabaseHelper _db = DatabaseHelper();

  CurriculumProvider() {
    _restoreInDriveEvaluations();
  }

  String? _currentLearnerId;
  Map<String, TaskProgress> _taskProgressMap = {};
  List<LearnerBadge> _badges = [];
  List<TaskEvaluation> _recentEvaluations = [];
  
  String _activeFocusPhaseId = 'phase_1';
  String _activeFocusLessonId = 'lesson_1_1';

  // In-drive temporary evaluations (taskId -> rating [1..3])
  final Map<String, int> _activeDriveEvaluations = {};
  final Map<String, String> _activeDriveTaskNotes = {};

  bool _isLoaded = false;

  // Getters
  bool get isLoaded => _isLoaded;
  String? get currentLearnerId => _currentLearnerId;
  Map<String, TaskProgress> get taskProgressMap => _taskProgressMap;
  List<LearnerBadge> get badges => _badges;
  List<TaskEvaluation> get recentEvaluations => _recentEvaluations;

  String get activeFocusPhaseId => _activeFocusPhaseId;
  String get activeFocusLessonId => _activeFocusLessonId;

  CurriculumPhase? get activeFocusPhase => CurriculumData.getPhaseById(_activeFocusPhaseId);
  CurriculumLesson? get activeFocusLesson => CurriculumData.getLessonById(_activeFocusLessonId);

  Map<String, int> get activeDriveEvaluations => Map.unmodifiable(_activeDriveEvaluations);
  Map<String, String> get activeDriveTaskNotes => Map.unmodifiable(_activeDriveTaskNotes);

  // Load progress and badges for active learner
  Future<void> loadCurriculumForLearner(String learnerId) async {
    _currentLearnerId = learnerId;
    
    final progressList = await _db.getTaskProgressForLearner(learnerId);
    _taskProgressMap = {for (final p in progressList) p.taskId: p};

    _badges = await _db.getBadgesForLearner(learnerId);
    _recentEvaluations = await _db.getEvaluationsForLearner(learnerId);

    // Auto-select the first incomplete phase/lesson as the focus if starting fresh
    _autoSelectActiveFocus();

    // Check if any badges should be awarded retroactively
    await _checkAndAwardBadgesSilently(learnerId);

    _isLoaded = true;
    notifyListeners();
  }

  void _autoSelectActiveFocus() {
    for (final phase in CurriculumData.phases) {
      if (!isPhaseCompleted(phase.id)) {
        _activeFocusPhaseId = phase.id;
        for (final lesson in phase.lessons) {
          final isLessonDone = lesson.tasks.every((t) => (getHighestRatingForTask(t.id) >= 2));
          if (!isLessonDone) {
            _activeFocusLessonId = lesson.id;
            return;
          }
        }
        _activeFocusLessonId = phase.lessons.first.id;
        return;
      }
    }
    // All completed
    _activeFocusPhaseId = CurriculumData.phases.last.id;
    _activeFocusLessonId = CurriculumData.phases.last.lessons.last.id;
  }

  void setActiveFocus(String phaseId, String lessonId) {
    _activeFocusPhaseId = phaseId;
    _activeFocusLessonId = lessonId;
    notifyListeners();
  }

  void setActiveLesson(String lessonId) {
    final phase = CurriculumData.getPhaseForTask(lessonId) ?? 
                  CurriculumData.phases.firstWhere(
                    (p) => p.lessons.any((l) => l.id == lessonId),
                    orElse: () => CurriculumData.phases.first,
                  );
    _activeFocusPhaseId = phase.id;
    _activeFocusLessonId = lessonId;
    notifyListeners();
  }

  // --- In-Drive Evaluations Management ---
  Future<void> _restoreInDriveEvaluations() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kActiveEvals);
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      _activeDriveEvaluations.clear();
      decoded.forEach((key, value) {
        if (value is int && value >= 1 && value <= 3) {
          _activeDriveEvaluations[key] = value;
        }
      });
      notifyListeners();
    } catch (_) {
      await prefs.remove(_kActiveEvals);
    }
  }

  Future<void> _persistInDriveEvaluations() async {
    final prefs = await SharedPreferences.getInstance();
    if (_activeDriveEvaluations.isEmpty) {
      await prefs.remove(_kActiveEvals);
    } else {
      await prefs.setString(_kActiveEvals, jsonEncode(_activeDriveEvaluations));
    }
  }

  void setInDriveEvaluation(String taskId, int rating, {String notes = ''}) {
    if (rating <= 0) {
      _activeDriveEvaluations.remove(taskId);
      _activeDriveTaskNotes.remove(taskId);
    } else {
      _activeDriveEvaluations[taskId] = rating;
      if (notes.isNotEmpty) {
        _activeDriveTaskNotes[taskId] = notes;
      }
    }
    _persistInDriveEvaluations();
    notifyListeners();
  }

  void toggleInDriveTask(String taskId, [int defaultRating = 2]) {
    if (_activeDriveEvaluations.containsKey(taskId)) {
      _activeDriveEvaluations.remove(taskId);
      _activeDriveTaskNotes.remove(taskId);
    } else {
      _activeDriveEvaluations[taskId] = defaultRating;
    }
    _persistInDriveEvaluations();
    notifyListeners();
  }

  void clearInDriveEvaluations() {
    _activeDriveEvaluations.clear();
    _activeDriveTaskNotes.clear();
    _persistInDriveEvaluations();
    notifyListeners();
  }

  /// Commits in-drive evaluations to SQLite, recalculates progress, awards milestone badges,
  /// and returns any newly earned badges for UI celebration.
  Future<List<LearnerBadge>> commitDriveEvaluations({
    required String logId,
    required String learnerId,
    Map<String, int>? customRatings,
    Map<String, String>? customNotes,
  }) async {
    final ratingsToSave = customRatings ?? _activeDriveEvaluations;
    final notesToSave = customNotes ?? _activeDriveTaskNotes;

    if (ratingsToSave.isEmpty) {
      await _db.deleteEvaluationsForDrive(logId, learnerId);
      final progressList = await _db.getTaskProgressForLearner(learnerId);
      _taskProgressMap = {for (final p in progressList) p.taskId: p};
      _recentEvaluations = await _db.getEvaluationsForLearner(learnerId);
      _activeDriveEvaluations.clear();
      _activeDriveTaskNotes.clear();
      await _persistInDriveEvaluations();
      notifyListeners();
      return [];
    }

    final now = DateTime.now();
    final List<TaskEvaluation> evals = [];

    for (final entry in ratingsToSave.entries) {
      evals.add(
        TaskEvaluation(
          evaluationId: const Uuid().v4(),
          logId: logId,
          learnerId: learnerId,
          taskId: entry.key,
          rating: entry.value,
          notes: notesToSave[entry.key] ?? '',
          timestamp: now,
        ),
      );
    }

    await _db.replaceTaskEvaluationsForDrive(logId, learnerId, evals);

    // Refresh state
    final progressList = await _db.getTaskProgressForLearner(learnerId);
    _taskProgressMap = {for (final p in progressList) p.taskId: p};
    _recentEvaluations = await _db.getEvaluationsForLearner(learnerId);

    // Check and award badges
    final newlyEarnedBadges = await _checkAndAwardBadges(learnerId);

    _activeDriveEvaluations.clear();
    _activeDriveTaskNotes.clear();
    await _persistInDriveEvaluations();
    notifyListeners();

    return newlyEarnedBadges;
  }

  /// Evaluate a single task directly (e.g. from the Curriculum Hub or summary)
  Future<List<LearnerBadge>> evaluateTaskDirectly({
    required String learnerId,
    required String taskId,
    required int rating,
    String? logId,
    String notes = '',
  }) async {
    final eval = TaskEvaluation(
      evaluationId: const Uuid().v4(),
      logId: logId ?? 'manual_${DateTime.now().millisecondsSinceEpoch}',
      learnerId: learnerId,
      taskId: taskId,
      rating: rating,
      notes: notes,
      timestamp: DateTime.now(),
    );

    await _db.insertTaskEvaluation(eval);

    final progressList = await _db.getTaskProgressForLearner(learnerId);
    _taskProgressMap = {for (final p in progressList) p.taskId: p};
    _recentEvaluations = await _db.getEvaluationsForLearner(learnerId);

    final newlyEarnedBadges = await _checkAndAwardBadges(learnerId);
    notifyListeners();

    return newlyEarnedBadges;
  }

  // --- Badge Checking Logic ---
  Future<List<LearnerBadge>> _checkAndAwardBadges(String learnerId) async {
    final List<LearnerBadge> newlyEarned = [];
    final existingBadges = await _db.getBadgesForLearner(learnerId);
    final existingPhaseIds = existingBadges.map((b) => b.phaseId).toSet();

    for (final phase in CurriculumData.phases) {
      if (!existingPhaseIds.contains(phase.id)) {
        // Check if all tasks in this phase have been evaluated and are at least Proficient (Level >= 2)
        final allTasks = phase.allTasks;
        final isComplete = allTasks.every((task) {
          final progress = _taskProgressMap[task.id];
          return progress != null && progress.highestRating >= 2;
        });

        if (isComplete && allTasks.isNotEmpty) {
          final badge = LearnerBadge(
            badgeId: 'badge_${phase.id}',
            learnerId: learnerId,
            phaseId: phase.id,
            badgeName: phase.milestoneBadgeName,
            earnedTimestamp: DateTime.now(),
          );
          await _db.insertBadge(badge);
          newlyEarned.add(badge);
        }
      }
    }

    _badges = await _db.getBadgesForLearner(learnerId);
    return newlyEarned;
  }

  Future<void> _checkAndAwardBadgesSilently(String learnerId) async {
    await _checkAndAwardBadges(learnerId);
  }

  // --- Progress & Analytics Helpers ---
  TaskProgress getTaskProgress(String taskId) {
    return _taskProgressMap[taskId] ??
        TaskProgress(
          learnerId: _currentLearnerId ?? '',
          taskId: taskId,
          highestRating: 0,
          lastRating: 0,
          timesPracticed: 0,
          isMastered: false,
        );
  }

  int getHighestRatingForTask(String taskId) {
    return _taskProgressMap[taskId]?.highestRating ?? 0;
  }

  bool isTaskMastered(String taskId) {
    return (_taskProgressMap[taskId]?.highestRating ?? 0) >= 3;
  }

  bool isTaskProficient(String taskId) {
    return (_taskProgressMap[taskId]?.highestRating ?? 0) >= 2;
  }

  bool isTaskAttempted(String taskId) {
    return (_taskProgressMap[taskId]?.timesPracticed ?? 0) > 0;
  }

  bool hasBadgeForPhase(String phaseId) {
    return _badges.any((b) => b.phaseId == phaseId);
  }

  bool isPhaseCompleted(String phaseId) {
    final phase = CurriculumData.getPhaseById(phaseId);
    if (phase == null) return false;
    final tasks = phase.allTasks;
    if (tasks.isEmpty) return false;
    return tasks.every((t) => isTaskProficient(t.id));
  }

  /// Calculates percentage of proficient/mastered tasks in a phase (0.0 to 1.0)
  double getPhaseProgress(String phaseId) {
    final phase = CurriculumData.getPhaseById(phaseId);
    if (phase == null || phase.allTasks.isEmpty) return 0.0;
    
    int score = 0;
    for (final task in phase.allTasks) {
      final rating = getHighestRatingForTask(task.id);
      if (rating == 3) {
        score += 3;
      } else if (rating == 2) {
        score += 2;
      } else if (rating == 1) {
        score += 1;
      }
    }
    final maxScore = phase.allTasks.length * 3;
    return maxScore > 0 ? (score / maxScore).clamp(0.0, 1.0) : 0.0;
  }

  /// Calculates overall curriculum completion percentage (0.0 to 1.0)
  double getOverallProgress() {
    final allTasks = CurriculumData.allTasks;
    if (allTasks.isEmpty) return 0.0;

    int totalScore = 0;
    for (final task in allTasks) {
      final rating = getHighestRatingForTask(task.id);
      totalScore += rating;
    }
    final maxScore = allTasks.length * 3;
    return maxScore > 0 ? (totalScore / maxScore).clamp(0.0, 1.0) : 0.0;
  }

  int getMasteredTaskCount() {
    return CurriculumData.allTasks.where((t) => isTaskMastered(t.id)).length;
  }

  int getProficientTaskCount() {
    return CurriculumData.allTasks.where((t) => isTaskProficient(t.id)).length;
  }

  int getAttemptedTaskCount() {
    return CurriculumData.allTasks.where((t) => isTaskAttempted(t.id)).length;
  }

  int getTotalTaskCount() => CurriculumData.totalTaskCount;
}
