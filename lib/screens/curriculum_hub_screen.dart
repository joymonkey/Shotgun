import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/curriculum_provider.dart';
import '../data/curriculum_data.dart';
import '../models/curriculum.dart';

class CurriculumHubScreen extends StatefulWidget {
  final int initialTabIndex;

  const CurriculumHubScreen({super.key, this.initialTabIndex = 0});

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
      length: 2,
      vsync: this,
      initialIndex: widget.initialTabIndex,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curriculum = context.watch<CurriculumProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Curriculum & Skill Mastery'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Theme.of(context).colorScheme.primary,
          tabs: const [
            Tab(text: 'Roadmap & Drills', icon: Icon(Icons.map_outlined)),
            Tab(text: 'Skill Breakdown', icon: Icon(Icons.analytics_outlined)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildRoadmapTab(context, curriculum),
          _buildBreakdownTab(context, curriculum),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 1: ROADMAP & DRILLS
  // ==========================================
  Widget _buildRoadmapTab(
      BuildContext context, CurriculumProvider curriculum) {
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
              context, overallProgress, masteredCount, totalCount),
          const SizedBox(height: 20),

          // Badges Shelf
          _buildBadgesShelf(context, curriculum),
          const SizedBox(height: 20),

          // 6 Curriculum Phases Accordions
          const Text(
            'Curriculum Phases',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...CurriculumData.phases.map((phase) {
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
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Overall Curriculum Mastery',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$masteredCount of $totalCount micro-skills mastered (Level 3)',
                    style: TextStyle(
                        fontSize: 13, color: Colors.grey.shade400),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '6 Phases • 21 Lessons • Rubric Evaluated',
                    style: TextStyle(fontSize: 11, color: Colors.white60),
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
      BuildContext context, CurriculumProvider curriculum) {
    final earnedCount = curriculum.badges.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Phase Milestone Badges',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              '$earnedCount/6 Unlocked',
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
            itemCount: CurriculumData.phases.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final phase = CurriculumData.phases[index];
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
                      const Text(
                        'UNLOCKED',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.amberAccent,
                          letterSpacing: 0.5,
                        ),
                      )
                    else
                      Text(
                        '${(progress * 100).toInt()}% Done',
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
              ? const Icon(Icons.emoji_events,
                  color: Colors.amberAccent, size: 20)
              : Text(
                  'P${phase.phaseNumber}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        title: Text(
          'Phase ${phase.phaseNumber}: ${phase.title}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(
              '${phase.targetHoursMin}–${phase.targetHoursMax} hrs • ${phase.environment}',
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
        color: Theme.of(context)
            .scaffoldBackgroundColor
            .withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: ExpansionTile(
        title: Text(
          'Lesson ${lesson.lessonNumber}: ${lesson.title}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(
          '$masteredInLesson/$totalInLesson tasks mastered',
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
              border: Border.all(
                  color: Colors.amber.withValues(alpha: 0.3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.record_voice_over,
                    color: Colors.amberAccent, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PARENT COACHING CUE',
                        style: TextStyle(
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
                context, curriculum, task, lesson.rubric, progress);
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
              'Practiced ${progress.timesPracticed} time${progress.timesPracticed == 1 ? '' : 's'}',
              style: TextStyle(fontSize: 10, color: Colors.grey.shade400),
            ),
        ],
      ),
      trailing: _buildRatingBadge(
          context, curriculum, task, rubric, progress.highestRating),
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

    switch (rating) {
      case 3:
        bg = Colors.greenAccent.withValues(alpha: 0.15);
        fg = Colors.greenAccent;
        label = 'Independent';
        icon = Icons.check_circle_outline;
        break;
      case 2:
        bg = Colors.blueAccent.withValues(alpha: 0.15);
        fg = Colors.blueAccent;
        label = 'Proficient';
        icon = Icons.thumb_up_alt_outlined;
        break;
      case 1:
        bg = Colors.orangeAccent.withValues(alpha: 0.15);
        fg = Colors.orangeAccent;
        label = 'Needs Help';
        icon = Icons.warning_amber_rounded;
        break;
      default:
        bg = Colors.white.withValues(alpha: 0.05);
        fg = Colors.grey;
        label = 'Not Graded';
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
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: fg),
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
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(task.description,
                style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
            const SizedBox(height: 16),
            const Text('Evaluation Rubric:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _buildRubricTile(1, 'Needs Help', rubric.level1Description,
                Icons.warning_amber_rounded, Colors.orangeAccent),
            const SizedBox(height: 6),
            _buildRubricTile(2, 'Proficient', rubric.level2Description,
                Icons.thumb_up_alt_outlined, Colors.blueAccent),
            const SizedBox(height: 6),
            _buildRubricTile(3, 'Independent', rubric.level3Description,
                Icons.check_circle_outline, Colors.greenAccent),
            const SizedBox(height: 20),
            const Text('Manually Set / Update Rating:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildQuickRateBtn(context, curriculum, learnerId, task.id, 1,
                    'Needs Help', Icons.warning_amber_rounded, Colors.orangeAccent),
                const SizedBox(width: 8),
                _buildQuickRateBtn(context, curriculum, learnerId, task.id, 2,
                    'Proficient', Icons.thumb_up_alt_outlined, Colors.blueAccent),
                const SizedBox(width: 8),
                _buildQuickRateBtn(context, curriculum, learnerId, task.id, 3,
                    'Independent', Icons.check_circle_outline, Colors.greenAccent),
              ],
            ),
            const SizedBox(height: 16),
          ],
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
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRubricTile(
      int level, String name, String text, IconData icon, Color color) {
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
                fontWeight: FontWeight.bold, color: color, fontSize: 12),
          ),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 11)),
          ),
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
          const Row(
            children: [
              Icon(Icons.verified_outlined, size: 18, color: Colors.blueAccent),
              SizedBox(width: 8),
              Text(
                'Curriculum & Framework Attributions',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'This structured curriculum is adapted from public domain teen driver education frameworks and standards, including:',
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),
          const SizedBox(height: 10),
          ...CurriculumData.attributions.map((attr) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '• ${attr.title}',
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0, top: 2.0),
                    child: Text(
                      '${attr.developer} — ${attr.focus}',
                      style: TextStyle(
                          fontSize: 11, color: Colors.grey.shade400),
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
      BuildContext context, CurriculumProvider curriculum) {
    final allTasks = CurriculumData.allTasks;
    final masteredTasks =
        allTasks.where((t) => curriculum.isTaskMastered(t.id)).toList();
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
                  context, 'Mastered', masteredTasks.length, Colors.greenAccent),
              const SizedBox(width: 8),
              _buildStatCard(context, 'Proficient', proficientTasks.length,
                  Colors.blueAccent),
              const SizedBox(width: 8),
              _buildStatCard(context, 'Needs Help', needsHelpTasks.length,
                  Colors.orangeAccent),
              const SizedBox(width: 8),
              _buildStatCard(
                  context, 'Remaining', unattemptedTasks.length, Colors.grey),
            ],
          ),
          const SizedBox(height: 20),

          // Needs Help / Priority Skills Section
          if (needsHelpTasks.isNotEmpty) ...[
            _buildBreakdownCategory(
              context,
              title: 'Needs Focus & Practice (Level 1)',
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
              title: 'Proficient Skills (Level 2)',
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
              title: 'Mastered Skills (Level 3 - Independent)',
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
              title: 'Upcoming / Untested Skills',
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
      BuildContext context, String label, int count, Color color) {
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
                  fontSize: 18, fontWeight: FontWeight.bold, color: color),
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
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const Divider(height: 16),
            ...tasks.map((task) {
              final phase = CurriculumData.getPhaseForTask(task.id);
              final lesson = CurriculumData.getLessonForTask(task.id);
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
                          Text(task.title,
                              style: const TextStyle(
                                  fontSize: 13, fontWeight: FontWeight.w600)),
                          if (phase != null && lesson != null)
                            Text(
                              'Phase ${phase.phaseNumber} • Lesson ${lesson.lessonNumber}',
                              style: TextStyle(
                                  fontSize: 10, color: Colors.grey.shade400),
                            ),
                        ],
                      ),
                    ),
                    if (progress.lastPracticedTimestamp != null)
                      Text(
                        DateFormat.MMMd()
                            .format(progress.lastPracticedTimestamp!),
                        style: TextStyle(
                            fontSize: 11, color: Colors.grey.shade400),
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
}
