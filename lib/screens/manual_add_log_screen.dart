import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../data/database_helper.dart';
import '../data/curriculum_data.dart';
import '../l10n/l10n_ext.dart';
import '../models/drive_log.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/curriculum_provider.dart';
import '../providers/settings_provider.dart';
import '../config/weather_options.dart';
import '../config/road_type_options.dart';
import '../widgets/hours_goal_celebration_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class ManualAddLogScreen extends StatefulWidget {
  final String learnerId;
  final DriveLog? existingLog;

  const ManualAddLogScreen({
    super.key,
    required this.learnerId,
    this.existingLog,
  });

  @override
  State<ManualAddLogScreen> createState() => _ManualAddLogScreenState();
}

class _ManualAddLogScreenState extends State<ManualAddLogScreen> {
  final _formKey = GlobalKey<FormState>();
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _startTime = TimeOfDay.now();
  int _dayMinutes = 0;
  int _nightMinutes = 0;
  String _selectedWeatherId = 'clear';
  final Set<String> _selectedRoadTypes = {};
  String? _selectedSupervisorId;
  List<String> _previousLocations = [];
  bool _isLoading = false;

  Map<String, int> _evaluations = {};

  @override
  void initState() {
    super.initState();
    _loadPreviousLocations();

    if (widget.existingLog != null) {
      final log = widget.existingLog!;
      _selectedDate = log.startTime;
      _startTime =
          TimeOfDay(hour: log.startTime.hour, minute: log.startTime.minute);
      _dayMinutes = log.dayMinutes;
      _nightMinutes = log.nightMinutes;
      _locationController.text = log.location;
      _notesController.text = log.notes;
      _selectedRoadTypes.addAll(log.roadTypes);
      _selectedSupervisorId = log.supervisorUid;

      if (weatherOptions.any((opt) => opt.id == log.weather)) {
        _selectedWeatherId = log.weather;
      } else {
        _selectedWeatherId = 'clear';
      }

      _loadExistingEvaluations(log.logId);
    } else {
      _selectedSupervisorId =
          context.read<DriveHoursProvider>().defaultSupervisor?.supervisorId;
    }
  }

  Future<void> _loadExistingEvaluations(String logId) async {
    final evals = await DatabaseHelper().getEvaluationsForDrive(logId);
    if (mounted && evals.isNotEmpty) {
      setState(() {
        _evaluations = {for (final e in evals) e.taskId: e.rating};
      });
    }
  }

  @override
  void dispose() {
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadPreviousLocations() async {
    final locations =
        await DatabaseHelper().getPreviousLocations(widget.learnerId);
    if (mounted) {
      setState(() {
        _previousLocations = locations;
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _startTime,
    );
    if (picked != null && picked != _startTime) {
      setState(() {
        _startTime = picked;
      });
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
                            context.l10n.manualTagPracticedSkills,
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
                                    color:
                                        Theme.of(context).colorScheme.primary,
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
                                          _evaluations[task.id] = 2;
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

  Future<void> _deleteLog() async {
    final l10n = context.l10n;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.manualDeleteEntryTitle),
        content: Text(l10n.manualDeleteEntryBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      setState(() => _isLoading = true);
      await context
          .read<DriveHoursProvider>()
          .deleteDriveLog(widget.existingLog!);
      if (mounted) Navigator.of(context).pop();
    }
  }

  Future<void> _saveLog() async {
    if (!_formKey.currentState!.validate()) return;

    if (_dayMinutes == 0 && _nightMinutes == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.manualEnterDurationError)));
      return;
    }

    setState(() => _isLoading = true);

    final provider = context.read<DriveHoursProvider>();
    final rules = context.read<SettingsProvider>().activeStateRules;
    final wasGoalCompleteBefore = areRequiredHoursComplete(
      totalMinutes: provider.totalMinutes,
      nightMinutes: provider.totalNightMinutes,
      rules: rules,
    );
    final nextDriveNumber = widget.existingLog?.driveNumber ??
        ((provider.currentLearner?.latestDriveNumber ?? 0) + 1);

    final prefs = await SharedPreferences.getInstance();
    final chosenSupervisor = provider.supervisors.where(
      (s) => s.supervisorId == _selectedSupervisorId,
    );
    final supervisorName = chosenSupervisor.isNotEmpty
        ? chosenSupervisor.first.name
        : (widget.existingLog?.supervisorName ??
            provider.defaultSupervisor?.name ??
            prefs.getString('supervisor_name') ??
            'Supervisor');
    final uid = chosenSupervisor.isNotEmpty
        ? chosenSupervisor.first.supervisorId
        : (widget.existingLog?.supervisorUid ??
            provider.defaultSupervisor?.supervisorId ??
            prefs.getString('local_supervisor_uid') ??
            'local_uid');

    final startDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _startTime.hour,
      _startTime.minute,
    );

    final endDateTime =
        startDateTime.add(Duration(minutes: _dayMinutes + _nightMinutes));
    final logId = widget.existingLog?.logId ?? const Uuid().v4();

    final log = DriveLog(
      logId: logId,
      learnerId: widget.learnerId,
      driveNumber: nextDriveNumber,
      supervisorUid: uid,
      supervisorName: supervisorName,
      startTime: startDateTime,
      endTime: endDateTime,
      dayMinutes: _dayMinutes,
      nightMinutes: _nightMinutes,
      weather: _selectedWeatherId,
      notes: _notesController.text.trim().isEmpty
          ? (widget.existingLog != null ? '' : 'Manually added')
          : _notesController.text.trim(),
      location: _locationController.text.trim(),
      roadTypes: _selectedRoadTypes.toList(),
      verified: widget.existingLog?.verified ?? true,
    );

    if (widget.existingLog != null) {
      await provider.updateDriveLog(widget.existingLog!, log);
    } else {
      await provider.addDriveLog(log);
    }

    // Commit evaluations
    if (_evaluations.isNotEmpty && mounted) {
      await context.read<CurriculumProvider>().commitDriveEvaluations(
            logId: logId,
            learnerId: widget.learnerId,
            customRatings: _evaluations,
          );
    }

    if (!mounted) return;
    final isGoalCompleteNow = areRequiredHoursComplete(
      totalMinutes: provider.totalMinutes,
      nightMinutes: provider.totalNightMinutes,
      rules: rules,
    );
    if (!wasGoalCompleteBefore && isGoalCompleteNow) {
      await showHoursGoalCelebrationSheet(context);
    }

    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingLog != null
            ? l10n.manualEditLogTitle
            : l10n.manualAddHoursTitle),
        centerTitle: true,
        actions: [
          if (widget.existingLog != null)
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: l10n.manualDeleteLogTooltip,
              onPressed: _deleteLog,
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ListTile(
                        title: Text(l10n.manualDateLabel),
                        subtitle: Text(
                          DateFormat.yMMMd(context.localeTag).format(_selectedDate),
                        ),
                        trailing: const Icon(Icons.calendar_today),
                        onTap: () => _selectDate(context),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ListTile(
                        title: Text(l10n.manualStartTimeLabel),
                        subtitle: Text(_startTime.format(context)),
                        trailing: const Icon(Icons.access_time),
                        onTap: () => _selectTime(context),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(l10n.manualDurationLabel,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue:
                            _dayMinutes == 0 ? '' : _dayMinutes.toString(),
                        decoration: InputDecoration(
                            labelText: l10n.summaryDayMinutes,
                            border: const OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                        onChanged: (val) {
                          _dayMinutes = int.tryParse(val) ?? 0;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        initialValue:
                            _nightMinutes == 0 ? '' : _nightMinutes.toString(),
                        decoration: InputDecoration(
                            labelText: l10n.summaryNightMinutes,
                            border: const OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                        onChanged: (val) {
                          _nightMinutes = int.tryParse(val) ?? 0;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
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

                // Tagged Skills in this manual drive
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.manualSkillsPracticed,
                      style:
                          const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    TextButton.icon(
                      onPressed: () => _showAddSkillsModal(context),
                      icon: const Icon(Icons.add, size: 18),
                      label: Text(_evaluations.isEmpty
                          ? l10n.summaryTagSkills
                          : l10n.manualAddTagSkills),
                    ),
                  ],
                ),
                if (_evaluations.isNotEmpty) ...[
                  ..._evaluations.entries.map((entry) {
                    final locale = context.activeLocale;
                    final task =
                        CurriculumData.getTaskById(entry.key, locale: locale);
                    final lesson = CurriculumData.getLessonForTask(
                      entry.key,
                      locale: locale,
                    );
                    final rating = entry.value;
                    if (task == null) return const SizedBox.shrink();

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: InkWell(
                        onLongPress: () =>
                            _showChangeRatingDialog(entry.key, rating),
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          task.title,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        if (lesson != null)
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 2.0),
                                            child: Text(
                                              l10n.homeLessonTitle(
                                                lesson.lessonNumber,
                                                lesson.displayShortTitle,
                                              ),
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: Colors.grey.shade400,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.info_outline,
                                        size: 18, color: Colors.grey),
                                    tooltip: l10n.manualChangeGradeTooltip,
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    onPressed: () => _showChangeRatingDialog(
                                        entry.key, rating),
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: const Icon(Icons.close,
                                        size: 18, color: Colors.grey),
                                    tooltip: l10n.manualRemoveSkillTooltip,
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    onPressed: () {
                                      setState(
                                          () => _evaluations.remove(entry.key));
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              // 1-Tap Skill Selector Chips
                              Row(
                                children: [
                                  _buildManualRatingChip(
                                    1,
                                    l10n.ratingNeedsHelp,
                                    Icons.warning_amber_rounded,
                                    rating == 1,
                                    Colors.orangeAccent,
                                    () => setState(
                                        () => _evaluations[entry.key] = 1),
                                  ),
                                  const SizedBox(width: 6),
                                  _buildManualRatingChip(
                                    2,
                                    l10n.ratingProficient,
                                    Icons.thumb_up_alt_outlined,
                                    rating == 2,
                                    Colors.lightBlueAccent,
                                    () => setState(
                                        () => _evaluations[entry.key] = 2),
                                  ),
                                  const SizedBox(width: 6),
                                  _buildManualRatingChip(
                                    3,
                                    l10n.ratingIndependent,
                                    Icons.check_circle_outline,
                                    rating == 3,
                                    Colors.greenAccent,
                                    () => setState(
                                        () => _evaluations[entry.key] = 3),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildManualRatingChip(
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

  void _showChangeRatingDialog(String taskId, int currentRating) {
    final l10n = context.l10n;
    final locale = context.activeLocale;
    final task = CurriculumData.getTaskById(taskId, locale: locale);
    final lesson = CurriculumData.getLessonForTask(taskId, locale: locale);
    if (task == null) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (modalContext) {
        return SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade600,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  task.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (lesson != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2.0),
                    child: Text(
                      l10n.homeLessonTitle(
                        lesson.lessonNumber,
                        lesson.displayShortTitle,
                      ),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                Text(
                  l10n.manualSelectMastery,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 10),
                _buildRatingOptionTile(
                  taskId: taskId,
                  rating: 1,
                  icon: Icons.warning_amber_rounded,
                  title: l10n.ratingNeedsHelp,
                  description: lesson?.rubric.level1Description ??
                      l10n.manualFallbackLevel1,
                  color: Colors.orangeAccent,
                  isSelected: _evaluations[taskId] == 1,
                ),
                const SizedBox(height: 8),
                _buildRatingOptionTile(
                  taskId: taskId,
                  rating: 2,
                  icon: Icons.thumb_up_alt_outlined,
                  title: l10n.ratingProficient,
                  description: lesson?.rubric.level2Description ??
                      l10n.manualFallbackLevel2,
                  color: Colors.lightBlueAccent,
                  isSelected: _evaluations[taskId] == 2,
                ),
                const SizedBox(height: 8),
                _buildRatingOptionTile(
                  taskId: taskId,
                  rating: 3,
                  icon: Icons.check_circle_outline,
                  title: l10n.ratingIndependentMastered,
                  description: lesson?.rubric.level3Description ??
                      l10n.manualFallbackLevel3,
                  color: Colors.greenAccent,
                  isSelected: _evaluations[taskId] == 3,
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRatingOptionTile({
    required String taskId,
    required int rating,
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required bool isSelected,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _evaluations[taskId] = rating;
        });
        Navigator.pop(context);
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.18)
              : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? color : Colors.white12,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                icon,
                color: color,
                size: 16,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: isSelected ? color : Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: color, size: 18),
          ],
        ),
      ),
    );
  }
}
