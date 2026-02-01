import 'package:flutter/material.dart';
import '../widgets/status_toggle.dart';
import '../widgets/stat_card.dart';
import '../widgets/mission_card.dart';
import '../widgets/victim_card.dart';
import '../widgets/quick_action_grid.dart';
import '../models/mission.dart';
import '../models/victim.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Colors.blue, Colors.purple]),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Reactor Dashboard', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                      SizedBox(height: 6),
                      Text('Welcome back, Alex', style: TextStyle(color: Colors.white60, fontSize: 15)),
                      SizedBox(height: 20),
                      StatusToggle(),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Stats row
                Row(
                  children: const [
                    StatCard(label: "Completed", value: "12", color: Colors.blue),
                    SizedBox(width: 8),
                    StatCard(label: "Active", value: "2", color: Colors.orange),
                    SizedBox(width: 8),
                    StatCard(label: "Rating", value: "87%", color: Colors.green),
                  ],
                ),
                const SizedBox(height: 20),
                // Active Missions
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Active Missions", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Chip(label: Text("${activeMissions.length}")),
                  ],
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: activeMissions.length,
                  itemBuilder: (ctx, i) => MissionCard(mission: activeMissions[i]),
                ),
                const SizedBox(height: 20),
                // Nearby Victims
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Nearby Victims", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    TextButton(onPressed: () {}, child: const Text("View All")),
                  ],
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: nearbyVictims.length,
                  itemBuilder: (ctx, i) => VictimCard(victim: nearbyVictims[i]),
                ),
                const SizedBox(height: 20),
                // Quick Actions
                SizedBox(
                  height: 220,
                  child: QuickActionGrid(
                    onAction: (i) {
                      // TODO: Implement navigation to target view
                    },
                  ),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
