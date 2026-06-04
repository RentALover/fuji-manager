import 'package:flutter/material.dart';

/// 简单的 iOS 风格 shimmer 骨架屏
class ShimmerBox extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerBox({
    super.key,
    this.width = 60,
    this.height = 14,
    this.borderRadius = 4,
  });

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(_controller);
    _animation.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        color: (isDark ? Colors.white10 : Colors.black12)
            .withAlpha((_animation.value * 255).round()),
      ),
    );
  }
}

class TagShimmerRow extends StatelessWidget {
  const TagShimmerRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: const [
          ShimmerBox(width: 42, height: 18),
          SizedBox(width: 6),
          ShimmerBox(width: 56, height: 18),
          SizedBox(width: 6),
          ShimmerBox(width: 36, height: 18),
        ],
      ),
    );
  }
}
