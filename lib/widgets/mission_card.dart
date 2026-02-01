import 'package:flutter/material.dart';
import '../models/mission.dart';

class MissionCard extends StatelessWidget {
  final Mission mission;
  final VoidCallback? onTap;
  const MissionCard({Key? key, required this.mission, this.onTap}) : super(key: key);

  Color _urgencyColor(String urgency) {
    switch (urgency) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(backgroundColor: _urgencyColor(mission.urgency), radius: 14),
        title: Text(mission.victimName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Chip(label: Text(mission.needType), padding: EdgeInsets.zero),
              const SizedBox(width: 4),
              Text("• ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(mission.distance, style: const TextStyle(fontSize: 12)),
            ]),
            const SizedBox(height: 4),
            Row(children: [
              Text(mission.time, style: const TextStyle(fontSize: 12)),
              const SizedBox(width: 6),
              Chip(label: Text(mission.status), padding: EdgeInsets.zero),
            ]),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
