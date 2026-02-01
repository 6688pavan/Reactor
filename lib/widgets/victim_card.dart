import 'package:flutter/material.dart';
import '../models/victim.dart';

class VictimCard extends StatelessWidget {
  final Victim victim;
  final VoidCallback? onTap;
  const VictimCard({Key? key, required this.victim, this.onTap}) : super(key: key);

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
        leading: CircleAvatar(backgroundColor: _urgencyColor(victim.urgency), radius: 14),
        title: Text(victim.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Chip(label: Text(victim.needType), padding: EdgeInsets.zero),
              const SizedBox(width: 4),
              Text("• ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(victim.distance, style: const TextStyle(fontSize: 12)),
            ]),
            const SizedBox(height: 4),
            Text(victim.time, style: const TextStyle(fontSize: 12)),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
