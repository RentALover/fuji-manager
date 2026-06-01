import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

/// iOS 风格动效系统
class AppAnimations {
  AppAnimations._();

  /// iOS 风格弹簧：中等刚度，自然回弹
  static const SpringDescription iosSpring = SpringDescription(
    mass: 1.0,
    stiffness: 300.0,
    damping: 24.0,
  );

  /// 轻量弹簧：用于微交互（按钮、图标）
  static const SpringDescription lightSpring = SpringDescription(
    mass: 0.8,
    stiffness: 400.0,
    damping: 18.0,
  );

  /// 弹性弹簧：用于收藏星标
  static const SpringDescription bouncySpring = SpringDescription(
    mass: 0.5,
    stiffness: 200.0,
    damping: 10.0,
  );

  /// iOS 风格标准过渡曲线
  static const Curve iosEaseOut = Cubic(0.25, 0.1, 0.25, 1.0);
  static const Curve iosEaseIn = Cubic(0.42, 0.0, 1.0, 1.0);
  static const Curve iosEaseInOut = Cubic(0.42, 0.0, 0.58, 1.0);

  /// 页面过渡时长
  static const Duration pageTransition = Duration(milliseconds: 350);
  static const Duration fastTransition = Duration(milliseconds: 220);
  static const Duration springDuration = Duration(milliseconds: 500);

  /// 卡片入场交错延迟
  static const Duration staggerInterval = Duration(milliseconds: 40);
  static const int staggerMaxItems = 12;

  /// 构建弹簧模拟并驱动控制器
  static void springForward(
    AnimationController controller, {
    SpringDescription? spring,
    double from = 0,
    double to = 1,
  }) {
    final sim = SpringSimulation(
      spring ?? iosSpring,
      from,
      to,
      0.0,
      tolerance: const Tolerance(distance: 0.01, velocity: 0.01),
    );
    controller.animateWith(sim);
  }

  /// 弹性弹出动画
  static void springBounce(AnimationController controller) {
    springForward(controller, spring: bouncySpring, from: 0.3, to: 1.0);
  }
}
