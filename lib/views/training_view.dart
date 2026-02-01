import 'package:flutter/material.dart';
import '../widgets/training_module_card.dart';
import '../widgets/certification_card.dart';
import '../widgets/achievement_badge.dart';

class TrainingView extends StatefulWidget {
  const TrainingView({Key? key}) : super(key: key);
  @override
  State<TrainingView> createState() => _TrainingViewState();
}

class _TrainingViewState extends State<TrainingView> {
  @override
  Widget build(BuildContext context) {
    final modules = [
      {
        'id': 1,
        'title': 'Advanced Rescue Communication',
        'description': 'Learn effective communication strategies during emergency response',
        'duration': '25 min',
        'progress': 100,
        'status': 'completed',
        'points': 50,
        'lessons': 5,
      },
      {
        'id': 2,
        'title': 'Emergency Triage',
        'description': 'Master the art of prioritizing victims based on severity',
        'duration': '30 min',
        'progress': 60,
        'status': 'in-progress',
        'points': 75,
        'lessons': 6,
      },
      {
        'id': 3,
        'title': 'Flood Logistics & Safety',
        'description': 'Navigate flood zones safely and efficiently',
        'duration': '20 min',
        'progress': 0,
        'status': 'locked',
        'points': 60,
        'lessons': 4,
      },
    ];
    final certs = [
      {
        'name': 'CSR Level 1 Reactor',
        'issuer': 'Reactor Academy',
        'status': 'earned',
        'date': 'Oct 15, 2025',
      },
      {
        'name': 'Emergency Coordinator',
        'issuer': 'Reactor Academy',
        'status': 'in-progress',
        'progress': 65,
      },
      {
        'name': 'Master Reactor',
        'issuer': 'Reactor Academy',
        'status': 'locked',
      },
    ];
    final badges = [
      {'icon': '🚀', 'name': 'Quick Start', 'color': Colors.blue.shade100},
      {'icon': '🤝', 'name': 'Team Player', 'color': Colors.green.shade100},
      {'icon': '⭐', 'name': 'Dedicated', 'color': Colors.purple.shade100},
      {'icon': '🏆', 'name': 'Hero', 'color': Colors.yellow.shade100},
    ];
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            // Header section
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Training Center', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                  const SizedBox(height: 4),
                  const Text('Enhance your skills', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        width: 46, height: 46,
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Icon(Icons.school, color: Colors.white, size: 27),
                      ),
                      const SizedBox(width: 11),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Level 5 Reactor', style: TextStyle(color: Colors.white)),
                          Text('325 / 500 XP', style: TextStyle(color: Colors.white70, fontSize: 13)),
                        ],
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: const [
                          Text('Next Level', style: TextStyle(color: Colors.white70, fontSize: 11)),
                          Text('175 XP', style: TextStyle(color: Colors.white, fontSize: 15)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: 325/500,
                      minHeight: 7,
                      color: Colors.yellow,
                      backgroundColor: Colors.white24,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            // Stats row
            Row(
              children: const [
                _StatCard(label: 'Badges', value: '8', color: Colors.amber, icon: Icons.emoji_events),
                SizedBox(width: 10),
                _StatCard(label: 'Completed', value: '12', color: Colors.green, icon: Icons.check_circle),
                SizedBox(width: 10),
                _StatCard(label: 'Score', value: '87%', color: Colors.blue, icon: Icons.trending_up),
              ],
            ),
            const SizedBox(height: 25),
            // Training Modules
            const Text('Training Modules', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...modules.map((m)=> TrainingModuleCard(module: m, onTap: (){})),
            const SizedBox(height: 16),
            // Certifications
            const Text('Certifications', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...certs.map((c)=> CertificationCard(cert: c)),
            const SizedBox(height: 18),
            // Badges
            const Text('Recent Badges', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                for (final badge in badges)
                  Expanded(child: AchievementBadge(
                    icon: badge['icon'] as String,
                    name: badge['name'] as String,
                    color: badge['color'] as Color,
                  )),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  const _StatCard({required this.label, required this.value, required this.color, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.15),
        child: Padding(
          padding: const EdgeInsets.only(top:13, bottom:13),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 3),
              Text(label, style: TextStyle(color: color, fontSize:12)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
