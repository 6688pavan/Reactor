import 'package:flutter/material.dart';
import '../widgets/mission_card.dart';
import '../widgets/victim_card.dart';
import '../models/mission.dart';
import '../models/victim.dart';
import '../models/victim.dart';
import 'citizen/citizen_nav.dart';
import 'settings_view.dart';
import '../services/language_service.dart';

class HomeView extends StatefulWidget {
  final VoidCallback? onSwitchRole;
  const HomeView({Key? key, this.onSwitchRole}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String status = 'active'; // active, busy, offline

  @override
  Widget build(BuildContext context) {
    final List<Mission> activeMissions = [
      Mission(id: 1, victimName: 'Sarah Johnson', needType: 'Medical', urgency: 'high', distance: '0.5 km', status: 'assigned', time: '5 min ago'),
      Mission(id: 2, victimName: 'Michael Chen', needType: 'Food', urgency: 'medium', distance: '1.2 km', status: 'en-route', time: '12 min ago'),
    ];
    final List<Victim> nearbyVictims = [
      Victim(id: 3, name: 'Emma Williams', needType: 'Shelter', urgency: 'high', distance: '0.8 km', time: '2 min ago', address: '', mediaUrls: []),
      Victim(id: 4, name: 'David Brown', needType: 'Water', urgency: 'medium', distance: '1.5 km', time: '8 min ago', address: '', mediaUrls: []),
      Victim(id: 5, name: 'Lisa Anderson', needType: 'Clothes', urgency: 'low', distance: '2.1 km', time: '15 min ago', address: '', mediaUrls: []),
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
                ),
                padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Reactor Alex', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                        IconButton(
                          icon: const Icon(Icons.settings, color: Colors.white),
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsView(currentRole: 'reactor', onSwitchRole: widget.onSwitchRole))),
                        ),
                      ],
                    ),
                    Text(LanguageService().tr('welcome_back'), style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 20),
                    
                    // 3-Way Status Toggle
                    Container(
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        children: [
                          _statusBtn(LanguageService().tr('status_active'), 'active', Colors.green),
                          _statusBtn(LanguageService().tr('status_busy'), 'busy', Colors.orange),
                          _statusBtn(LanguageService().tr('status_offline'), 'offline', Colors.grey),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              
              // Victim Mode Toggle (always starts Safe)
               Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                             // Already safe, maybe show snackbar
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [BoxShadow(color: Colors.green.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 2))],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check_circle, color: Colors.white, size: 20),
                                SizedBox(width: 8),
                                Text(LanguageService().tr('i_am_safe'), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            // Show Confirmation Dialog
                            showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: Text(LanguageService().tr('confirm_sos')),
                                content: Text(LanguageService().tr('confirm_sos_msg')),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx),
                                    child: Text(LanguageService().tr('cancel')),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                                    onPressed: () {
                                      Navigator.pop(ctx); // Close dialog
                                      // Navigate to Citizen Flow + SOS
                                      Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(
                                          builder: (_) => const CitizenNavBar(showSosOnInit: true)
                                        )
                                      );
                                    },
                                    child: Text(LanguageService().tr('yes_help')),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.sos, color: Colors.grey, size: 20),
                                SizedBox(width: 8),
                                Text(LanguageService().tr('i_need_help'), style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Active Missions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(LanguageService().tr('active_missions'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        Chip(label: Text("${activeMissions.length}", style: const TextStyle(color: Colors.white)), backgroundColor: Colors.blue),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ...activeMissions.map((m) => InkWell(
                      onTap: () => _showMissionDetails(context, m),
                      child: MissionCard(mission: m)
                    )),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Nearby Victims
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(LanguageService().tr('nearby_victims'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        TextButton(onPressed: () {}, child: Text(LanguageService().tr('view_all'))),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ...nearbyVictims.map((v) => InkWell(
                      onTap: () => _showVictimDetails(context, v),
                      child: VictimCard(victim: v)
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusBtn(String label, String value, Color color) {
    bool isSelected = status == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => status = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          alignment: Alignment.center,
          child: Text(
            label, 
            style: TextStyle(
              color: isSelected ? color : Colors.white70,
              fontWeight: FontWeight.bold
            )
          ),
        ),
      ),
    );
  }

  void _showMissionDetails(BuildContext context, Mission m) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(24),
          child: ListView(
            controller: controller,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.assignment, color: Colors.blue, size: 30),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${LanguageService().tr('mission_num')}${m.id}", style: const TextStyle(color: Colors.grey)),
                        Text(m.needType, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: m.urgency == 'high' ? Colors.red.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(m.urgency.toUpperCase(), style: TextStyle(
                      color: m.urgency == 'high' ? Colors.red : Colors.orange, fontWeight: FontWeight.bold, fontSize: 12
                    )),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _detailRow(Icons.person, LanguageService().tr('victim_name'), m.victimName),
              _detailRow(Icons.location_on, LanguageService().tr('distance'), m.distance),
              _detailRow(Icons.access_time, LanguageService().tr('time_reported'), m.time),
              _detailRow(Icons.info_outline, LanguageService().tr('status'), m.status),
              const SizedBox(height: 24),
              Text(LanguageService().tr('description'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Text(LanguageService().tr('description_msg'), style: const TextStyle(color: Colors.black87, height: 1.5)),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.close),
                      label: Text(LanguageService().tr('decline')),
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.directions),
                      label: Text(LanguageService().tr('navigate')),
                      onPressed: () {
                         Navigator.pop(context);
                         // Placeholder for navigation
                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Starting navigation...")));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, 
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14)
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
               SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.check_circle),
                  label: Text(LanguageService().tr('mark_complete')),
                  onPressed: () {
                     Navigator.pop(context);
                     // Placeholder for completion
                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(LanguageService().tr('mission_completed'))));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, 
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14)
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showVictimDetails(BuildContext context, Victim v) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(24),
          child: ListView(
            controller: controller,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey[200],
                    child: Text(v.name.substring(0,1), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(v.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                        Text("${LanguageService().tr('needs')} ${v.needType}", style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                   Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: v.urgency == 'high' ? Colors.red.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(v.urgency.toUpperCase(), style: TextStyle(
                      color: v.urgency == 'high' ? Colors.red : Colors.orange, fontWeight: FontWeight.bold, fontSize: 12
                    )),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _detailRow(Icons.location_on, LanguageService().tr('location'), "${v.distance} away"),
              _detailRow(Icons.access_time, LanguageService().tr('reported'), v.time),
              if (v.address.isNotEmpty) _detailRow(Icons.map, LanguageService().tr('address'), v.address),
              const SizedBox(height: 24),
              Text(LanguageService().tr('media_evidence'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              // Placeholder for media
              Container(
                height: 100,
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                alignment: Alignment.center,
                child: Text(LanguageService().tr('no_media'), style: const TextStyle(color: Colors.grey)),
              ),
              const SizedBox(height: 30),
               SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.handshake),
                  label: Text(LanguageService().tr('accept_assist')),
                  onPressed: () {
                     Navigator.pop(context);
                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${LanguageService().tr('help_accepted')} ${v.name}")));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple, 
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14)
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Text("$label: ", style: TextStyle(color: Colors.grey[600])),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }
}
