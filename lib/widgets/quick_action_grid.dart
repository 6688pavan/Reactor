import 'package:flutter/material.dart';

class QuickActionGrid extends StatelessWidget {
  final void Function(int index)? onAction;
  const QuickActionGrid({Key? key, this.onAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<_QuickAction> actions = [
      _QuickAction(Icons.map, Colors.blue, "Map View"),
      _QuickAction(Icons.message, Colors.indigo, "Community"),
      _QuickAction(Icons.school, Colors.green, "Training"),
      _QuickAction(Icons.error, Colors.orange, "Victim Mode"),
    ];
    return GridView.builder(
      shrinkWrap: true,
      itemCount: actions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemBuilder: (ctx, idx) => InkWell(
        onTap: () => onAction?.call(idx),
        child: Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: actions[idx].color.withOpacity(0.12),
                child: Icon(actions[idx].icon, color: actions[idx].color, size: 30),
                radius: 28,
              ),
              const SizedBox(height: 12),
              Text(actions[idx].label, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickAction {
  final IconData icon;
  final Color color;
  final String label;
  _QuickAction(this.icon, this.color, this.label);
}
