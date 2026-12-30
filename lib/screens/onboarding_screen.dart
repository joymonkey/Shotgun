import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../config/app_config.dart';
import '../config/state_rules.dart';
import '../data/database_helper.dart';
import '../l10n/l10n_ext.dart';
import '../models/learner_profile.dart';
import '../models/supervisor_access.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/shotgun_logo.dart';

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
  static const String _defaultVehicleId = 'sedan';
  static const String _defaultColorHex = '#1E8E5A';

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
      vehicleIconId: _defaultVehicleId,
      vehicleColorHex: _defaultColorHex,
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

    // RootWrapper watches DriveHoursProvider and automatically swaps from
    // OnboardingScreen to MainShellScreen once currentLearner is non-null.
    if (!mounted) return;
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  Future<void> _pickLanguage(BuildContext context) async {
    final settingsProvider = context.read<SettingsProvider>();
    final l10n = context.l10n;
    final activeCode =
        settingsProvider.localeCode ?? context.activeLocale.languageCode;
    final options = <(String, String)>[
      ('en', l10n.settingsLanguageEnglish),
      ('es', l10n.settingsLanguageSpanish),
      ('pt', l10n.settingsLanguagePortuguese),
      ('fr', l10n.settingsLanguageFrench),
    ];

    final chosen = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            for (final (code, label) in options)
              ListTile(
                title: Text(label),
                trailing: activeCode == code
                    ? const Icon(
                        Icons.check,
                        color: AppTheme.interstateGreenBright,
                      )
                    : null,
                onTap: () => Navigator.pop(ctx, code),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );

    if (chosen != null && mounted) {
      await settingsProvider.updateLocaleCode(chosen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeLangCode = context.activeLocale.languageCode.toUpperCase();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Branded Vector Logo Lockup with compact top-right Language pill
              Stack(
                alignment: Alignment.center,
                children: [
                  const SizedBox(width: double.infinity),
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: ShotgunLogoLockup(iconSize: 78),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Material(
                      color: AppTheme.cockpitSurface,
                      borderRadius: BorderRadius.circular(20),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => _pickLanguage(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppTheme.hairlineBorder),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.translate_outlined,
                                size: 15,
                                color: AppTheme.textSecondary,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                activeLangCode,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textPrimary,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                context.l10n.onboardingTagline,
                textAlign: TextAlign.center,
                style: const TextStyle(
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
                  _stepPill(0, context.l10n.onboardingStep1),
                  const SizedBox(width: 8),
                  _stepPill(1, context.l10n.onboardingStep2),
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
    final l10n = context.l10n;
    final rules = supportedStates[_selectedStateCode] ?? supportedStates['MA']!;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _learnerNameController,
            decoration: InputDecoration(
              labelText: l10n.onboardingLearnerNameLabel,
              hintText: l10n.onboardingLearnerNameHint,
              prefixIcon: const Icon(Icons.person_outline),
            ),
            textCapitalization: TextCapitalization.words,
            validator: (v) =>
                v == null || v.trim().isEmpty ? l10n.onboardingLearnerNameError : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _supervisorNameController,
            decoration: InputDecoration(
              labelText: l10n.onboardingSupervisorNameLabel,
              hintText: l10n.onboardingSupervisorNameHint,
              prefixIcon: const Icon(Icons.badge_outlined),
            ),
            textCapitalization: TextCapitalization.words,
            validator: (v) =>
                v == null || v.trim().isEmpty ? l10n.onboardingSupervisorNameError : null,
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: _selectedStateCode,
            decoration: InputDecoration(
              labelText: l10n.onboardingStateRulesLabel,
              prefixIcon: const Icon(Icons.flag_outlined),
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
                  l10n.onboardingStateRequirementsHeader(
                    rules.stateName.toUpperCase(),
                  ),
                  style: AppTheme.sectionLabelStyle,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.onboardingTotalHours(
                          rules.totalHoursRequired > 0
                              ? l10n.onboardingHoursCount(rules.totalHoursRequired)
                              : l10n.onboardingNoMin,
                        ),
                        style: AppTheme.tabularStyle(
                          fontSize: 14,
                          color: AppTheme.interstateGreenBright,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        l10n.onboardingNightHours(
                          rules.nightHoursRequired > 0
                              ? l10n.onboardingHoursCount(rules.nightHoursRequired)
                              : l10n.onboardingRecommended,
                        ),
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
                  rules.localizedNotes(context.activeLocale),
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
                        Text(
                          l10n.onboardingPermitDateLabel,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _permitIssueDate != null
                              ? DateFormat.yMMMd(context.localeTag).format(_permitIssueDate!)
                              : l10n.onboardingPermitDateHint,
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
            label: Text(l10n.onboardingNextButton),
          ),
        ],
      ),
    );
  }

  Widget _buildStep2(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.onboardingGuideTitle(AppConfig.shortName),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.onboardingGuideSubtitle,
          style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 16),

        _guideCard(
          icon: Icons.timer_outlined,
          accentColor: AppTheme.interstateGreenBright,
          title: l10n.onboardingCardHoursTitle,
          body: l10n.onboardingCardHoursBody,
        ),
        const SizedBox(height: 10),
        _guideCard(
          icon: Icons.route_outlined,
          accentColor: Colors.lightBlueAccent,
          title: l10n.onboardingCardCurriculumTitle,
          body: l10n.onboardingCardCurriculumBody,
        ),
        const SizedBox(height: 10),
        _guideCard(
          icon: Icons.record_voice_over_outlined,
          accentColor: AppTheme.halogenAmber,
          title: l10n.onboardingCardCuesTitle,
          body: l10n.onboardingCardCuesBody,
        ),
        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: AppTheme.halogenAmber.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.halogenAmber.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.info_outline,
                size: 18,
                color: AppTheme.halogenAmber,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.onboardingDisclaimer(
                    AppConfig.shortName,
                    AppConfig.publisherName,
                  ),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    height: 1.38,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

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
                child: Text(l10n.commonBack),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _finishOnboarding,
                  icon: const Icon(Icons.check_circle_outline),
                  label: Text(l10n.onboardingLetsDrive),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _guideCard({
    required IconData icon,
    required Color accentColor,
    required String title,
    required String body,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.cockpitSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: accentColor.withValues(alpha: 0.3)),
            ),
            child: Icon(icon, size: 20, color: accentColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppTheme.textSecondary,
                    height: 1.38,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
