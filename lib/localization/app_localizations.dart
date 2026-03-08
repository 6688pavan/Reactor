import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Loads translations from `assets/locales/<languageCode>.json` and
/// provides lookups via [translate]. Falls back to the key itself if
/// a translation is missing, so the app never crashes on unknown keys.
class AppLocalizations {
  final Locale locale;
  Map<String, String> _strings = {};

  AppLocalizations(this.locale);

  // ─── Static current instance ─────────────────────────────────────────────
  // Populated by [AppLocalizationsDelegate.load] so that code without a
  // BuildContext (e.g. LanguageService.tr) can still resolve translations.
  static AppLocalizations? _current;
  static AppLocalizations? get current => _current;

  // ─── Standard Flutter accessor ───────────────────────────────────────────
  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  // ─── Load JSON from assets ───────────────────────────────────────────────
  Future<void> load() async {
    final code = locale.languageCode;
    try {
      final jsonString =
          await rootBundle.loadString('assets/locales/$code.json');
      final Map<String, dynamic> decoded = json.decode(jsonString);
      _strings = decoded.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      // If the file is missing, fall back to an empty map so we degrade
      // gracefully by returning the key itself.
      _strings = {};
    }
    _current = this;
  }

  // ─── Translate ───────────────────────────────────────────────────────────
  /// Returns the localised string for [key].
  /// If the key does not exist the key itself is returned (no crash).
  String translate(String key) => _strings[key] ?? key;
}
