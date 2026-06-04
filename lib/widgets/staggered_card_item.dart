import 'package:flutter/material.dart';

import '../core/animations/app_animations.dart';

class StaggeredCardItem extends StatefulWidget {
  final int index;
  final Widget child;

  const StaggeredCardItem({super.key, required this.index, required this.child});

  @override
  State<StaggeredCardItem> createState() => _StaggeredCardItemState();
}

class _StaggeredCardItemState extends State<StaggeredCardItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    final maxVisible = AppAnimations.staggerMaxItems;
    final clampedIndex = widget.index.clamp(0, maxVisible);
    final delayMs = clampedIndex * AppAnimations.staggerInterval.inMilliseconds;
    final delayFraction = delayMs / 650;
    _opacity = CurvedAnimation(
      parent: _controller,
      curve: Interval(delayFraction, (delayFraction + 0.4).clamp(0.0, 1.0),
          curve: AppAnimations.iosEaseOut),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(delayFraction, (delayFraction + 0.45).clamp(0.0, 1.0),
          curve: AppAnimations.iosEaseOut),
    ));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return FadeTransition(
          opacity: _opacity,
          child: SlideTransition(position: _slide, child: child),
        );
      },
      child: widget.child,
    );
  }
}
