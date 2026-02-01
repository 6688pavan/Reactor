import 'package:flutter/material.dart';

class CertificationCard extends StatelessWidget {
  final Map<String, dynamic> cert;
  const CertificationCard({Key? key, required this.cert}) : super(key: key);

  IconData get icon {
    switch(cert['status']){
      case 'earned': return Icons.emoji_events;
      case 'locked': return Icons.lock;
      case 'in-progress': return Icons.trending_up;
      default: return Icons.emoji_events;
    }
  }
  Color get color {
    switch(cert['status']){
      case 'earned': return Colors.amber;
      case 'locked': return Colors.grey;
      case 'in-progress': return Colors.blueAccent;
      default: return Colors.amber;
    }
  }
  Color get bgColor {
    switch(cert['status']){
      case 'earned': return Colors.yellow.shade100;
      case 'locked': return Colors.grey.shade100;
      case 'in-progress': return Colors.blue.shade50;
      default: return Colors.yellow.shade100;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      color: bgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 13),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(9),
              ),
              width: 46, height: 46,
              child: Icon(icon, color: color, size: 29),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cert['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  Text(cert['issuer'], style: const TextStyle(fontSize: 12, color: Colors.black54)),
                  if(cert['status'] == 'earned')
                    Text('Earned on ${cert['date']}', style: const TextStyle(fontSize: 11, color: Colors.green)),
                  if(cert['status'] == 'in-progress') ...[
                    const SizedBox(height: 3),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Progress', style: TextStyle(fontSize: 12)),
                        Text('${cert['progress']}%', style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(
                      height: 7,
                      child: LinearProgressIndicator(
                        value: cert['progress']/100.0,
                        color: Colors.blue,
                        backgroundColor: Colors.grey[300],
                      ),
                    ),
                  ],
                  if(cert['status'] == 'locked')
                    const Text('Complete required modules to unlock', style: TextStyle(fontSize: 11, color: Colors.black45)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
