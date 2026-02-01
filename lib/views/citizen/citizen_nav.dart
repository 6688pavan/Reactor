import 'package:flutter/material.dart';
import 'citizen_dashboard_view.dart';
import '../map_view.dart';
import 'citizen_alerts_view.dart';
import 'citizen_training_view.dart';
import 'citizen_community_view.dart';
import 'citizen_sos_chat_view.dart';

class CitizenNavBar extends StatefulWidget {
  final VoidCallback? onLogout;
  const CitizenNavBar({Key? key, this.onLogout}) : super(key: key);
  @override
  State<CitizenNavBar> createState() => _CitizenNavBarState();
}

class _CitizenNavBarState extends State<CitizenNavBar> {
  int _currentIndex = 0;

  final _views = [
    const CitizenDashboardView(),
    const MapView(), // Map - using responder map for both
    const CitizenAlertsView(), // Alerts
    const CitizenTrainingView(), // Training
    const CitizenCommunityView(), // Community
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _views[_currentIndex],
      floatingActionButton: FloatingActionButton(
        heroTag: "citizen_sos_fab",
        backgroundColor: Colors.red,
        child: const Icon(Icons.report_gmailerrorred, size: 32),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const CitizenSOSChatView(), fullscreenDialog: true)
          );
        },
        shape: const CircleBorder(),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navBtn(0, Icons.home, 'Home', Colors.blue),
              _navBtn(1, Icons.map, 'Map', Colors.grey),
              _navBtn(2, Icons.warning, 'Alerts', Colors.orange),
              _navBtn(3, Icons.school, 'Training', Colors.green),
              _navBtn(4, Icons.people, 'Community', Colors.purple),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navBtn(int idx, IconData icon, String label, Color selColor) {
    final selected = _currentIndex == idx;
    return IconButton(
      icon: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: selected ? selColor : Colors.grey[500], size: 28),
          Text(label, style: TextStyle(color: selected ? selColor : Colors.grey[500], fontSize: 10)),
        ],
      ),
      onPressed: () => setState(() => _currentIndex = idx),
      tooltip: label,
    );
  }
}
