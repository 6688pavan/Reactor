import 'package:flutter/material.dart';

class ResponderTypeBadge extends StatelessWidget {
  final String label;
  const ResponderTypeBadge({Key? key, required this.label}) : super(key: key);

  Color get color {
    switch (label.toLowerCase()) {
      case 'medical': return Colors.red;
      case 'food': return Colors.orange;
      case 'shelter': return Colors.green;
      case 'water': return Colors.blue;
      case 'clothes': return Colors.purple;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 5, bottom: 5),
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.30)),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 13)),
    );
  }
}
