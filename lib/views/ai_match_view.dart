import 'package:flutter/material.dart';
import '../widgets/performance_stat_card.dart';
import '../widgets/info_box.dart';
import '../widgets/ai_match_card.dart';

class AIMatchView extends StatelessWidget {
  const AIMatchView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final aiStats = {'accuracy': 96, 'successRate': 94};
    final performance = {
      'totalMatches': 32,
      'successRate': 94,
      'avgResponseTime': '12 min',
      'aiAccuracy': 96,
    };
    final matchList = [
      {
        'id': 1,
        'victimName': 'Sarah Johnson',
        'needType': 'Medical',
        'urgency': 'high',
        'distance': '0.5 km',
        'matchScore': 95,
        'reasons': [
          'Closest reactor with medical expertise',
          'Currently available',
          'High success rate in similar cases',
        ],
        'time': '2 min ago',
      },
      {
        'id': 2,
        'victimName': 'Michael Chen',
        'needType': 'Food',
        'urgency': 'medium',
        'distance': '1.2 km',
        'matchScore': 88,
        'reasons': [
          'On your usual route',
          'Food supplies available nearby',
          'Moderate priority, good fit',
        ],
        'time': '5 min ago',
      },
      {
        'id': 3,
        'victimName': 'Emma Williams',
        'needType': 'Shelter',
        'urgency': 'high',
        'distance': '0.8 km',
        'matchScore': 92,
        'reasons': [
          'Shelter expertise match',
          'Close to your current location',
          'High urgency case',
        ],
        'time': '8 min ago',
      },
    ];
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          children: [
            // Header with stats
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('AI Match', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                  const SizedBox(height: 4),
                  const Text('Smart victim-reactor pairing', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 18),
                  Row(
                    children: const [
                      PerformanceStatCard(label: 'AI Accuracy', value: '96%', color: Colors.amber, icon: Icons.bolt),
                      SizedBox(width: 10),
                      PerformanceStatCard(label: 'Success Rate', value: '94%', color: Colors.green, icon: Icons.trending_up),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            // How it Works Info Box
            InfoBox(
              title: 'How AI Matching Works',
              icon: Icons.track_changes,
              color: Colors.purple,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SizedBox(height: 2),
                  _BulletPoint('Analyzes your skills, location, and availability'),
                  _BulletPoint('Matches you with victims based on urgency and needs'),
                  _BulletPoint('Optimizes response time and resource allocation'),
                ],
              ),
            ),
            const SizedBox(height: 22),
            // Top Matches title and list
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Top Matches for You', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Chip(label: Row(mainAxisSize: MainAxisSize.min, children: const [Icon(Icons.bolt, size:15, color: Colors.amber), SizedBox(width:3), Text('AI Powered')]), backgroundColor: Colors.amber.shade50),
              ],
            ),
            const SizedBox(height: 7),
            ...matchList.map((m) => AIMatchCard(match: m)),
            const SizedBox(height: 18),
            // Performance Insights
            Card(
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Your AI Performance', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Column(children: [
                            const Text('Successful Matches'),
                            const SizedBox(height: 2),
                            LinearProgressIndicator(value: 1.0, color: Colors.blue),
                            const SizedBox(height: 2),
                            Text('${performance['totalMatches']}/32'),
                          ]),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(children: [
                            const Text('Avg Response Time'),
                            const SizedBox(height:2),
                            LinearProgressIndicator(value: 0.75, color: Colors.green),
                            const SizedBox(height:2),
                            Text('${performance['avgResponseTime']}'),
                          ]),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(children: [
                            const Text('Match Accuracy'),
                            const SizedBox(height:2),
                            LinearProgressIndicator(value: 0.96, color: Colors.purple),
                            const SizedBox(height:2),
                            Text('${performance['aiAccuracy']}%'),
                          ]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Pro Tip
            const SizedBox(height: 13),
            InfoBox(
              title: 'Pro Tip',
              icon: Icons.lightbulb,
              color: Colors.blue,
              child: const Padding(
                padding: EdgeInsets.only(top: 3),
                child: Text('Accepting AI matches quickly improves your accuracy score and helps more victims faster!', style: TextStyle(fontSize: 13)),
              ),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}

class _BulletPoint extends StatelessWidget {
  final String text;
  const _BulletPoint(this.text, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('• ', style: TextStyle(fontSize: 18, color: Colors.purple)),
      Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
    ],
  );
}
