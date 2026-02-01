import 'package:flutter/material.dart';

class StatusToggle extends StatefulWidget {
  const StatusToggle({Key? key}) : super(key: key);
  @override
  State<StatusToggle> createState() => _StatusToggleState();
}

class _StatusToggleState extends State<StatusToggle> {
  int status = 0;
  final statuses = ['available', 'busy', 'offline'];
  final colors = [Colors.green, Colors.orange, Colors.grey];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => status = (status + 1) % 3),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 16, height: 16,
            decoration: BoxDecoration(
              color: colors[status],
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Status: ${statuses[status]}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const Text("Tap to change status", style: TextStyle(color: Colors.white60, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
