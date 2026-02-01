import 'package:flutter/material.dart';

class LegendCard extends StatelessWidget {
  const LegendCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Urgency", style: TextStyle(fontSize: 12, color: Colors.grey)),
            Row(children: const [
              _CircleDot(Colors.red), SizedBox(width: 5), Text("High", style: TextStyle(fontSize: 12)),
            ]),
            Row(children: const [
              _CircleDot(Colors.orange), SizedBox(width: 5), Text("Medium", style: TextStyle(fontSize: 12)),
            ]),
            Row(children: const [
              _CircleDot(Colors.yellow), SizedBox(width: 5), Text("Low", style: TextStyle(fontSize: 12)),
            ]),
          ],
        ),
      ),
    );
  }
}

class _CircleDot extends StatelessWidget {
  final Color color;
  const _CircleDot(this.color, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
    width: 10, height: 10,
    margin: const EdgeInsets.only(right: 3),
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
