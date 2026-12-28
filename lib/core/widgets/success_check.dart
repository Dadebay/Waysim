import 'package:flutter/material.dart';

import '../utils/extensions/context_extensions.dart';

/// The tick of a finished payment: the circle springs in, the tick is drawn.
class SuccessCheck extends StatefulWidget {
  const SuccessCheck({super.key});

  @override
  State<SuccessCheck> createState() => _SuccessCheckState();
}

class _SuccessCheckState extends State<SuccessCheck>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 750),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller
        ..stop()
        ..value = 1;
    } else if (_controller.value == 0) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SizedBox.square(
      dimension: 88,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final value = _controller.value;
          final entrance = const Interval(
            0,
            0.7,
            curve: Curves.easeOutBack,
          ).transform(value);
          final stroke = Curves.easeOutCubic.transform(
            ((value - 0.35) / 0.65).clamp(0.0, 1.0),
          );
          return Opacity(
            opacity: (value * 4).clamp(0.0, 1.0),
            child: Transform.scale(
              scale: 0.6 + 0.4 * entrance,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: c.successSubtle,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SizedBox.square(
                    dimension: 44,
                    child: CustomPaint(
                      painter: _SuccessCheckPainter(
                        progress: stroke,
                        color: c.success,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SuccessCheckPainter extends CustomPainter {
  const _SuccessCheckPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.22, size.height * 0.52)
      ..lineTo(size.width * 0.43, size.height * 0.70)
      ..lineTo(size.width * 0.79, size.height * 0.32);
    final segment = path.computeMetrics().first;
    canvas.drawPath(
      segment.extractPath(0, segment.length * progress),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _SuccessCheckPainter oldDelegate) =>
      progress != oldDelegate.progress || color != oldDelegate.color;
}
