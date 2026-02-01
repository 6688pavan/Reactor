import 'package:flutter/material.dart';

class MissionStatusStepper extends StatelessWidget {
  final String status;
  const MissionStatusStepper({Key? key, required this.status}) : super(key: key);

  static const List<Map<String, dynamic>> steps = [
    {'label': 'Assigned', 'value': 'assigned', 'color': Colors.blue},
    {'label': 'En Route', 'value': 'en-route', 'color': Colors.orange},
    {'label': 'Helping', 'value': 'helping', 'color': Colors.deepOrange},
    {'label': 'Completed', 'value': 'completed', 'color': Colors.green},
  ];

  int get idx => steps.indexWhere((s) => s['value'] == status);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(steps.length * 2 - 1, (i) {
        if (i.isEven) {
          final stepIdx = i ~/ 2;
          final reached = stepIdx <= idx;
          final color = Color.lerp(Colors.grey, steps[stepIdx]['color'], reached ? 1 : 0)!;
          return Column(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: stepIdx < idx
                  ? const Icon(Icons.check, color: Colors.white, size: 19)
                  : Text('${stepIdx + 1}', style: const TextStyle(color: Colors.white)),
              ),
              Text(steps[stepIdx]['label'], style: TextStyle(fontSize: 11, color: color)),
            ],
          );
        } else {
          // Line
          final prevIdx = (i - 1) ~/ 2;
          final isReached = prevIdx < idx;
          return Expanded(
            child: Container(
              height: 4,
              color: isReached ? steps[prevIdx]['color'] : Colors.grey.shade300,
            ),
          );
        }
      }),
    );
  }
}
