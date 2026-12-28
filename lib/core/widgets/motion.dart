import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../utils/extensions/context_extensions.dart';

/// Fades in while rising a little, [delay] after it is first built. Shown at
/// once when the phone asks for less motion.
class Appear extends StatelessWidget {
  const Appear({super.key, required this.child, this.delay = Duration.zero});

  static const _duration = Duration(milliseconds: 520);

  final Widget child;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final total = delay + _duration;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : total,
      curve: Interval(
        delay.inMicroseconds / total.inMicroseconds,
        1,
        curve: Curves.easeOutCubic,
      ),
      child: child,
      builder: (_, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 18 * (1 - t)),
          child: child,
        ),
      ),
    );
  }
}

/// A progress bar that fills up to [value], and moves on when it changes.
class GrowingBar extends StatelessWidget {
  const GrowingBar(
    this.value, {
    super.key,
    this.height = 8,
    this.color,
    this.background,
  });

  final double value;
  final double height;
  final Color? color;
  final Color? background;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 900),
    curve: Curves.easeOutCubic,
    builder: (_, shown, _) => LinearProgressIndicator(
      value: shown,
      minHeight: height,
      color: color,
      backgroundColor: background ?? context.colors.primarySubtle,
      borderRadius: BorderRadius.circular(AppRadius.pill),
    ),
  );
}

/// Counts from zero to [value]; [builder] draws the number.
class CountUp extends StatelessWidget {
  const CountUp(
    this.value, {
    super.key,
    required this.builder,
    this.delay = Duration.zero,
  });

  static const _duration = Duration(milliseconds: 800);

  final int value;
  final Duration delay;
  final Widget Function(int shown) builder;

  @override
  Widget build(BuildContext context) {
    final total = delay + _duration;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : total,
      curve: Interval(
        delay.inMicroseconds / total.inMicroseconds,
        1,
        curve: Curves.easeOutCubic,
      ),
      builder: (_, shown, _) => builder(shown.round()),
    );
  }
}
