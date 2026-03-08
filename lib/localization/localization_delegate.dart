import 'package:flutter/material.dart';
import 'app_localizations.dart';

/// Flutter [LocalizationsDelegate] for [AppLocalizations].
///
/// Register this in [MaterialApp.localizationsDelegates].
class AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  static const List<Locale> _supportedLocales = [
    Locale('en'),
    Locale('vi'),
    Locale('my'),
    Locale('th'),
    Locale('ms'),
  ];

  @override
  bool isSupported(Locale locale) =>
      _supportedLocales.any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  /// Return true so that the delegate re-loads when the locale changes.
  @override
  bool shouldReload(AppLocalizationsDelegate old) => true;
}
