import 'package:flutter/material.dart';
import '../services/language_service.dart';

class SettingsView extends StatefulWidget {
  /// Optional: current role string ('citizen' or 'reactor').
  /// When provided, the dev role-switch button is shown.
  final String? currentRole;
  final VoidCallback? onSwitchRole;

  const SettingsView({Key? key, this.currentRole, this.onSwitchRole}) : super(key: key);

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final LanguageService _languageService = LanguageService();

  @override
  Widget build(BuildContext context) {
    final otherRole = widget.currentRole == 'reactor' ? 'Citizen' : 'Reactor';

    return Scaffold(
      appBar: AppBar(
        title: Text(_languageService.tr('settings')),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        children: [
          // ── User Profile ──────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.grey[100],
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.person, size: 35, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_languageService.tr('profile'),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 4),
                    const Text('User ID: 12345', style: TextStyle(color: Colors.grey)),
                    if (widget.currentRole != null)
                      Text('Mode: ${widget.currentRole![0].toUpperCase()}${widget.currentRole!.substring(1)}',
                          style: TextStyle(color: Colors.blue.shade700, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ── Language Settings ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_languageService.tr('language'),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
                const SizedBox(height: 10),
                _langTile('en', 'English'),
                _langTile('vi', 'Tiếng Việt (Vietnamese)'),
                _langTile('my', 'မြန်မာ (Burmese)'),
                _langTile('th', 'ไทย (Thai)'),
                _langTile('ms', 'Melayu (Malaysian)'),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ── DEV: Role Switch ──────────────────────────────────────────────
          if (widget.onSwitchRole != null) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Icon(Icons.bug_report, color: Colors.orange, size: 18),
                    const SizedBox(width: 6),
                    Text('Dev Testing', style: TextStyle(fontSize: 13, color: Colors.orange.shade700, fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.swap_horiz),
                      label: Text('Switch to $otherRole View'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade600,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // close settings first
                        widget.onSwitchRole!();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  ListTile _langTile(String code, String label) {
    final selected = _languageService.currentLocale.value.languageCode == code;
    return ListTile(
      leading: const Icon(Icons.language),
      title: Text(label),
      trailing: selected ? const Icon(Icons.check, color: Colors.blue) : null,
      onTap: () => _updateLanguage(code),
    );
  }

  void _updateLanguage(String code) {
    setState(() {
      _languageService.changeLanguage(code);
    });
  }
}
