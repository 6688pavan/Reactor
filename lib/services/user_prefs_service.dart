import 'package:shared_preferences/shared_preferences.dart';

/// Persists user session data across app restarts.
/// Stores: selected language code, user role, and username.
class UserPrefsService {
  static const _keyLang     = 'pref_lang';
  static const _keyRole     = 'pref_role';
  static const _keyUsername = 'pref_username';

  static final UserPrefsService _i = UserPrefsService._();
  factory UserPrefsService() => _i;
  UserPrefsService._();

  // ── Language ─────────────────────────────────────────────────────────────

  Future<void> saveLanguage(String code) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_keyLang, code);
  }

  Future<String> loadLanguage() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_keyLang) ?? 'en';
  }

  // ── User session ─────────────────────────────────────────────────────────

  Future<void> saveSession({required String role, required String username}) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_keyRole, role);
    await p.setString(_keyUsername, username);
  }

  Future<Map<String, String?>> loadSession() async {
    final p = await SharedPreferences.getInstance();
    return {
      'role':     p.getString(_keyRole),
      'username': p.getString(_keyUsername),
    };
  }

  Future<void> clearSession() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_keyRole);
    await p.remove(_keyUsername);
  }
}
