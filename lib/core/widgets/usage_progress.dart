import 'package:flutter/material.dart';

import '../utils/extensions/context_extensions.dart';
import 'motion.dart';

class UsageProgress extends StatelessWidget {
  const UsageProgress({super.key, required this.remainingFraction});

  final double remainingFraction;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final value = remainingFraction.clamp(0.0, 1.0);
    return GrowingBar(
      value,
      height: 6,
      color: value <= 0.1 ? c.warning : c.primary,
      background: c.border,
    );
  }
}
