import 'package:flutter/material.dart';
import '../localization/app_localizations.dart';

/// Shorthand helper for translating a [key] in the current locale.
///
/// Usage inside any widget:
/// ```dart
/// Text(t(context, 'login'))
/// ```
///
/// If the key is not found, the key itself is returned so the UI
/// degrades gracefully instead of crashing.
String t(BuildContext context, String key) {
  return AppLocalizations.of(context)?.translate(key) ?? key;
}
