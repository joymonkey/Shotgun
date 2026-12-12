import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/data/curriculum_data.dart';
import 'package:shotgun/models/curriculum.dart';

void main() {
  group('Curriculum Structure & Data Repository Tests', () {
    test('Curriculum has exactly 6 phases', () {
      expect(CurriculumData.phases.length, equals(6));
      for (int i = 0; i < 6; i++) {
        expect(CurriculumData.phases[i].phaseNumber, equals(i + 1));
      }
    });

    test('Curriculum has all milestone badges defined', () {
      final badgeNames = CurriculumData.phases.map((p) => p.milestoneBadgeName).toList();
      expect(badgeNames, contains('Cockpit Master'));
      expect(badgeNames, contains('Neighborhood Navigator'));
      expect(badgeNames, contains('Traffic Confident'));
      expect(badgeNames, contains('Urban Specialist'));
      expect(badgeNames, contains('Highway Ready'));
      expect(badgeNames, contains('Test Ready / All-Weather Driver'));
    });

    test('Curriculum contains 21 lessons and all tasks have rubrics', () {
      final allLessons = CurriculumData.phases.expand((p) => p.lessons).toList();
      expect(allLessons.length, equals(21));

      for (final lesson in allLessons) {
        expect(lesson.parentCoachingCue, isNotEmpty);
        expect(lesson.tasks, isNotEmpty);
        expect(lesson.shortTitle, isNotNull);
        expect(lesson.shortTitle, isNotEmpty);
        expect(lesson.displayShortTitle, isNotEmpty);
        expect(lesson.rubric.level1Description, isNotEmpty);
        expect(lesson.rubric.level2Description, isNotEmpty);
        expect(lesson.rubric.level3Description, isNotEmpty);
      }
    });

    test('Helper lookups find phases, lessons, and tasks correctly', () {
      final phase1 = CurriculumData.getPhaseById('phase_1');
      expect(phase1, isNotNull);
      expect(phase1!.milestoneBadgeName, equals('Cockpit Master'));

      final lesson1 = CurriculumData.getLessonById('lesson_1_1');
      expect(lesson1, isNotNull);
      expect(lesson1!.lessonNumber, equals('1.1'));

      final task1 = CurriculumData.getTaskById('task_1_1_1');
      expect(task1, isNotNull);
      expect(task1!.title, equals('Seat & Headrest Position'));

      final phaseForTask = CurriculumData.getPhaseForTask('task_1_1_1');
      expect(phaseForTask?.id, equals('phase_1'));

      final lessonForTask = CurriculumData.getLessonForTask('task_1_1_1');
      expect(lessonForTask?.id, equals('lesson_1_1'));
    });

    test('Educational attributions are present', () {
      expect(CurriculumData.attributions.length, greaterThanOrEqualTo(3));
      expect(CurriculumData.attributions.any((a) => a.title.contains("Parent's Supervised Driving Program")), isTrue);
    });
  });

  group('Curriculum Models Serialization Tests', () {
    test('TaskEvaluation model serialization', () {
      final now = DateTime.now();
      final eval = TaskEvaluation(
        evaluationId: 'eval-1',
        logId: 'log-1',
        learnerId: 'learner-1',
        taskId: 'task_1_1_1',
        rating: 3,
        notes: 'Great positioning',
        timestamp: now,
      );

      final map = eval.toMap();
      final recreated = TaskEvaluation.fromMap(map);

      expect(recreated.evaluationId, equals('eval-1'));
      expect(recreated.rating, equals(3));
      expect(recreated.taskId, equals('task_1_1_1'));
      expect(recreated.notes, equals('Great positioning'));
    });

    test('TaskProgress model serialization', () {
      final now = DateTime.now();
      final progress = TaskProgress(
        learnerId: 'learner-1',
        taskId: 'task_1_1_1',
        highestRating: 3,
        lastRating: 3,
        timesPracticed: 4,
        isMastered: true,
        lastPracticedTimestamp: now,
      );

      final map = progress.toMap();
      final recreated = TaskProgress.fromMap(map);

      expect(recreated.learnerId, equals('learner-1'));
      expect(recreated.taskId, equals('task_1_1_1'));
      expect(recreated.highestRating, equals(3));
      expect(recreated.isMastered, isTrue);
      expect(recreated.timesPracticed, equals(4));
    });

    test('LearnerBadge model serialization', () {
      final now = DateTime.now();
      final badge = LearnerBadge(
        badgeId: 'badge_phase_1',
        learnerId: 'learner-1',
        phaseId: 'phase_1',
        badgeName: 'Cockpit Master',
        earnedTimestamp: now,
      );

      final map = badge.toMap();
      final recreated = LearnerBadge.fromMap(map);

      expect(recreated.badgeId, equals('badge_phase_1'));
      expect(recreated.badgeName, equals('Cockpit Master'));
      expect(recreated.phaseId, equals('phase_1'));
    });
  });
}
