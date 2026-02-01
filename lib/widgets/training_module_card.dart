import 'package:flutter/material.dart';

class TrainingModuleCard extends StatelessWidget {
  final Map<String, dynamic> module;
  final VoidCallback? onTap;
  final bool selected;
  const TrainingModuleCard({Key? key, required this.module, this.onTap, this.selected = false}) : super(key: key);

  IconData get statusIcon {
    switch (module['status']) {
      case 'completed':
        return Icons.check_circle;
      case 'in-progress':
        return Icons.play_circle;
      case 'locked':
        return Icons.lock;
      default:
        return Icons.book;
    }
  }
  Color get statusColor {
    switch(module['status']){
      case 'completed': return Colors.green.shade600;
      case 'in-progress': return Colors.blue.shade700;
      case 'locked': return Colors.grey;
      default: return Colors.blue;
    }
  }
  Color get statusBgColor {
    switch(module['status']){
      case 'completed': return Colors.green.shade50;
      case 'in-progress': return Colors.blue.shade50;
      case 'locked': return Colors.grey.shade100;
      default: return Colors.blue.shade50;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      color: statusBgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: module['status'] == 'locked' ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.20),
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.all(10),
                child: Icon(statusIcon, color: statusColor, size: 28),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(module['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
                        const SizedBox(width: 4),
                        Container(
                          margin: const EdgeInsets.only(left: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: statusBgColor,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Text(module['status'].replaceAll('-', ' '), style: TextStyle(fontSize: 11, color: statusColor)),
                        )
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(module['description'], style: const TextStyle(fontSize: 13)),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 14, color: Colors.black26),
                        const SizedBox(width: 3),
                        Text(module['duration'], style: const TextStyle(fontSize: 12)),
                        const SizedBox(width: 11),
                        Icon(Icons.menu_book, size: 14, color: Colors.black26),
                        const SizedBox(width: 3),
                        Text('${module['lessons']} lessons', style: const TextStyle(fontSize: 12)),
                        const SizedBox(width: 11),
                        Icon(Icons.emoji_events, size: 14, color: Colors.amber),
                        const SizedBox(width: 3),
                        Text('${module['points']} XP', style: const TextStyle(fontSize: 12, color: Colors.amber)),
                      ],
                    ),
                    if(module['status'] == 'in-progress') ...[
                      const SizedBox(height: 7),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Progress', style: TextStyle(fontSize: 12)),
                          Text('${module['progress']}%', style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                      SizedBox(
                        height: 7,
                        child: LinearProgressIndicator(
                          value: module['progress']/100.0,
                          color: Colors.blue,
                          backgroundColor: Colors.grey[300],
                        ),
                      ),
                    ],
                    if(module['status'] == 'completed') ...[
                      const SizedBox(height: 7),
                      Row(
                        children: const [
                          Icon(Icons.check_circle, color: Colors.green, size: 16),
                          SizedBox(width: 5),
                          Text('Completed 	15 XP earned', style: TextStyle(fontSize: 12, color: Colors.green)),
                        ],
                      )
                    ]
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
