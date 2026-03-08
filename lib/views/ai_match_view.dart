import 'package:flutter/material.dart';
import '../widgets/performance_stat_card.dart';
import '../widgets/info_box.dart';
import '../widgets/ai_match_card.dart';
import '../services/language_service.dart';

class AIMatchView extends StatefulWidget {
  const AIMatchView({Key? key}) : super(key: key);
  @override
  State<AIMatchView> createState() => _AIMatchViewState();
}

class _AIMatchViewState extends State<AIMatchView> {
  void _onLocaleChange() => setState(() {});

  @override
  void initState() {
    super.initState();
    LanguageService().currentLocale.addListener(_onLocaleChange);
  }

  @override
  void dispose() {
    LanguageService().currentLocale.removeListener(_onLocaleChange);
    super.dispose();
  }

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
                  Text(LanguageService().tr('ai_match'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                  const SizedBox(height: 4),
                  Text(LanguageService().tr('smart_pairing'), style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      PerformanceStatCard(label: LanguageService().tr('ai_accuracy'), value: '96%', color: Colors.amber, icon: Icons.bolt),
                      const SizedBox(width: 10),
                      PerformanceStatCard(label: LanguageService().tr('success_rate'), value: '94%', color: Colors.green, icon: Icons.trending_up),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            // How it Works Info Box
            InfoBox(
              title: LanguageService().tr('how_ai_works'),
              icon: Icons.track_changes,
              color: Colors.purple,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 2),
                  _BulletPoint(LanguageService().tr('ai_works_1')),
                  _BulletPoint(LanguageService().tr('ai_works_2')),
                  _BulletPoint(LanguageService().tr('ai_works_3')),
                ],
              ),
            ),
            const SizedBox(height: 22),
            // Top Matches title and list
            Text(LanguageService().tr('top_matches'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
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
                    Text(LanguageService().tr('your_performance'), style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Column(children: [
                            Text(LanguageService().tr('successful_matches')),
                            const SizedBox(height: 2),
                            LinearProgressIndicator(value: 1.0, color: Colors.blue),
                            const SizedBox(height: 2),
                            Text('${performance['totalMatches']}/32'),
                          ]),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(children: [
                            Text(LanguageService().tr('avg_response_time')),
                            const SizedBox(height:2),
                            LinearProgressIndicator(value: 0.75, color: Colors.green),
                            const SizedBox(height:2),
                            Text('${performance['avgResponseTime']}'),
                          ]),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(children: [
                            Text(LanguageService().tr('match_accuracy')),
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
              title: LanguageService().tr('pro_tip'),
              icon: Icons.lightbulb,
              color: Colors.blue,
              child: Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text(LanguageService().tr('pro_tip_msg'), style: const TextStyle(fontSize: 13)),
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
