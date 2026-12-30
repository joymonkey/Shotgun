import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../data/database_helper.dart';
import '../data/curriculum_data.dart';
import '../l10n/l10n_ext.dart';
import '../models/drive_log.dart';
import '../models/curriculum.dart';
import '../providers/active_drive_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/curriculum_provider.dart';
import '../providers/drive_hours_provider.dart';
import '../utils/time_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/weather_options.dart';
import '../config/road_type_options.dart';
import '../widgets/hours_goal_celebration_sheet.dart';

class DriveSummaryScreen extends StatefulWidget {
  final DateTime startTime;
  final DateTime endTime;
  final int durationMinutes;
  final Map<String, int>? initialEvaluations;

  const DriveSummaryScreen({
    super.key,
    required this.startTime,
    required this.endTime,
    required this.durationMinutes,
    this.initialEvaluations,
  });

  @override
  State<DriveSummaryScreen> createState() => _DriveSummaryScreenState();
}

class _DriveSummaryScreenState extends State<DriveSummaryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();
  String _selectedWeatherId = 'clear';
  final Set<String> _selectedRoadTypes = {};
  String? _selectedSupervisorId;

  late int _dayMinutes;
  late int _nightMinutes;
  List<String> _previousLocations = [];
  bool _isLoading = false;

  late Map<String, int> _evaluations;

  @override
  void initState() {
    super.initState();
    _calculateInitialSplit();
    _loadPreviousLocations();
    _evaluations = Map<String, int>.from(widget.initialEvaluations ?? {});
    _selectedSupervisorId =
        context.read<DriveHoursProvider>().defaultSupervisor?.supervisorId;
  }

  @override
  void dispose() {
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _calculateInitialSplit() {
    final settings = context.read<SettingsProvider>();
    final split = TimeUtils.splitDayNightMinutes(
      startTime: widget.startTime,
      endTime: widget.endTime,
      nightStart: settings.nightTimeStart,
      nightEnd: settings.nightTimeEnd,
      activeTotalMinutes: widget.durationMinutes,
    );
    _dayMinutes = split.dayMinutes;
    _nightMinutes = split.nightMinutes;
  }

  Future<void> _loadPreviousLocations() async {
    final prefs = await SharedPreferences.getInstance();
    final learnerId = prefs.getString('current_learner_id') ?? '';
    if (learnerId.isNotEmpty) {
      final locations = await DatabaseHelper().getPreviousLocations(learnerId);
      if (mounted) {
        setState(() {
          _previousLocations = locations;
        });
      }
    }
  }

  void _showAddSkillsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          return DraggableScrollableSheet(
            initialChildSize: 0.85,
            minChildSize: 0.5,
            maxChildSize: 0.95,
            builder: (_, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade600,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.l10n.summarySelectPracticedSkills,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(context.l10n.commonDone),
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.fromLTRB(
                          16,
                          16,
                          16,
                          16 + MediaQuery.paddingOf(context).bottom,
                        ),
                        itemCount: CurriculumData.phasesForLocale(context.activeLocale).length,
                        itemBuilder: (context, phaseIdx) {
                          final phase = CurriculumData.phasesForLocale(context.activeLocale)[phaseIdx];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ExpansionTile(
                              leading: CircleAvatar(
                                radius: 14,
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withValues(alpha: 0.2),
                                child: Text(
                                  'P${phase.phaseNumber}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              title: Text(
                                phase.title,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              children: phase.lessons.expand((lesson) {
                                return lesson.tasks.map((task) {
                                  final currentRating = _evaluations[task.id];
                                  return CheckboxListTile(
                                    dense: true,
                                    title: Text(task.title),
                                    subtitle: Text(
                                        context.l10n.summaryLessonNumber(
                                          lesson.lessonNumber,
                                        ),
                                        style: const TextStyle(fontSize: 11)),
                                    value: currentRating != null,
                                    onChanged: (bool? checked) {
                                      setState(() {
                                        if (checked == true) {
                                          _evaluations[task.id] = 2; // Default to Proficient
                                        } else {
                                          _evaluations.remove(task.id);
                                        }
                                      });
                                      setModalState(() {});
                                    },
                                  );
                                });
                              }).toList(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _saveLog() async {
    if (!_formKey.currentState!.validate()) return;

    final driveHoursProvider = context.read<DriveHoursProvider>();
    final curriculumProvider = context.read<CurriculumProvider>();
    final activeDriveProvider = context.read<ActiveDriveProvider>();
    final rules = context.read<SettingsProvider>().activeStateRules;
    final wasGoalCompleteBefore = areRequiredHoursComplete(
      totalMinutes: driveHoursProvider.totalMinutes,
      nightMinutes: driveHoursProvider.totalNightMinutes,
      rules: rules,
    );

    setState(() => _isLoading = true);

    final prefs = await SharedPreferences.getInstance();
    final learnerId = prefs.getString('current_learner_id') ?? '';
    final supervisors = driveHoursProvider.supervisors;
    final chosenSupervisor = supervisors.where(
      (s) => s.supervisorId == _selectedSupervisorId,
    );
    final supervisorName = chosenSupervisor.isNotEmpty
        ? chosenSupervisor.first.name
        : (driveHoursProvider.defaultSupervisor?.name ??
            prefs.getString('supervisor_name') ??
            'Supervisor');
    final uid = chosenSupervisor.isNotEmpty
        ? chosenSupervisor.first.supervisorId
        : (driveHoursProvider.defaultSupervisor?.supervisorId ??
            prefs.getString('local_supervisor_uid') ??
            'local_uid');

    if (learnerId.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.summaryErrorNoActiveLearner)));
      }
      setState(() => _isLoading = false);
      return;
    }

    final profile = await DatabaseHelper().getLearnerProfile(learnerId);
    final nextDriveNumber = (profile?.latestDriveNumber ?? 0) + 1;
    final logId = const Uuid().v4();

    final log = DriveLog(
      logId: logId,
      learnerId: learnerId,
      driveNumber: nextDriveNumber,
      supervisorUid: uid,
      supervisorName: supervisorName,
      startTime: widget.startTime,
      endTime: widget.endTime,
      dayMinutes: _dayMinutes,
      nightMinutes: _nightMinutes,
      weather: _selectedWeatherId,
      notes: _notesController.text.trim(),
      location: _locationController.text.trim(),
      roadTypes: _selectedRoadTypes.toList(),
      verified: true,
    );

    // Save drive log through provider to notify listeners and update recent logs / total hours immediately
    await driveHoursProvider.addDriveLog(log);

    // Finalize and clear the active drive tracking state & wakelock
    await activeDriveProvider.stopTracking();

    // Commit skill evaluations & check for new milestone badges
    List<LearnerBadge> newlyEarnedBadges = [];
    if (mounted) {
      newlyEarnedBadges = await curriculumProvider.commitDriveEvaluations(
        logId: logId,
        learnerId: learnerId,
        customRatings: _evaluations,
      );
    }

    if (!mounted) return;

    if (newlyEarnedBadges.isNotEmpty) {
      await _showBadgeCelebrationDialog(newlyEarnedBadges);
    }

    if (!mounted) return;
    final isGoalCompleteNow = areRequiredHoursComplete(
      totalMinutes: driveHoursProvider.totalMinutes,
      nightMinutes: driveHoursProvider.totalNightMinutes,
      rules: rules,
    );
    if (!wasGoalCompleteBefore && isGoalCompleteNow) {
      await showHoursGoalCelebrationSheet(context);
    }

    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  Future<void> _showBadgeCelebrationDialog(List<LearnerBadge> badges) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, size: 72, color: Colors.amberAccent),
            const SizedBox(height: 16),
            Text(
              context.l10n.summaryBadgeUnlockedTitle,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ...badges.map((b) {
              final phase = CurriculumData.getPhaseById(
                b.phaseId,
                locale: context.activeLocale,
              );
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.4)),
                ),
                child: Column(
                  children: [
                    Text(
                      phase?.milestoneBadgeName ?? b.badgeName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.amberAccent,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (phase != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        phase.milestoneBadgeDescription,
                        style: const TextStyle(fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text(context.l10n.summaryAwesome,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: !_isLoading,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.summaryTitle),
        ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.summaryTotalTimeMinutes(widget.durationMinutes),
                  style:
                      const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Time Split
                Text(l10n.summaryTimeSplit,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  l10n.summaryTimeSplitHelper,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade400,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue: _dayMinutes.toString(),
                        decoration: InputDecoration(
                            labelText: l10n.summaryDayMinutes,
                            border: const OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                        onChanged: (val) {
                          int dm = int.tryParse(val) ?? 0;
                          setState(() {
                            _dayMinutes = dm;
                            _nightMinutes = widget.durationMinutes - dm;
                            if (_nightMinutes < 0) _nightMinutes = 0;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        key: ValueKey(_nightMinutes),
                        initialValue: _nightMinutes.toString(),
                        decoration: InputDecoration(
                            labelText: l10n.summaryNightMinutes,
                            border: const OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                        onChanged: (val) {
                          int nm = int.tryParse(val) ?? 0;
                          setState(() {
                            _nightMinutes = nm;
                            _dayMinutes = widget.durationMinutes - nm;
                            if (_dayMinutes < 0) _dayMinutes = 0;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Location Autocomplete
                Autocomplete<String>(
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text.isEmpty) {
                      return const Iterable<String>.empty();
                    }
                    return _previousLocations.where((String option) {
                      return option
                          .toLowerCase()
                          .contains(textEditingValue.text.toLowerCase());
                    });
                  },
                  onSelected: (String selection) {
                    _locationController.text = selection;
                  },
                  fieldViewBuilder:
                      (context, controller, focusNode, onEditingComplete) {
                    controller.addListener(() {
                      _locationController.text = controller.text;
                    });
                    return TextFormField(
                      controller: controller,
                      focusNode: focusNode,
                      decoration: InputDecoration(
                        labelText: l10n.summaryLocationLabel,
                        hintText: l10n.summaryLocationHint,
                        border: const OutlineInputBorder(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Road Types (1-Tap Chips)
                Text(l10n.summaryRoadEnvironments,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: roadTypeOptions.map((option) {
                    final isSelected = _selectedRoadTypes.contains(option.id);
                    return FilterChip(
                      label: Text(localizedRoadTypeLabel(context, option.id)),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedRoadTypes.add(option.id);
                          } else {
                            _selectedRoadTypes.remove(option.id);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),

                // Supervising Driver Picker (when saved supervisors exist)
                Builder(
                  builder: (context) {
                    final supervisors =
                        context.watch<DriveHoursProvider>().supervisors;
                    if (supervisors.length <= 1) return const SizedBox.shrink();
                    final effectiveId = supervisors.any(
                            (s) => s.supervisorId == _selectedSupervisorId)
                        ? _selectedSupervisorId
                        : supervisors.first.supervisorId;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: DropdownButtonFormField<String>(
                        initialValue: effectiveId,
                        decoration: InputDecoration(
                          labelText: l10n.summarySupervisingDriver,
                          border: const OutlineInputBorder(),
                        ),
                        items: supervisors.map((s) {
                          return DropdownMenuItem<String>(
                            value: s.supervisorId,
                            child: Text(s.name),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _selectedSupervisorId = val);
                          }
                        },
                      ),
                    );
                  },
                ),

                // Weather Dropdown
                DropdownButtonFormField<String>(
                  initialValue: _selectedWeatherId,
                  decoration: InputDecoration(
                    labelText: l10n.summaryWeather,
                    border: const OutlineInputBorder(),
                  ),
                  items: weatherOptions.map((option) {
                    return DropdownMenuItem<String>(
                      value: option.id,
                      child: Text(localizedWeatherLabel(context, option.id)),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _selectedWeatherId = val);
                    }
                  },
                ),
                const SizedBox(height: 16),

                // Notes
                TextFormField(
                  controller: _notesController,
                  decoration: InputDecoration(
                    labelText: l10n.summaryNotesLabel,
                    hintText: l10n.summaryNotesHint,
                    border: const OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 24),

                // Skills Practiced Section
                _buildSkillsSection(context),
                const SizedBox(height: 32),

                if (_isLoading)
                  const Center(child: CircularProgressIndicator())
                else
                  ElevatedButton(
                    onPressed: _saveLog,
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: Text(l10n.summarySaveButton,
                        style: const TextStyle(fontSize: 18)),
                  ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _isLoading
                      ? null
                      : () async {
                          final activeDriveProvider =
                              context.read<ActiveDriveProvider>();
                          final curriculumProvider =
                              context.read<CurriculumProvider>();
                          await activeDriveProvider.discardTracking();
                          curriculumProvider.clearInDriveEvaluations();
                          if (context.mounted) {
                            Navigator.of(context)
                                .popUntil((route) => route.isFirst);
                          }
                        },
                  child: Text(l10n.summaryDiscardButton,
                      style: const TextStyle(color: Colors.redAccent)),
                ),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildSkillsSection(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.summarySkillsPracticedGraded,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            TextButton.icon(
              onPressed: () => _showAddSkillsModal(context),
              icon: const Icon(Icons.add, size: 18),
              label: Text(
                  _evaluations.isEmpty ? l10n.summaryTagSkills : l10n.summaryEditSkills),
            ),
          ],
        ),
        if (_evaluations.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white10),
            ),
            child: Center(
              child: Text(
                l10n.summaryNoSkillsTagged,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),
          )
        else
          ..._evaluations.entries.map((entry) {
            final locale = context.activeLocale;
            final task = CurriculumData.getTaskById(entry.key, locale: locale);
            final lesson =
                CurriculumData.getLessonForTask(entry.key, locale: locale);
            final rating = entry.value;

            if (task == null) return const SizedBox.shrink();

            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: () {
                            setState(() {
                              _evaluations.remove(entry.key);
                            });
                          },
                        ),
                      ],
                    ),
                    if (lesson != null)
                      Text(
                        l10n.homeLessonTitle(
                          lesson.lessonNumber,
                          lesson.displayShortTitle,
                        ),
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _buildSummaryRatingChip(
                          1,
                          l10n.ratingNeedsHelp,
                          Icons.warning_amber_rounded,
                          rating == 1,
                          Colors.orangeAccent,
                          () => setState(() => _evaluations[entry.key] = 1),
                        ),
                        const SizedBox(width: 6),
                        _buildSummaryRatingChip(
                          2,
                          l10n.ratingProficient,
                          Icons.thumb_up_alt_outlined,
                          rating == 2,
                          Colors.lightBlueAccent,
                          () => setState(() => _evaluations[entry.key] = 2),
                        ),
                        const SizedBox(width: 6),
                        _buildSummaryRatingChip(
                          3,
                          l10n.ratingIndependent,
                          Icons.check_circle_outline,
                          rating == 3,
                          Colors.greenAccent,
                          () => setState(() => _evaluations[entry.key] = 3),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildSummaryRatingChip(
    int level,
    String label,
    IconData icon,
    bool isSelected,
    Color color,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
          decoration: BoxDecoration(
            color: isSelected
                ? color.withValues(alpha: 0.25)
                : Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isSelected ? color : Colors.white12,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 13, color: isSelected ? color : Colors.grey.shade400),
              const SizedBox(width: 4),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? color : Colors.grey.shade400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
