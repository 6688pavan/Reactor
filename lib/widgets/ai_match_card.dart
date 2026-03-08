import 'package:flutter/material.dart';
import '../services/language_service.dart';

class AIMatchCard extends StatefulWidget {
  final Map<String, dynamic> match;
  const AIMatchCard({Key? key, required this.match}) : super(key: key);
  @override
  State<AIMatchCard> createState() => _AIMatchCardState();
}

class _AIMatchCardState extends State<AIMatchCard> {
  bool _expanded = false;

  String _t(String key) => LanguageService().tr(key);

  Color getMatchColor(int score) {
    if (score >= 90) return Colors.green.shade600;
    if (score >= 75) return Colors.orange.shade700;
    return Colors.orange.shade600;
  }

  Color getMatchBgColor(int score) {
    if (score >= 90) return Colors.green.shade50;
    if (score >= 75) return Colors.yellow.shade100;
    return Colors.orange.shade50;
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.match;
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      color: getMatchBgColor(m['matchScore']),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header (name, badge, stats)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(m['victimName'],
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                overflow: TextOverflow.ellipsis),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: m['urgency'] == 'high'
                                      ? Colors.red.shade300
                                      : Colors.orange.shade300),
                              borderRadius: BorderRadius.circular(4)),
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            child: Text(m['needType'],
                                style: TextStyle(
                                    fontSize: 11,
                                    color: m['urgency'] == 'high'
                                        ? Colors.red.shade700
                                        : Colors.orange.shade700)),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 13, color: Colors.blueGrey[400]),
                          const SizedBox(width: 3),
                          Text(m['distance'], style: const TextStyle(fontSize: 12)),
                          const SizedBox(width: 10),
                          Icon(Icons.access_time, size: 13, color: Colors.blueGrey[400]),
                          const SizedBox(width: 3),
                          Text(m['time'], style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: getMatchBgColor(m['matchScore']),
                          borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                      child: Text('${m['matchScore']}%',
                          style: TextStyle(color: getMatchColor(m['matchScore']), fontSize: 13)),
                    ),
                    Text(_t('match'),
                        style: const TextStyle(fontSize: 11))
                  ],
                )
              ],
            ),
            const SizedBox(height: 10),
            // Confidence progress
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_t('match_confidence'), style: const TextStyle(fontSize: 12)),
                Text("${m['matchScore']}%", style: const TextStyle(fontSize: 12)),
              ],
            ),
            SizedBox(
              height: 7,
              child: LinearProgressIndicator(
                value: m['matchScore'] / 100.0,
                backgroundColor: Colors.grey[200],
                color: getMatchColor(m['matchScore']),
              ),
            ),
            const SizedBox(height: 7),
            // Expand/collapse for reasons
            AnimatedCrossFade(
              crossFadeState: _expanded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              duration: const Duration(milliseconds: 200),
              firstChild: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Divider(),
                  Text(_t('why_this_match'),
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  ...List.generate(
                      m['reasons'].length,
                      (i) => Row(children: [
                            const Icon(Icons.check_circle, size: 17, color: Colors.green),
                            const SizedBox(width: 7),
                            Flexible(
                                child: Text(m['reasons'][i],
                                    style: const TextStyle(fontSize: 13))),
                          ])),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Text(_t('accept_match')),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          child: Text(_t('view_details')),
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => setState(() => _expanded = false),
                    child: Text(_t('hide_details')),
                  ),
                ],
              ),
              secondChild: ElevatedButton(
                onPressed: () => setState(() => _expanded = true),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide(color: getMatchColor(m['matchScore']))),
                child: Text(_t('view_match_details'),
                    style: TextStyle(color: getMatchColor(m['matchScore']))),
              ),
            )
          ],
        ),
      ),
    );
  }
}
