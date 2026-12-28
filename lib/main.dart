import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'l10n/app_localizations.dart';
import 'theme/app_theme.dart';
import 'providers/drive_hours_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/active_drive_provider.dart';
import 'providers/curriculum_provider.dart';
import 'screens/main_shell_screen.dart';
import 'screens/onboarding_screen.dart';
import 'widgets/shotgun_intro_splash.dart';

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
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: AppConfig.appName,
            onGenerateTitle: (context) =>
                AppLocalizations.of(context)?.appTitle(AppConfig.appName) ??
                AppConfig.appName,
            locale: settings.localeOverride,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            theme: AppTheme.darkTheme,
            home: const RootWrapper(),
            debugShowCheckedModeBanner: false,
          );
        },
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
  bool _introDismissed = false;
  bool _checkedInitialActiveDrive = false;

  @override
  Widget build(BuildContext context) {
    return Consumer2<DriveHoursProvider, ActiveDriveProvider>(
      builder: (context, provider, activeDrive, _) {
        if (!provider.isLoaded || !activeDrive.isRestored) {
          return const Scaffold(
            backgroundColor: AppTheme.asphaltDeep,
          );
        }

        if (!_checkedInitialActiveDrive) {
          _checkedInitialActiveDrive = true;
          if (activeDrive.isTracking) {
            _introDismissed = true;
          }
        }

        final Widget content;
        if (provider.currentLearner == null) {
          _lastLoadedLearnerId = null;
          content = const OnboardingScreen();
        } else {
          // Trigger curriculum load when learner changes
          final currentId = provider.currentLearner!.learnerId;
          if (_lastLoadedLearnerId != currentId) {
            _lastLoadedLearnerId = currentId;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                context
                    .read<CurriculumProvider>()
                    .loadCurriculumForLearner(currentId);
              }
            });
          }
          content = const MainShellScreen();
        }

        return Stack(
          children: [
            content,
            if (!_introDismissed)
              ShotgunIntroSplash(
                onFinished: () {
                  if (mounted) {
                    setState(() => _introDismissed = true);
                  }
                },
              ),
          ],
        );
      },
    );
  }
}
