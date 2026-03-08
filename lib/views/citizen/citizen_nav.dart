import 'package:flutter/material.dart';
import 'citizen_dashboard_view.dart';
import '../map_view.dart';
import 'citizen_alerts_view.dart';
import 'citizen_training_view.dart';
import 'citizen_community_view.dart';
import 'citizen_sos_chat_view.dart';
import '../../services/language_service.dart';

class CitizenNavBar extends StatefulWidget {
  final VoidCallback? onLogout;
  final VoidCallback? onSwitchRole;
  final bool showSosOnInit;
  const CitizenNavBar({Key? key, this.onLogout, this.onSwitchRole, this.showSosOnInit = false}) : super(key: key);
  @override
  State<CitizenNavBar> createState() => _CitizenNavBarState();
}

class _CitizenNavBarState extends State<CitizenNavBar> {
  int _currentIndex = 0;

  late List<Widget> _views;

  @override
  void initState() {
    super.initState();
    _views = [
      CitizenDashboardView(
        onNavigate: (index) => setState(() => _currentIndex = index),
        onSwitchRole: widget.onSwitchRole,
      ),
      const MapView(), // Map
      const CitizenAlertsView(), // Alerts
      const CitizenTrainingView(), // Training
      const CitizenCommunityView(), // Community
    ];
    
    if (widget.showSosOnInit) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Switch to Help mode visually in Dashboard if we could access it, but mainly open SOS Chat
        // Since dashboard state is internal, we just open SOS Chat overlay
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CitizenSOSChatView(), fullscreenDialog: true)
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _views[_currentIndex],

      // FAB removed as requested - SOS logic moved to Dashboard toggle
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(child: _navBtn(0, Icons.home,    LanguageService().tr('nav_home'),      Colors.blue)),
              Expanded(child: _navBtn(1, Icons.map,     LanguageService().tr('nav_map'),       Colors.grey)),
              Expanded(child: _navBtn(2, Icons.warning, LanguageService().tr('alerts'),        Colors.orange)),
              Expanded(child: _navBtn(3, Icons.school,  LanguageService().tr('nav_training'),  Colors.green)),
              Expanded(child: _navBtn(4, Icons.people,  LanguageService().tr('nav_community'), Colors.purple)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navBtn(int idx, IconData icon, String label, Color selColor) {
    final selected = _currentIndex == idx;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = idx),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: selected ? selColor : Colors.grey[500], size: 24),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(color: selected ? selColor : Colors.grey[500], fontSize: 9),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
