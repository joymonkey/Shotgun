import 'package:flutter/material.dart';

import 'state_rules.dart';

class AppConfig {
  /// Default short name (ideal for launcher, compact UI, and tight spaces).
  static const String defaultShortName = 'Shotgun';

  /// Default full/long title (ideal for PDF exports, formal headers, and descriptions).
  static const String defaultFullName = 'Shotgun Learner Log';

  /// Publisher / developer identity and official docs URL.
  static const String publisherName = 'JoyMonkey Labs';
  static const String websiteUrl = 'https://shotgun.joymonkey.com';
  static const String privacyPolicyUrl =
      'https://shotgun.joymonkey.com/privacy.html';
  static const String supportEmail = 'joymonkey@gmail.com';
  static const String stateRulesLastVerified = 'Dec 2026';
  static const String appVersion = 'v261214beta';

  /// Backward-compatible alias for default short name.
  static const String defaultAppName = defaultShortName;

  /// Convenience getters for active configuration
  static String get shortName => activeConfig.customShortName ?? defaultShortName;
  static String get fullName => activeConfig.customFullName ?? defaultFullName;

  /// Default appName accessor (points to shortName)
  static String get appName => shortName;

  final StateRules stateRules;
  final Color primaryBrandColor;
  final Color secondaryBrandColor;
  final String? customShortName;
  final String? customFullName;

  const AppConfig({
    required this.stateRules,
    required this.primaryBrandColor,
    required this.secondaryBrandColor,
    this.customShortName,
    this.customFullName,
  });

  String get effectiveShortName => customShortName ?? defaultShortName;
  String get effectiveFullName => customFullName ?? defaultFullName;
  String get effectiveAppName => effectiveShortName;
}

const massachusettsConfig = AppConfig(
  stateRules: maRules,
  primaryBrandColor: Color(0xFF4A90E2), // Example MA blue
  secondaryBrandColor: Color(0xFFF39C12), // Example MA gold/yellow
  customShortName: AppConfig.defaultShortName,
  customFullName: AppConfig.defaultFullName,
);

// We use a global getter for the active config for now.
// In a real app, you might inject this via Provider or get_it.
AppConfig get activeConfig => massachusettsConfig;

