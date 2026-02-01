import 'package:flutter/material.dart';

class MapHeatmapLayer extends StatelessWidget {
  const MapHeatmapLayer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 240, top: 80,
          child: Container(
            width: 110, height: 110,
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.20),
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(blurRadius: 30, color: Colors.red.withOpacity(0.30), spreadRadius: 5)],
            ),
          ),
        ),
        Positioned(
          left: 100, top: 160,
          child: Container(
            width: 75, height: 75,
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.20),
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(blurRadius: 30, color: Colors.orange.withOpacity(0.25), spreadRadius: 5)],
            ),
          ),
        ),
      ],
    );
  }
}
