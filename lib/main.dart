import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'theme/app_theme.dart';
import 'providers/drive_hours_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/active_drive_provider.dart';
import 'providers/curriculum_provider.dart';
import 'screens/main_shell_screen.dart';
import 'screens/onboarding_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ShotgunApp());
}

class ShotgunApp extends StatelessWidget {
  const ShotgunApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DriveHoursProvider()..ensureInitialLearner()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => ActiveDriveProvider()),
        ChangeNotifierProvider(create: (_) => CurriculumProvider()),
      ],
      child: MaterialApp(
        title: AppConfig.appName,
        theme: AppTheme.darkTheme,
        home: const RootWrapper(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class RootWrapper extends StatefulWidget {
  const RootWrapper({super.key});

  @override
  State<RootWrapper> createState() => _RootWrapperState();
}

class _RootWrapperState extends State<RootWrapper> {
  String? _lastLoadedLearnerId;

  @override
  Widget build(BuildContext context) {
    return Consumer<DriveHoursProvider>(
      builder: (context, provider, _) {
        if (!provider.isLoaded) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        
        if (provider.currentLearner == null) {
          return const OnboardingScreen();
        }

        // Trigger curriculum load when learner changes
        final currentId = provider.currentLearner!.learnerId;
        if (_lastLoadedLearnerId != currentId) {
          _lastLoadedLearnerId = currentId;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              context.read<CurriculumProvider>().loadCurriculumForLearner(currentId);
            }
          });
        }

        return const MainShellScreen();
      },
    );
  }
}
