import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../config/state_rules.dart';
import '../data/database_helper.dart';
import '../models/learner_profile.dart';
import '../models/supervisor_access.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/highway_progress_track.dart';
import 'main_shell_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _supervisorNameController = TextEditingController();
  final _learnerNameController = TextEditingController();

  int _step = 0;
  bool _isLoading = false;
  String _selectedStateCode = 'MA';
  DateTime? _permitIssueDate;
  String _selectedVehicleId = 'sedan';
  String _selectedColorHex = '#1E8E5A';

  @override
  void dispose() {
    _supervisorNameController.dispose();
    _learnerNameController.dispose();
    super.dispose();
  }

  Future<void> _pickPermitDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _permitIssueDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      setState(() => _permitIssueDate = picked);
    }
  }

  void _continueToStep2() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _step = 1);
  }

  Future<void> _finishOnboarding() async {
    setState(() => _isLoading = true);

    final driveProvider = context.read<DriveHoursProvider>();
    final settingsProvider = context.read<SettingsProvider>();
    final prefs = await SharedPreferences.getInstance();

    final supervisorName = _supervisorNameController.text.trim();
    final savedSupervisor = await driveProvider.addSupervisor(
      name: supervisorName,
      makeDefault: true,
    );
    final uid = savedSupervisor.supervisorId;
    await prefs.setString('local_supervisor_uid', uid);
    await prefs.setString('supervisor_name', supervisorName);

    final learnerId = const Uuid().v4();
    final randomCode =
        (1000 + (DateTime.now().millisecondsSinceEpoch % 9000)).toString();
    final learnerCode = 'SHTG-$randomCode';

    final profile = LearnerProfile(
      learnerId: learnerId,
      name: _learnerNameController.text.trim(),
      learnerCode: learnerCode,
      createdBy: uid,
      createdTimestamp: DateTime.now(),
      permitIssueDate: _permitIssueDate,
      vehicleIconId: _selectedVehicleId,
      vehicleColorHex: _selectedColorHex,
    );

    final access = SupervisorAccess(
      accessId: const Uuid().v4(),
      learnerId: learnerId,
      supervisorUid: uid,
      role: 'primary',
      addedTimestamp: DateTime.now(),
    );

    await DatabaseHelper().insertLearnerProfile(profile);
    await DatabaseHelper().insertSupervisorAccess(access);
    await prefs.setString('current_learner_id', learnerId);

    await settingsProvider.updateStateCode(_selectedStateCode);
    await settingsProvider.setOfflineMode(true);
    await driveProvider.loadLearnerAndLogs(learnerId);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShellScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Branded License-Plate Header
              Center(
                child: Image.asset(
                  'assets/icon/plate_badge.png',
                  height: 92,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                '100% Offline  •  Zero GPS  •  Zero Accounts',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                  color: AppTheme.interstateGreenBright,
                ),
              ),
              const SizedBox(height: 22),

              // Step Indicator
              Row(
                children: [
                  _stepPill(0, '1. Profile & State'),
                  const SizedBox(width: 8),
                  _stepPill(1, '2. Pick Your Ride'),
                ],
              ),
              const SizedBox(height: 20),

              if (_step == 0) _buildStep1(context) else _buildStep2(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepPill(int index, String label) {
    final active = _step == index;
    final done = _step > index;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: active
              ? AppTheme.interstateGreen.withValues(alpha: 0.18)
              : AppTheme.cockpitSurface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active || done
                ? AppTheme.interstateGreenBright
                : AppTheme.hairlineBorder,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: active || done
                ? AppTheme.interstateGreenBright
                : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildStep1(BuildContext context) {
    final rules = supportedStates[_selectedStateCode] ?? supportedStates['MA']!;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _learnerNameController,
            decoration: const InputDecoration(
              labelText: 'Learner\'s Name',
              hintText: 'e.g., Alex',
              prefixIcon: Icon(Icons.person_outline),
            ),
            textCapitalization: TextCapitalization.words,
            validator: (v) =>
                v == null || v.trim().isEmpty ? 'Enter learner name' : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _supervisorNameController,
            decoration: const InputDecoration(
              labelText: 'Your Name (Supervising Driver)',
              hintText: 'e.g., Mom, Dad, or Full Name',
              prefixIcon: Icon(Icons.badge_outlined),
            ),
            textCapitalization: TextCapitalization.words,
            validator: (v) =>
                v == null || v.trim().isEmpty ? 'Enter supervisor name' : null,
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: _selectedStateCode,
            decoration: const InputDecoration(
              labelText: 'State Licensing Rules',
              prefixIcon: Icon(Icons.flag_outlined),
            ),
            items: supportedStates.keys.map((code) {
              return DropdownMenuItem(
                value: code,
                child: Text('${supportedStates[code]!.stateName} ($code)'),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) setState(() => _selectedStateCode = val);
            },
          ),
          const SizedBox(height: 12),

          // Live State Rules Summary Card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.cockpitSurface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.hairlineBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${rules.stateName.toUpperCase()} REQUIREMENTS',
                  style: AppTheme.sectionLabelStyle,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Total: ${rules.totalHoursRequired > 0 ? '${rules.totalHoursRequired} hrs' : 'No min'}',
                        style: AppTheme.tabularStyle(
                          fontSize: 14,
                          color: AppTheme.interstateGreenBright,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Night: ${rules.nightHoursRequired > 0 ? '${rules.nightHoursRequired} hrs' : 'Recommended'}',
                        style: AppTheme.tabularStyle(
                          fontSize: 14,
                          color: AppTheme.halogenAmber,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  rules.notes,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Optional Permit Issue Date
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: _pickPermitDate,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              decoration: BoxDecoration(
                color: AppTheme.cockpitElevated,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.hairlineBorder),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today_outlined,
                      size: 19, color: AppTheme.textSecondary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Permit Issue Date (Optional)',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _permitIssueDate != null
                              ? DateFormat.yMMMd().format(_permitIssueDate!)
                              : 'Tap to track 6-month holding period',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: _permitIssueDate != null
                                ? FontWeight.w600
                                : FontWeight.normal,
                            color: _permitIssueDate != null
                                ? AppTheme.textPrimary
                                : AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _continueToStep2,
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Next: Pick Your Ride'),
          ),
        ],
      ),
    );
  }

  Widget _buildStep2(BuildContext context) {
    final previewColor = parseVehicleColor(_selectedColorHex);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Your Highway Progress Tracker',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        const Text(
          'Choose the vehicle silhouette & paint color that drives toward the Road Test sign as you log hours.',
          style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 16),

        HighwayProgressTrack(
          progress: 0.45,
          vehicleId: _selectedVehicleId,
          vehicleColorHex: _selectedColorHex,
        ),
        const SizedBox(height: 18),

        const Text('VEHICLE STYLE', style: AppTheme.sectionLabelStyle),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: vehicleOptions.map((opt) {
            final isSelected = opt.id == _selectedVehicleId;
            return InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() => _selectedVehicleId = opt.id),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.interstateGreen.withValues(alpha: 0.2)
                      : AppTheme.cockpitSurface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.interstateGreenBright
                        : AppTheme.hairlineBorder,
                    width: isSelected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    VectorVehicleIcon(
                      vehicleId: opt.id,
                      paintColor: previewColor,
                      width: 34,
                      height: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      opt.label,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 18),

        const Text('PAINT COLOR', style: AppTheme.sectionLabelStyle),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: paintColorOptions.map((opt) {
            final isSelected =
                opt.hex.toUpperCase() == _selectedColorHex.toUpperCase();
            return GestureDetector(
              onTap: () => setState(() => _selectedColorHex = opt.hex),
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: opt.color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.2),
                    width: isSelected ? 3 : 1,
                  ),
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 18, color: Colors.black87)
                    : null,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.cockpitSurface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.hairlineBorder),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline, size: 17, color: AppTheme.halogenAmber),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Shotgun is an independent practice & coaching aid by JoyMonkey Labs, not affiliated with any state RMV/DMV, and does not replace certified driver education.',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppTheme.textSecondary,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        if (_isLoading)
          const Center(child: CircularProgressIndicator())
        else
          Row(
            children: [
              OutlinedButton(
                onPressed: () => setState(() => _step = 0),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(84, 54),
                ),
                child: const Text('Back'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _finishOnboarding,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Let\'s Drive'),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
