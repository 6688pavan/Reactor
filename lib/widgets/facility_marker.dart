import 'package:flutter/material.dart';

class FacilityMarker extends StatelessWidget {
  final String type; // team, depot, shelter
  final String label;
  final double x;
  final double y;
  const FacilityMarker({Key? key, required this.type, required this.label, required this.x, required this.y}) : super(key: key);

  IconData get _icon {
    switch (type) {
      case 'team':
        return Icons.groups;
      case 'depot':
        return Icons.home_work;
      case 'shelter':
      default:
        return Icons.home;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: x, top: y,
      child: Card(
        color: Colors.blueAccent,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_icon, color: Colors.white, size: 16),
              const SizedBox(width: 4),
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
