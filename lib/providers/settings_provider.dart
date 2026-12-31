import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/state_rules.dart';

class SettingsProvider with ChangeNotifier {
  SharedPreferences? _prefs;

  // Default night time is 8:00 PM (20:00) to 6:00 AM (06:00)
  TimeOfDay _nightTimeStart = const TimeOfDay(hour: 20, minute: 0);
  TimeOfDay _nightTimeEnd = const TimeOfDay(hour: 6, minute: 0);
  
  static const Set<String> supportedLocaleCodes = {'en', 'es', 'pt', 'fr'};

  String _activeStateCode = 'MA';
  int? _customTotalHours;
  int? _customNightHours;
  bool _isOfflineMode = false;
  String? _localeCode; // null = system default, 'en', 'es', 'pt', 'fr'

  TimeOfDay get nightTimeStart => _nightTimeStart;
  TimeOfDay get nightTimeEnd => _nightTimeEnd;
  String get activeStateCode => _activeStateCode;
  bool get isOfflineMode => _isOfflineMode;
  String? get localeCode => _localeCode;
  Locale? get localeOverride =>
      _localeCode != null ? Locale(_localeCode!) : null;
  
  StateRules get activeStateRules {
    final baseRules = supportedStates[_activeStateCode] ?? supportedStates['MA']!;
    return StateRules(
      stateCode: baseRules.stateCode,
      stateName: baseRules.stateName,
      totalHoursRequired: _customTotalHours ?? baseRules.totalHoursRequired,
      nightHoursRequired: _customNightHours ?? baseRules.nightHoursRequired,
      hasWeatherRequirement: baseRules.hasWeatherRequirement,
      requiresParentCourse: baseRules.requiresParentCourse,
      requiresPerDriveInitials: baseRules.requiresPerDriveInitials,
      notes: baseRules.notes,
    );
  }

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _prefs = await SharedPreferences.getInstance();
    
    final startHour = _prefs?.getInt('nightTimeStartHour');
    final startMinute = _prefs?.getInt('nightTimeStartMinute');
    final endHour = _prefs?.getInt('nightTimeEndHour');
    final endMinute = _prefs?.getInt('nightTimeEndMinute');
    final savedStateCode = _prefs?.getString('activeStateCode');
    final savedTotalHours = _prefs?.getInt('customTotalHours');
    final savedNightHours = _prefs?.getInt('customNightHours');
    final savedOfflineMode = _prefs?.getBool('isOfflineMode');
    final savedLocaleCode = _prefs?.getString('localeCode');

    if (savedStateCode != null && supportedStates.containsKey(savedStateCode)) {
      _activeStateCode = savedStateCode;
    }
    if (savedTotalHours != null) _customTotalHours = savedTotalHours;
    if (savedNightHours != null) _customNightHours = savedNightHours;
    if (savedOfflineMode != null) _isOfflineMode = savedOfflineMode;
    if (savedLocaleCode != null &&
        supportedLocaleCodes.contains(savedLocaleCode)) {
      _localeCode = savedLocaleCode;
    }

    if (startHour != null && startMinute != null) {
      _nightTimeStart = TimeOfDay(hour: startHour, minute: startMinute);
    }
    if (endHour != null && endMinute != null) {
      _nightTimeEnd = TimeOfDay(hour: endHour, minute: endMinute);
    }
    
    notifyListeners();
  }

  Future<void> updateNightTimeStart(TimeOfDay newTime) async {
    _nightTimeStart = newTime;
    notifyListeners();
    if (_prefs != null) {
      await _prefs!.setInt('nightTimeStartHour', newTime.hour);
      await _prefs!.setInt('nightTimeStartMinute', newTime.minute);
    }
  }

  Future<void> updateNightTimeEnd(TimeOfDay newTime) async {
    _nightTimeEnd = newTime;
    notifyListeners();
    if (_prefs != null) {
      await _prefs!.setInt('nightTimeEndHour', newTime.hour);
      await _prefs!.setInt('nightTimeEndMinute', newTime.minute);
    }
  }

  Future<void> updateStateCode(String stateCode) async {
    if (supportedStates.containsKey(stateCode)) {
      _activeStateCode = stateCode;
      
      // Reset custom hours to the new state's defaults
      _customTotalHours = null;
      _customNightHours = null;
      
      notifyListeners();
      if (_prefs != null) {
        await _prefs!.setString('activeStateCode', stateCode);
        await _prefs!.remove('customTotalHours');
        await _prefs!.remove('customNightHours');
      }
    }
  }

  Future<void> updateTargetHours(int total, int night) async {
    _customTotalHours = total;
    _customNightHours = night;
    notifyListeners();
    if (_prefs != null) {
      await _prefs!.setInt('customTotalHours', total);
      await _prefs!.setInt('customNightHours', night);
    }
  }

  Future<void> setOfflineMode(bool offline) async {
    _isOfflineMode = offline;
    notifyListeners();
    if (_prefs != null) {
      await _prefs!.setBool('isOfflineMode', offline);
    }
  }

  Future<void> updateLocaleCode(String? code) async {
    final normalized =
        (code != null && supportedLocaleCodes.contains(code)) ? code : null;
    _localeCode = normalized;
    notifyListeners();
    if (_prefs != null) {
      if (normalized == null) {
        await _prefs!.remove('localeCode');
      } else {
        await _prefs!.setString('localeCode', normalized);
      }
    }
  }
}
