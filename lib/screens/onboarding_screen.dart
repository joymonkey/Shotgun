import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../data/database_helper.dart';
import '../models/learner_profile.dart';
import '../models/supervisor_access.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../config/state_rules.dart';
import 'home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _supervisorNameController = TextEditingController();
  final _learnerNameController = TextEditingController();

  bool _isLoading = true;
  final bool _isOfflineMode = true;
  String? _selectedStateCode;

  @override
  void initState() {
    super.initState();
    _initializeOffline();
  }

  Future<void> _initializeOffline() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if ((prefs.getString('local_supervisor_uid') ?? '').isEmpty) {
        await prefs.setString('local_supervisor_uid', const Uuid().v4());
      }
      _supervisorNameController.text =
          prefs.getString('supervisor_name') ?? '';
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Offline setup failed: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _supervisorNameController.dispose();
    _learnerNameController.dispose();
    super.dispose();
  }

  Future<void> _createNewLog() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    
    final driveProvider = context.read<DriveHoursProvider>();
    final prefs = await SharedPreferences.getInstance();
    final supervisorName = _supervisorNameController.text.trim();
    final savedSupervisor = await driveProvider.addSupervisor(
      name: supervisorName,
      makeDefault: true,
    );
    final uid = savedSupervisor.supervisorId;
    await prefs.setString('local_supervisor_uid', uid);
    final learnerId = const Uuid().v4();
    // Generate a random 4 digit code for the code
    final randomCode = (1000 + (DateTime.now().millisecondsSinceEpoch % 9000)).toString();
    final learnerCode = 'SHTG-$randomCode';
    
    final profile = LearnerProfile(
      learnerId: learnerId,
      name: _learnerNameController.text.trim(),
      learnerCode: learnerCode,
      createdBy: uid,
      createdTimestamp: DateTime.now(),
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
    
    await _completeOnboarding(learnerId);
  }

  Future<void> _completeOnboarding(String learnerId) async {
    // Save current learner ID for future app launches
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_learner_id', learnerId);
    await prefs.setString('supervisor_name', _supervisorNameController.text.trim());

    if (_selectedStateCode != null && mounted) {
      await context.read<SettingsProvider>().updateStateCode(_selectedStateCode!);
    }
    if (mounted) {
      await context.read<SettingsProvider>().setOfflineMode(_isOfflineMode);
    }

    if (!mounted) return;

    final selectedCode = _selectedStateCode ?? 'MA';
    final stateRules = supportedStates[selectedCode] ?? supportedStates['MA']!;

    // Show state rules and driving practice reminder
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.tips_and_updates, color: Colors.amberAccent),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${stateRules.stateName} Driving Tips',
                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'State Requirement Summary:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '• Total Supervised Hours: ${stateRules.totalHoursRequired > 0 ? '${stateRules.totalHoursRequired} hrs' : 'None mandated'}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    Text(
                      '• Night Driving Required: ${stateRules.nightHoursRequired > 0 ? '${stateRules.nightHoursRequired} hrs' : 'None mandated'}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    if (stateRules.hasWeatherRequirement)
                      const Text(
                        '• Inclement Weather: Required by state',
                        style: TextStyle(fontSize: 13, color: Colors.orangeAccent),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Practice Recommendation',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                'Even if ${stateRules.stateName} does not legally mandate logged hours for night-time driving or adverse weather conditions, it is strongly recommended that learner drivers practice driving after dark and in challenging weather (such as rain, snow, or fog) to gain vital real-world experience.',
                style: TextStyle(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.85),
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline, size: 18, color: Colors.amberAccent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Important Notice: This app is intended as an assistant aid for supervisors of learner drivers and is not designed to replace formal training or lessons from certified professional driver instructors.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.settings, size: 18, color: Colors.blueAccent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'You can adjust your target hours or set custom night-time driving goals anytime in the Settings menu (⚙️).',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44),
            ),
            child: const Text('Got It! Let\'s Drive'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    
    // Load the profile into provider so the home screen displays it immediately
    await context.read<DriveHoursProvider>().loadLearnerAndLogs(learnerId);
    
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  Widget _buildCreateLearner() {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'New Learner',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            initialValue: _selectedStateCode ?? 'MA',
            decoration: InputDecoration(
              labelText: 'Select Your State',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            items: supportedStates.keys.map((code) {
              return DropdownMenuItem(
                value: code,
                child: Text('${supportedStates[code]!.stateName} ($code)'),
              );
            }).toList(),
            onChanged: (val) => setState(() => _selectedStateCode = val),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _learnerNameController,
            decoration: InputDecoration(
              labelText: 'Learner\'s Name',
              hintText: 'e.g., Alex',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            textCapitalization: TextCapitalization.words,
            validator: (value) => value == null || value.trim().isEmpty ? 'Required' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _supervisorNameController,
            decoration: InputDecoration(
              labelText: 'Your Name (Supervising Driver)',
              hintText: 'e.g., Mom, Dad, or Full Name',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            textCapitalization: TextCapitalization.words,
            validator: (value) => value == null || value.trim().isEmpty ? 'Required' : null,
          ),
          const SizedBox(height: 48),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else
            ElevatedButton(
              onPressed: _createNewLog,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text('Finish'),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _buildCreateLearner(),
          ),
        ),
      ),
    );
  }
}
