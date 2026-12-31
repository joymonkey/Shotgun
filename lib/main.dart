import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'l10n/app_localizations.dart';
import 'theme/app_theme.dart';
import 'providers/drive_hours_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/active_drive_provider.dart';
import 'providers/curriculum_provider.dart';
import 'screens/active_drive_screen.dart';
import 'screens/main_shell_screen.dart';
import 'screens/onboarding_screen.dart';
import 'services/active_drive_notification_service.dart';
import 'widgets/shotgun_intro_splash.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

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
            navigatorKey: _rootNavigatorKey,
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
  bool _checkedPendingNotificationLaunch = false;

  @override
  void initState() {
    super.initState();
    ActiveDriveNotificationService.setOnNotificationTap(
      _handleOpenActiveDriveFromNotification,
    );
  }

  @override
  void dispose() {
    ActiveDriveNotificationService.setOnNotificationTap(null);
    super.dispose();
  }

  Future<void> _handleOpenActiveDriveFromNotification() async {
    if (!mounted) return;
    final activeDrive = context.read<ActiveDriveProvider>();
    final driveHours = context.read<DriveHoursProvider>();
    final learner = driveHours.currentLearner;
    if (!activeDrive.isTracking ||
        learner == null ||
        ActiveDriveNotificationService.isSessionScreenVisible) {
      return;
    }

    final navigator = _rootNavigatorKey.currentState;
    if (navigator == null) return;

    await navigator.push(
      MaterialPageRoute(builder: (_) => const ActiveDriveScreen()),
    );
    if (mounted) {
      await driveHours.loadLearnerAndLogs(learner.learnerId);
    }
  }

  void _syncActiveDriveNotification(
    BuildContext context,
    ActiveDriveProvider activeDrive,
  ) {
    if (!activeDrive.isRestored) return;
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return;

    final appName = AppConfig.appName;
    ActiveDriveNotificationService.syncState(
      isTracking: activeDrive.isTracking,
      isPaused: activeDrive.isPaused,
      effectiveStartEpochMs: activeDrive.effectiveStartEpochMs,
      channelName: l10n.activeDriveNotifChannelName,
      channelDescription: l10n.activeDriveNotifChannelDesc,
      runningTitle: l10n.activeDriveNotifRunningTitle,
      runningBody: l10n.activeDriveNotifRunningBody(appName),
      pausedTitle: l10n.activeDriveNotifPausedTitle,
      pausedBody: l10n.activeDriveNotifPausedBody(
        activeDrive.formattedTime,
        appName,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<DriveHoursProvider, ActiveDriveProvider>(
      builder: (context, provider, activeDrive, _) {
        final isReady = provider.isLoaded && activeDrive.isRestored;

        _syncActiveDriveNotification(context, activeDrive);

        if (isReady && !_checkedInitialActiveDrive) {
          _checkedInitialActiveDrive = true;
          if (activeDrive.isTracking) {
            _introDismissed = true;
          }
        }

        if (isReady && !_checkedPendingNotificationLaunch) {
          _checkedPendingNotificationLaunch = true;
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            final shouldOpen = await ActiveDriveNotificationService
                .consumePendingOpenActiveDrive();
            if (shouldOpen && mounted) {
              await _handleOpenActiveDriveFromNotification();
            }
          });
        }

        final Widget content;
        if (!isReady) {
          content = const ColoredBox(color: AppTheme.asphaltDeep);
        } else if (provider.currentLearner == null) {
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
                isReady: isReady,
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
