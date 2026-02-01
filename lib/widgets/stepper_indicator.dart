import 'package:flutter/material.dart';

class StepperIndicator extends StatelessWidget {
  final int step; // 1-based
  const StepperIndicator({Key? key, required this.step}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const stepLabels = ['Identity','Skills','Location'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(3, (i) {
        final idx = i+1;
        final activeOrPast = step >= idx;
        final color = activeOrPast ? Colors.blue : Colors.grey.shade300;
        final textCol = activeOrPast ? Colors.blue : Colors.grey;
        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: step > idx ? Icon(Icons.check, color: Colors.white) : Text('$idx', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  if(idx != 3)
                    Expanded(
                      child: Container(
                        height: 4,
                        color: step > idx ? Colors.blue : Colors.grey.shade300,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 3),
              Text(stepLabels[i], style: TextStyle(fontSize: 11, color: textCol)),
            ],
          ),
        );
      }),
    );
  }
}
