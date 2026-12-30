import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../l10n/l10n_ext.dart';
import '../services/app_lifecycle_service.dart';
import 'home_screen.dart';
import 'drive_log_list_screen.dart';
import 'curriculum_hub_screen.dart';
import 'settings_screen.dart';

class MainShellScreen extends StatefulWidget {
  final int initialTabIndex;

  const MainShellScreen({super.key, this.initialTabIndex = 0});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  late int _selectedIndex;
  late final Set<int> _mountedTabs;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialTabIndex;
    _mountedTabs = {widget.initialTabIndex};
  }

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
      _mountedTabs.add(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _mountedTabs.contains(0)
          ? HomeScreen(onSwitchTab: _selectTab)
          : const SizedBox.shrink(),
      _mountedTabs.contains(1)
          ? const DriveLogListScreen(embeddedInTab: true)
          : const SizedBox.shrink(),
      _mountedTabs.contains(2)
          ? const CurriculumHubScreen(embeddedInTab: true)
          : const SizedBox.shrink(),
      _mountedTabs.contains(3)
          ? const SettingsScreen(embeddedInTab: true)
          : const SizedBox.shrink(),
    ];

    final isAndroid = defaultTargetPlatform == TargetPlatform.android;
    return PopScope(
      canPop: _selectedIndex == 0 && !isAndroid,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_selectedIndex != 0) {
          _selectTab(0);
        } else if (isAndroid) {
          AppLifecycleService.moveToBackground();
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: screens,
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: Color(0xFF2B323E), width: 1),
            ),
          ),
          child: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _selectTab,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.speed_outlined),
                selectedIcon: const Icon(Icons.speed),
                label: context.l10n.navDashboard,
              ),
              NavigationDestination(
                icon: const Icon(Icons.receipt_long_outlined),
                selectedIcon: const Icon(Icons.receipt_long),
                label: context.l10n.navLogbook,
              ),
              NavigationDestination(
                icon: const Icon(Icons.school_outlined),
                selectedIcon: const Icon(Icons.school),
                label: context.l10n.navCoach,
              ),
              NavigationDestination(
                icon: const Icon(Icons.settings_outlined),
                selectedIcon: const Icon(Icons.settings),
                label: context.l10n.navSettings,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
