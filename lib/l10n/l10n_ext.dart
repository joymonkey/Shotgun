import 'package:flutter/material.dart';
import 'app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  String get localeTag => Localizations.localeOf(this).toLanguageTag();

  Locale get activeLocale => Localizations.localeOf(this);
}
