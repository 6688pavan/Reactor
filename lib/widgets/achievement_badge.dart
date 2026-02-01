import 'package:flutter/material.dart';

class AchievementBadge extends StatelessWidget {
  final String icon;
  final String name;
  final Color color;
  final bool locked;
  const AchievementBadge({Key? key, required this.icon, required this.name, required this.color, this.locked=false}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withOpacity(locked ? 0.25 : 0.55),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 42, height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(locked?0.33:1),
              ),
              alignment: Alignment.center,
              child: Text(icon, style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(height: 7),
            Text(name, style: TextStyle(fontSize: 11, color: locked?Colors.grey:Colors.black)),
          ],
        ),
      ),
    );
  }
}
