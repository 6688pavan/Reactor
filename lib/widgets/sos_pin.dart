import 'package:flutter/material.dart';

class SOSPin extends StatelessWidget {
  final double x;
  final double y;
  final String urgency;
  final VoidCallback? onTap;
  const SOSPin({Key? key, required this.x, required this.y, required this.urgency, this.onTap}) : super(key: key);

  Color get _color {
    switch (urgency) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: x, top: y,
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (urgency == 'high')
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(
                  color: _color.withOpacity(0.50),
                  shape: BoxShape.circle,
                ),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(seconds: 1),
                  builder: (c, v, _) => Opacity(
                    opacity: 1 - v,
                    child: Container(
                      width: 36.0 + (20 * v),
                      height: 36.0 + (20 * v),
                      decoration: BoxDecoration(
                        color: _color.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            Container(
              width: 28, height: 28,
              decoration: BoxDecoration(
                color: _color,
                shape: BoxShape.circle,
                border: Border.all(width: 3, color: Colors.white),
              ),
              child: const Icon(Icons.warning, color: Colors.white, size: 16),
            ),
          ],
        ),
      ),
    );
  }
}
