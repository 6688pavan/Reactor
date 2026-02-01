import 'package:flutter/material.dart';

class InfoBox extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Widget child;
  const InfoBox({Key? key, required this.title, required this.icon, required this.color, required this.child}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color.withOpacity(0.25), width: 2),
      ),
      color: color.withOpacity(0.10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color,
              child: Icon(icon, color: Colors.white),
              radius: 16,
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
                  const SizedBox(height: 5),
                  child,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
