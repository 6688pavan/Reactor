import 'package:flutter/material.dart';

class SpinningRefreshIcon extends StatefulWidget {
  final bool isRefreshing;
  final VoidCallback onTap;
  final Color color;
  final double size;

  const SpinningRefreshIcon({
    Key? key,
    required this.isRefreshing,
    required this.onTap,
    this.color = Colors.white,
    this.size = 14,
  }) : super(key: key);

  @override
  State<SpinningRefreshIcon> createState() => _SpinningRefreshIconState();
}

class _SpinningRefreshIconState extends State<SpinningRefreshIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    if (widget.isRefreshing) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(SpinningRefreshIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRefreshing && !oldWidget.isRefreshing) {
      _controller.repeat();
    } else if (!widget.isRefreshing && oldWidget.isRefreshing) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: InkWell(
        onTap: widget.isRefreshing ? null : widget.onTap,
        child: Icon(
          Icons.refresh,
          color: widget.color.withValues(alpha: widget.isRefreshing ? 0.5 : 1.0),
          size: widget.size,
        ),
      ),
    );
  }
}
