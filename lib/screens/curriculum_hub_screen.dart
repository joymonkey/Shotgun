import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';
import '../l10n/l10n_ext.dart';
import '../providers/curriculum_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/drive_hours_provider.dart';
import '../widgets/license_roadmap_card.dart';
import '../widgets/shotgun_logo.dart';
import '../data/curriculum_data.dart';
import '../models/curriculum.dart';
import '../theme/app_theme.dart';

class CurriculumHubScreen extends StatefulWidget {
  final int initialTabIndex;
  final bool embeddedInTab;

  const CurriculumHubScreen({
    super.key,
    this.initialTabIndex = 0,
    this.embeddedInTab = false,
  });

  @override
  State<CurriculumHubScreen> createState() => _CurriculumHubScreenState();
}

class _CurriculumHubScreenState extends State<CurriculumHubScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialTabIndex.clamp(0, 2),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final curriculum = context.watch<CurriculumProvider>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !widget.embeddedInTab,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ShotgunLogo(size: 28),
            const SizedBox(width: 10),
            Text(
              widget.embeddedInTab ? l10n.navCoach : l10n.coachFullTitle,
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppTheme.interstateGreenBright,
          labelColor: AppTheme.interstateGreenBright,
          unselectedLabelColor: AppTheme.textSecondary,
          tabs: [
            Tab(text: l10n.coachTabRoadmap, icon: const Icon(Icons.map_outlined, size: 20)),
            Tab(text: l10n.coachTabSkills, icon: const Icon(Icons.analytics_outlined, size: 20)),
            Tab(
              text: l10n.coachTabParentGuide,
              icon: const Icon(Icons.gavel_outlined, size: 20),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildRoadmapTab(context, curriculum),
          _buildBreakdownTab(context, curriculum),
          _buildParentGuideTab(context),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 1: ROADMAP & DRILLS
  // ==========================================
  Widget _buildRoadmapTab(BuildContext context, CurriculumProvider curriculum) {
    final overallProgress = curriculum.getOverallProgress();
    final masteredCount = curriculum.getMasteredTaskCount();
    final totalCount = curriculum.getTotalTaskCount();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Overall Mastery Gauge Card
          _buildOverallProgressCard(
            context,
            overallProgress,
            masteredCount,
            totalCount,
          ),
          const SizedBox(height: 20),

          // Badges Shelf
          _buildBadgesShelf(context, curriculum),
          const SizedBox(height: 20),

          // 6 Curriculum Phases Accordions
          Text(
            context.l10n.coachCurriculumPhases,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...CurriculumData.phasesForLocale(context.activeLocale).map((phase) {
            return _buildPhaseCard(context, curriculum, phase);
          }),
          const SizedBox(height: 20),

          // Educational attributions
          _buildAttributionsCard(context),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildOverallProgressCard(
    BuildContext context,
    double progress,
    int masteredCount,
    int totalCount,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 74,
                  height: 74,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 8,
                    backgroundColor: Colors.white10,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.coachOverallMastery,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    context.l10n.coachMicroSkillsMastered(masteredCount, totalCount),
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade400),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.coachPhasesSummary,
                    style: const TextStyle(fontSize: 11, color: Colors.white60),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadgesShelf(
    BuildContext context,
    CurriculumProvider curriculum,
  ) {
    final earnedCount = curriculum.badges.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.l10n.coachBadgesTitle,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              context.l10n.coachBadgesUnlockedCount(earnedCount),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: CurriculumData.phasesForLocale(context.activeLocale).length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final phase = CurriculumData.phasesForLocale(context.activeLocale)[index];
              final hasBadge = curriculum.hasBadgeForPhase(phase.id);
              final progress = curriculum.getPhaseProgress(phase.id);

              return Container(
                width: 110,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: hasBadge
                      ? Colors.amber.withValues(alpha: 0.12)
                      : Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: hasBadge
                        ? Colors.amberAccent.withValues(alpha: 0.6)
                        : Colors.white10,
                    width: hasBadge ? 1.5 : 1,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      hasBadge ? Icons.emoji_events : Icons.lock_outline,
                      color: hasBadge ? Colors.amberAccent : Colors.grey,
                      size: 28,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      phase.milestoneBadgeName,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: hasBadge ? Colors.white : Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (hasBadge)
                      Text(
                        context.l10n.coachBadgeUnlocked,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.amberAccent,
                          letterSpacing: 0.5,
                        ),
                      )
                    else
                      Text(
                        context.l10n.coachBadgeDonePercent((progress * 100).toInt()),
                        style: const TextStyle(fontSize: 9, color: Colors.grey),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPhaseCard(
    BuildContext context,
    CurriculumProvider curriculum,
    CurriculumPhase phase,
  ) {
    final hasBadge = curriculum.hasBadgeForPhase(phase.id);
    final phaseProgress = curriculum.getPhaseProgress(phase.id);

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ExpansionTile(
        initiallyExpanded: phase.id == curriculum.activeFocusPhaseId,
        leading: CircleAvatar(
          backgroundColor: hasBadge
              ? Colors.amberAccent.withValues(alpha: 0.2)
              : Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
          child: hasBadge
              ? const Icon(
                  Icons.emoji_events,
                  color: Colors.amberAccent,
                  size: 20,
                )
              : Text(
                  'P${phase.phaseNumber}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        title: Text(
          context.l10n.coachPhaseTitle(phase.phaseNumber, phase.title),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(
              context.l10n.coachPhaseTargetHours(
                phase.targetHoursMin,
                phase.targetHoursMax,
                phase.environment,
              ),
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: phaseProgress,
              minHeight: 4,
              backgroundColor: Colors.grey.shade800,
              color: hasBadge
                  ? Colors.amberAccent
                  : Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ],
        ),
        children: phase.lessons.map((lesson) {
          return _buildLessonAccordion(context, curriculum, phase, lesson);
        }).toList(),
      ),
    );
  }

  Widget _buildLessonAccordion(
    BuildContext context,
    CurriculumProvider curriculum,
    CurriculumPhase phase,
    CurriculumLesson lesson,
  ) {
    final masteredInLesson = lesson.tasks
        .where((t) => curriculum.isTaskMastered(t.id))
        .length;
    final totalInLesson = lesson.tasks.length;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: ExpansionTile(
        title: Text(
          context.l10n.homeLessonTitle(lesson.lessonNumber, lesson.title),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(
          context.l10n.coachTasksMastered(masteredInLesson, totalInLesson),
          style: TextStyle(
            fontSize: 12,
            color: masteredInLesson == totalInLesson
                ? Colors.greenAccent
                : Colors.grey,
          ),
        ),
        children: [
          // Coaching Cue
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.record_voice_over,
                  color: Colors.amberAccent,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.activeDriveCoachingCueHeader,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.amberAccent,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        lesson.parentCoachingCue,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Tasks List
          ...lesson.tasks.map((task) {
            final progress = curriculum.getTaskProgress(task.id);
            return _buildTaskRow(
              context,
              curriculum,
              task,
              lesson.rubric,
              progress,
            );
          }),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildTaskRow(
    BuildContext context,
    CurriculumProvider curriculum,
    CurriculumTask task,
    CurriculumRubric rubric,
    TaskProgress progress,
  ) {
    return ListTile(
      dense: true,
      title: Text(
        task.title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(task.description, style: const TextStyle(fontSize: 11)),
          if (progress.timesPracticed > 0)
            Text(
              context.l10n.coachPracticedTimes(progress.timesPracticed),
              style: TextStyle(fontSize: 10, color: Colors.grey.shade400),
            ),
        ],
      ),
      trailing: _buildRatingBadge(
        context,
        curriculum,
        task,
        rubric,
        progress.highestRating,
      ),
      onTap: () {
        _showTaskDetailModal(context, curriculum, task, rubric, progress);
      },
    );
  }

  Widget _buildRatingBadge(
    BuildContext context,
    CurriculumProvider curriculum,
    CurriculumTask task,
    CurriculumRubric rubric,
    int rating,
  ) {
    Color bg;
    Color fg;
    String label;
    IconData icon;

    final l10n = context.l10n;
    switch (rating) {
      case 3:
        bg = Colors.greenAccent.withValues(alpha: 0.15);
        fg = Colors.greenAccent;
        label = l10n.ratingIndependent;
        icon = Icons.check_circle_outline;
        break;
      case 2:
        bg = Colors.blueAccent.withValues(alpha: 0.15);
        fg = Colors.blueAccent;
        label = l10n.ratingProficient;
        icon = Icons.thumb_up_alt_outlined;
        break;
      case 1:
        bg = Colors.orangeAccent.withValues(alpha: 0.15);
        fg = Colors.orangeAccent;
        label = l10n.ratingNeedsHelp;
        icon = Icons.warning_amber_rounded;
        break;
      default:
        bg = Colors.white.withValues(alpha: 0.05);
        fg = Colors.grey;
        label = l10n.ratingNotGraded;
        icon = Icons.circle_outlined;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: fg.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  void _showTaskDetailModal(
    BuildContext context,
    CurriculumProvider curriculum,
    CurriculumTask task,
    CurriculumRubric rubric,
    TaskProgress progress,
  ) {
    final learnerId = curriculum.currentLearnerId ?? '';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            Text(
              task.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              task.description,
              style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.activeDriveEvaluationRubric,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildRubricTile(
              1,
              context.l10n.ratingNeedsHelp,
              rubric.level1Description,
              Icons.warning_amber_rounded,
              Colors.orangeAccent,
            ),
            const SizedBox(height: 6),
            _buildRubricTile(
              2,
              context.l10n.ratingProficient,
              rubric.level2Description,
              Icons.thumb_up_alt_outlined,
              Colors.blueAccent,
            ),
            const SizedBox(height: 6),
            _buildRubricTile(
              3,
              context.l10n.ratingIndependent,
              rubric.level3Description,
              Icons.check_circle_outline,
              Colors.greenAccent,
            ),
            const SizedBox(height: 20),
            Text(
              context.l10n.coachManualSetRating,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildQuickRateBtn(
                  context,
                  curriculum,
                  learnerId,
                  task.id,
                  1,
                  context.l10n.ratingNeedsHelp,
                  Icons.warning_amber_rounded,
                  Colors.orangeAccent,
                ),
                const SizedBox(width: 8),
                _buildQuickRateBtn(
                  context,
                  curriculum,
                  learnerId,
                  task.id,
                  2,
                  context.l10n.ratingProficient,
                  Icons.thumb_up_alt_outlined,
                  Colors.blueAccent,
                ),
                const SizedBox(width: 8),
                _buildQuickRateBtn(
                  context,
                  curriculum,
                  learnerId,
                  task.id,
                  3,
                  context.l10n.ratingIndependent,
                  Icons.check_circle_outline,
                  Colors.greenAccent,
                ),
              ],
            ),
            const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickRateBtn(
    BuildContext context,
    CurriculumProvider curriculum,
    String learnerId,
    String taskId,
    int rating,
    String label,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color.withValues(alpha: 0.6)),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: () async {
          if (learnerId.isNotEmpty) {
            await curriculum.evaluateTaskDirectly(
              learnerId: learnerId,
              taskId: taskId,
              rating: rating,
            );
            if (context.mounted) Navigator.pop(context);
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRubricTile(
    int level,
    String name,
    String text,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            '$name: ',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 12,
            ),
          ),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 11))),
        ],
      ),
    );
  }

  Widget _buildAttributionsCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.verified_outlined, size: 18, color: Colors.blueAccent),
              const SizedBox(width: 8),
              Text(
                context.l10n.coachAttributionsTitle,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            context.l10n.coachAttributionsIntro,
            style: const TextStyle(fontSize: 12, color: Colors.white70),
          ),
          const SizedBox(height: 10),
          ...CurriculumData.attributionsForLocale(context.activeLocale).map((attr) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '• ${attr.title}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0, top: 2.0),
                    child: Text(
                      '${attr.developer} — ${attr.focus}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 2: SKILL BREAKDOWN MATRIX
  // ==========================================
  Widget _buildBreakdownTab(
    BuildContext context,
    CurriculumProvider curriculum,
  ) {
    final allTasks = CurriculumData.allTasksForLocale(context.activeLocale);
    final masteredTasks = allTasks
        .where((t) => curriculum.isTaskMastered(t.id))
        .toList();
    final proficientTasks = allTasks
        .where((t) => curriculum.getHighestRatingForTask(t.id) == 2)
        .toList();
    final needsHelpTasks = allTasks
        .where((t) => curriculum.getHighestRatingForTask(t.id) == 1)
        .toList();
    final unattemptedTasks = allTasks
        .where((t) => curriculum.getHighestRatingForTask(t.id) == 0)
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Stat summary cards
          Row(
            children: [
              _buildStatCard(
                context,
                context.l10n.coachStatMastered,
                masteredTasks.length,
                Colors.greenAccent,
              ),
              const SizedBox(width: 8),
              _buildStatCard(
                context,
                context.l10n.ratingProficient,
                proficientTasks.length,
                Colors.blueAccent,
              ),
              const SizedBox(width: 8),
              _buildStatCard(
                context,
                context.l10n.ratingNeedsHelp,
                needsHelpTasks.length,
                Colors.orangeAccent,
              ),
              const SizedBox(width: 8),
              _buildStatCard(
                context,
                context.l10n.coachStatRemaining,
                unattemptedTasks.length,
                Colors.grey,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Needs Help / Priority Skills Section
          if (needsHelpTasks.isNotEmpty) ...[
            _buildBreakdownCategory(
              context,
              title: context.l10n.coachCatNeedsHelp,
              tasks: needsHelpTasks,
              color: Colors.orangeAccent,
              icon: Icons.warning_amber_rounded,
              curriculum: curriculum,
            ),
            const SizedBox(height: 16),
          ],

          // Proficient Skills Section
          if (proficientTasks.isNotEmpty) ...[
            _buildBreakdownCategory(
              context,
              title: context.l10n.coachCatProficient,
              tasks: proficientTasks,
              color: Colors.blueAccent,
              icon: Icons.thumb_up_alt_outlined,
              curriculum: curriculum,
            ),
            const SizedBox(height: 16),
          ],

          // Mastered Skills Section
          if (masteredTasks.isNotEmpty) ...[
            _buildBreakdownCategory(
              context,
              title: context.l10n.coachCatMastered,
              tasks: masteredTasks,
              color: Colors.greenAccent,
              icon: Icons.check_circle_outline,
              curriculum: curriculum,
            ),
            const SizedBox(height: 16),
          ],

          // Remaining Tasks Section
          if (unattemptedTasks.isNotEmpty) ...[
            _buildBreakdownCategory(
              context,
              title: context.l10n.coachCatUpcoming,
              tasks: unattemptedTasks,
              color: Colors.grey,
              icon: Icons.schedule,
              curriculum: curriculum,
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    int count,
    Color color,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownCategory(
    BuildContext context, {
    required String title,
    required List<CurriculumTask> tasks,
    required Color color,
    required IconData icon,
    required CurriculumProvider curriculum,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const Spacer(),
                Text(
                  '${tasks.length}',
                  style: TextStyle(fontWeight: FontWeight.bold, color: color),
                ),
              ],
            ),
            const Divider(height: 16),
            ...tasks.map((task) {
              final locale = context.activeLocale;
              final phase =
                  CurriculumData.getPhaseForTask(task.id, locale: locale);
              final lesson =
                  CurriculumData.getLessonForTask(task.id, locale: locale);
              final progress = curriculum.getTaskProgress(task.id);

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.title,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (phase != null && lesson != null)
                            Text(
                              context.l10n.coachPhaseLessonRef(
                                phase.phaseNumber,
                                lesson.lessonNumber,
                              ),
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey.shade400,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (progress.lastPracticedTimestamp != null)
                      Text(
                        DateFormat.MMMd(context.localeTag).format(
                          progress.lastPracticedTimestamp!,
                        ),
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade400,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // TAB 3: PARENT GUIDE & STATE RULES
  // ==========================================
  Widget _buildParentGuideTab(BuildContext context) {
    final l10n = context.l10n;
    final rules = context.watch<SettingsProvider>().activeStateRules;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        LicenseRoadmapCard(
          rules: rules,
          hoursLogged: context.watch<DriveHoursProvider>().totalMinutes / 60,
          nightHoursLogged:
              context.watch<DriveHoursProvider>().totalNightMinutes / 60,
          permitIssueDate: context
              .watch<DriveHoursProvider>()
              .currentLearner
              ?.permitIssueDate,
        ),
        const SizedBox(height: 14),
        // State Licensing Summary Card
        Card(
          clipBehavior: Clip.antiAlias,
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              childrenPadding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              leading: const Icon(
                Icons.flag_outlined,
                color: AppTheme.interstateGreenBright,
                size: 20,
              ),
              title: Text(
                l10n.coachStateRequirementsTitle(
                  rules.stateName,
                  rules.stateCode,
                ),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                '${rules.totalHoursRequired > 0 ? l10n.coachTotalHrsTotal(rules.totalHoursRequired) : l10n.coachNoRequiredHours} · '
                '${rules.nightHoursRequired > 0 ? l10n.coachNightHrsShort(rules.nightHoursRequired) : l10n.coachRecNightHrsShort(rules.recommendedNightHours)}',
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppTheme.textSecondary,
                ),
              ),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _guideStatTile(
                        l10n.coachTotalRequiredLabel,
                        rules.totalHoursRequired > 0
                            ? l10n.onboardingHoursCount(rules.totalHoursRequired)
                            : l10n.commonNone,
                        AppTheme.interstateGreenBright,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _guideStatTile(
                        l10n.coachNightRequiredLabel,
                        rules.nightHoursRequired > 0
                            ? l10n.onboardingHoursCount(rules.nightHoursRequired)
                            : l10n.coachRecNightHrsFull(rules.recommendedNightHours),
                        AppTheme.halogenAmber,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  rules.localizedNotes(context.activeLocale),
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                    height: 1.4,
                  ),
                ),
                if (rules.requiresParentCourse) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.coachParentClassRequired,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppTheme.halogenAmber,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                if (rules.hasWeatherRequirement) ...[
                  const SizedBox(height: 6),
                  Text(
                    l10n.coachWeatherRequired,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppTheme.halogenAmber,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: () async {
                    final uri = Uri.parse(rules.officialAgencyUrl);
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 44),
                  ),
                  icon: const Icon(Icons.open_in_new, size: 17),
                  label: Text(l10n.coachOfficialDmvButton(rules.stateName)),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.coachRulesLastVerified(AppConfig.stateRulesLastVerified),
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppTheme.textMuted,
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () async {
                        final uri = Uri(
                          scheme: 'mailto',
                          path: AppConfig.supportEmail,
                          queryParameters: {
                            'subject':
                                '${AppConfig.defaultShortName}: ${rules.stateName} (${rules.stateCode}) rule update',
                          },
                        );
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        );
                      },
                      child: Text(
                        l10n.coachReportError,
                        style: const TextStyle(fontSize: 11.5),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        _buildRoadTestPrepCard(context),
        const SizedBox(height: 18),

        Text(
          l10n.coachPlaybookHeader,
          style: AppTheme.sectionLabelStyle,
        ),
        const SizedBox(height: 10),

        _coachingTipCard(
          icon: Icons.alt_route,
          color: AppTheme.interstateGreenBright,
          title: l10n.coachTip1Title,
          body: l10n.coachTip1Body,
        ),
        const SizedBox(height: 10),
        _coachingTipCard(
          icon: Icons.pan_tool_outlined,
          color: AppTheme.plateRed,
          title: l10n.coachTip2Title,
          body: l10n.coachTip2Body,
        ),
        const SizedBox(height: 10),
        _coachingTipCard(
          icon: Icons.forum_outlined,
          color: AppTheme.halogenAmber,
          title: l10n.coachTip3Title,
          body: l10n.coachTip3Body,
        ),
        const SizedBox(height: 10),
        _coachingTipCard(
          icon: Icons.visibility_outlined,
          color: AppTheme.plateBlue,
          title: l10n.coachTip4Title,
          body: l10n.coachTip4Body,
        ),
        const SizedBox(height: 18),

        // Non-Affiliation Disclaimer
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.cockpitSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTheme.hairlineBorder),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline, size: 18, color: AppTheme.textMuted),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.coachDisclaimer(AppConfig.publisherName),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildRoadTestPrepCard(BuildContext context) {
    Widget group(String heading, List<String> items) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              heading.toUpperCase(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
                color: AppTheme.halogenAmber,
              ),
            ),
            const SizedBox(height: 6),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '•  ',
                      style: TextStyle(color: AppTheme.textMuted),
                    ),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppTheme.textSecondary,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          leading: const Icon(
            Icons.assignment_turned_in_outlined,
            color: AppTheme.interstateGreenBright,
            size: 20,
          ),
          title: Text(
            context.l10n.coachRoadTestTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            context.l10n.coachRoadTestSubtitle,
            style: const TextStyle(fontSize: 12.5, color: AppTheme.textSecondary),
          ),
          children: [
            group(context.l10n.coachRoadTestBringHeading, [
              context.l10n.coachRoadTestBring1,
              context.l10n.coachRoadTestBring2,
              context.l10n.coachRoadTestBring3,
              context.l10n.coachRoadTestBring4,
            ]),
            group(context.l10n.coachRoadTestVehicleHeading, [
              context.l10n.coachRoadTestVehicle1,
              context.l10n.coachRoadTestVehicle2,
              context.l10n.coachRoadTestVehicle3,
              context.l10n.coachRoadTestVehicle4,
            ]),
            group(context.l10n.coachRoadTestFailHeading, [
              context.l10n.coachRoadTestFail1,
              context.l10n.coachRoadTestFail2,
              context.l10n.coachRoadTestFail3,
              context.l10n.coachRoadTestFail4,
            ]),
          ],
        ),
      ),
    );
  }

  Widget _guideStatTile(String label, String value, Color accent) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cockpitElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTheme.tabularStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _coachingTipCard({
    required IconData icon,
    required Color color,
    required String title,
    required String body,
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          childrenPadding: const EdgeInsets.fromLTRB(56, 0, 14, 14),
          expandedAlignment: Alignment.centerLeft,
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 19, color: color),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          children: [
            Text(
              body,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
