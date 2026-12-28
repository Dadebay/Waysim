import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/extensions/context_extensions.dart';
import '../../core/widgets/app_button.dart';
import '../../l10n/app_localizations.dart';

typedef _Slide = ({
  Color background,
  Color foreground,
  String title,
  String body,
  String action,
});

class OnboardingSlides extends StatefulWidget {
  const OnboardingSlides({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<OnboardingSlides> createState() => _OnboardingSlidesState();
}

class _OnboardingSlidesState extends State<OnboardingSlides> {
  final _pages = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  // Backgrounds are the flat colours of the artwork, so its edges don't show.
  List<_Slide> _slides(AppLocalizations l10n) => [
    (
      background: const Color(0xFF1B2131),
      foreground: Colors.white,
      title: l10n.onboardingLandedTitle,
      body: l10n.onboardingLandedBody,
      action: l10n.onboardingLandedAction,
    ),
    (
      background: const Color(0xFF2F4E90),
      foreground: Colors.white,
      title: l10n.onboardingWhereTitle,
      body: l10n.onboardingWhereBody,
      action: l10n.onboardingNext,
    ),
    (
      background: const Color(0xFFF2B84C),
      foreground: const Color(0xFF1C2D5C),
      title: l10n.onboardingEsimTitle,
      body: l10n.onboardingEsimBody,
      action: l10n.onboardingNext,
    ),
    (
      background: const Color(0xFF4A6CB8),
      foreground: Colors.white,
      title: l10n.onboardingOnlineTitle,
      body: l10n.onboardingOnlineBody,
      action: l10n.onboardingStart,
    ),
  ];

  void _next(int count) {
    if (_index == count - 1) return widget.onDone();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pages.jumpToPage(_index + 1);
    } else {
      _pages.nextPage(
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubicEmphasized,
      );
    }
  }

  /// Where the swipe is, between slides too.
  double get _page => _pages.hasClients && _pages.position.haveDimensions
      ? _pages.page!
      : _index.toDouble();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final still = MediaQuery.disableAnimationsOf(context);
    final slides = _slides(l10n);
    final foreground = slides[_index].foreground;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: foreground == Colors.white
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Material(
        color: slides[_index].background,
        child: Stack(
          children: [
            PageView.builder(
              controller: _pages,
              itemCount: slides.length,
              onPageChanged: (index) => setState(() => _index = index),
              itemBuilder: (context, index) => AnimatedBuilder(
                animation: _pages,
                builder: (context, _) => _SlideView(
                  slide: slides[index],
                  number: index + 1,
                  last: index == slides.length - 1,
                  offset: still ? 0 : (index - _page).clamp(-1.0, 1.0),
                  onAction: () => _next(slides.length),
                ),
              ),
            ),
            SafeArea(
              bottom: false,
              child: SizedBox(
                height: 56,
                child: Stack(
                  children: [
                    Center(
                      child: AnimatedBuilder(
                        animation: _pages,
                        builder: (_, _) {
                          final page = _page.clamp(0.0, slides.length - 1.0);
                          return CustomPaint(
                            size: const Size(40, 31),
                            painter: _MarkProgress(
                              page + 1,
                              Color.lerp(
                                slides[page.floor()].foreground,
                                slides[page.ceil()].foreground,
                                page % 1,
                              )!,
                            ),
                          );
                        },
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: widget.onDone,
                        style: TextButton.styleFrom(
                          foregroundColor: foreground,
                          minimumSize: const Size(48, 48),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xl,
                          ),
                        ),
                        child: Text(
                          l10n.actionSkip,
                          style: context.text.label.copyWith(
                            fontSize: 15,
                            color: foreground,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({
    required this.slide,
    required this.number,
    required this.last,
    required this.offset,
    required this.onAction,
  });

  final _Slide slide;
  final int number;
  final bool last;

  /// How far the slide is from the middle: 1 is one screen to the end side.
  final double offset;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final still = MediaQuery.disableAnimationsOf(context) ? '_still' : '';
    // The picture lags behind the swipe and the text runs ahead of it. Text
    // moves only while it is mostly faded, so it never looks cut off.
    Widget drift(double distance, Widget child) =>
        Transform.translate(offset: Offset(offset * distance, 0), child: child);
    Widget text(double distance, Widget child) => Opacity(
      opacity: (1 - offset.abs() * 1.6).clamp(0.0, 1.0),
      child: drift(distance, child),
    );
    return ClipRect(
      child: ColoredBox(
        color: slide.background,
        child: LayoutBuilder(
          builder: (context, constraints) => Column(
            children: [
              Expanded(
                child: Padding(
                  // The top of the artwork is empty, so it may reach a little
                  // under the 56 px header.
                  padding: EdgeInsets.only(
                    top: MediaQuery.viewPaddingOf(context).top + 24,
                  ),
                  child: drift(
                    -constraints.maxWidth * 0.25,
                    Image.asset(
                      'assets/onboarding/slide_$number$still.webp',
                      width: double.infinity,
                      alignment: Alignment.bottomCenter,
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight * 0.36,
                  maxHeight: constraints.maxHeight * 0.7,
                ),
                decoration: BoxDecoration(
                  color: c.background,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  minimum: const EdgeInsets.only(bottom: AppSpacing.xl),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.xl,
                      AppSpacing.xl,
                      AppSpacing.xl,
                      0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Semantics(
                                  header: true,
                                  child: text(
                                    40,
                                    Text(
                                      slide.title,
                                      style: context.text.h1.copyWith(
                                        color: c.textPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.md),
                                text(
                                  90,
                                  Text(
                                    slide.body,
                                    style: AppTypography.bodyMedium.copyWith(
                                      color: c.textSecondary,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xl),
                              ],
                            ),
                          ),
                        ),
                        AppButton(
                          label: slide.action,
                          variant: last
                              ? AppButtonVariant.accent
                              : AppButtonVariant.primary,
                          onPressed: onAction,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The brand mark (assets/brand/mark.svg), one stroke filled per slide;
/// between slides the stroke grows with the swipe.
class _MarkProgress extends CustomPainter {
  const _MarkProgress(this.filled, this.color);

  final double filled;
  final Color color;

  static const _points = [
    Offset(10.95, 24.6),
    Offset(20, 46),
    Offset(32, 25),
    Offset(44, 46),
    Offset(53, 25),
  ];

  Path _grown(Path Function(int from, int to) line) {
    final whole = filled.floor();
    final path = line(0, whole);
    if (whole < 4 && filled > whole) {
      final end = Offset.lerp(
        _points[whole],
        _points[whole + 1],
        filled - whole,
      )!;
      path.lineTo(end.dx, end.dy);
    }
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / 61.05)
      ..translate(-1.85, -2.6);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    Path line(int from, int to) =>
        Path()..addPolygon(_points.sublist(from, to + 1), false);

    canvas
      ..drawPath(line(0, 4), stroke..color = color.withValues(alpha: 0.3))
      ..drawPath(_grown(line), stroke..color = color)
      ..drawCircle(const Offset(9, 20), 5, stroke..strokeWidth = 3.5);
    final pin = filled - 3;
    if (pin <= 0) return;
    // The pin drops onto the end of the route: it grows from its tip.
    canvas
      ..translate(53, 28)
      ..scale(Curves.easeOutBack.transform(pin.clamp(0.0, 1.0)))
      ..translate(-53, -28);
    canvas.drawPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..moveTo(53, 3)
        ..arcToPoint(
          const Offset(62.5, 12.5),
          radius: const Radius.circular(9.5),
        )
        ..cubicTo(62.5, 19.5, 53, 28, 53, 28)
        ..cubicTo(53, 28, 43.5, 19.5, 43.5, 12.5)
        ..arcToPoint(const Offset(53, 3), radius: const Radius.circular(9.5))
        ..close()
        ..addOval(Rect.fromCircle(center: const Offset(53, 12.5), radius: 3.6)),
      Paint()..color = AppColors.brandAccent,
    );
  }

  @override
  bool shouldRepaint(_MarkProgress old) =>
      old.filled != filled || old.color != color;
}
