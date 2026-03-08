import 'package:flutter/material.dart';
import 'user_prefs_service.dart';
import '../localization/app_localizations.dart';

/// Singleton that owns the current locale and handles language switching.
///
/// When [changeLanguage] is called the new language is persisted to
/// SharedPreferences and then the full widget tree is rebuilt via
/// [_restartCallback], giving every string (including quiz questions) a chance
/// to re-evaluate under the new locale without requiring the user to log in
/// again.
class LanguageService {
  static final LanguageService _instance = LanguageService._internal();
  factory LanguageService() => _instance;
  LanguageService._internal();

  /// Currently active locale.
  final ValueNotifier<Locale> currentLocale = ValueNotifier(const Locale('en'));

  /// Callback registered by the RestartWidget in main.dart.
  /// Called after the locale is saved so the widget tree fully restarts.
  VoidCallback? _restartCallback;

  void registerRestartCallback(VoidCallback cb) => _restartCallback = cb;

  /// Initialises the locale from persisted preferences (called at startup).
  Future<void> loadSavedLocale() async {
    final code = await UserPrefsService().loadLanguage();
    currentLocale.value = Locale(code);
  }

  /// Switches language, persists the choice, then triggers a full app restart
  /// so every hardcoded string (quiz questions, alert content, etc.) reloads.
  Future<void> changeLanguage(String code) async {
    await UserPrefsService().saveLanguage(code);
    currentLocale.value = Locale(code);
    _restartCallback?.call();
  }

  /// Context-free translation shorthand. Returns [key] if no translation found.
  String tr(String key) =>
      AppLocalizations.current?.translate(key) ?? key;
}
