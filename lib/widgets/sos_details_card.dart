import 'package:flutter/material.dart';

class SOSDetailsCard extends StatelessWidget {
  final String name;
  final String type;
  final String urgency;
  final String distance;
  final VoidCallback? onClose;
  final VoidCallback? onViewDetails;
  final VoidCallback? onNavigate;
  const SOSDetailsCard({
    Key? key,
    required this.name,
    required this.type,
    required this.urgency,
    required this.distance,
    this.onClose,
    this.onViewDetails,
    this.onNavigate,
  }) : super(key: key);

  Color get _urgencyColor {
    switch (urgency) {
      case "high":
        return Colors.red;
      case "medium":
        return Colors.orange;
      case "low":
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Row(children: [
                      Chip(label: Text(type), backgroundColor: Colors.grey[100]),
                      const SizedBox(width: 6),
                      Chip(label: Text("$urgency priority"), backgroundColor: _urgencyColor.withOpacity(0.19)),
                    ]),
                  ],
                ),
                IconButton(onPressed: onClose, icon: const Icon(Icons.close))
              ],
            ),
            const SizedBox(height: 12),
            Row(children: [
              const Icon(Icons.location_on, size: 18),
              const SizedBox(width: 3),
              Text(distance, style: const TextStyle(fontSize: 14)),
            ]),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onViewDetails,
                    child: const Text('View Details'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onNavigate,
                    icon: const Icon(Icons.navigation, size: 18),
                    label: const Text('Navigate'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
