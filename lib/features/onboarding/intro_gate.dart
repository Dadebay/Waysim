import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/di/injector.dart';
import '../../core/storage/local_storage.dart';
import '../../core/storage/storage_keys.dart';
import 'onboarding_slides.dart';

enum _Stage { splash, slides, done }

/// Covers the app with the brand intro on every cold start and, once per
/// install, the slides. The app loads and handles its links underneath.
class IntroGate extends StatefulWidget {
  const IntroGate({super.key, required this.child});

  final Widget child;

  static const splashDuration = Duration(milliseconds: 2200);

  @override
  State<IntroGate> createState() => _IntroGateState();
}

class _IntroGateState extends State<IntroGate> {
  _Stage _stage = _Stage.splash;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer ??= Timer(
      MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : IntroGate.splashDuration,
      _afterSplash,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _afterSplash() {
    final seen =
        getIt<LocalStorage>().getBool(StorageKeys.onboardingSeen) ?? false;
    setState(() => _stage = seen ? _Stage.done : _Stage.slides);
  }

  void _finish() {
    unawaited(
      getIt<LocalStorage>().setBool(StorageKeys.onboardingSeen, value: true),
    );
    setState(() => _stage = _Stage.done);
  }

  @override
  Widget build(BuildContext context) {
    final covered = _stage != _Stage.done;
    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeFocus(
          excluding: covered,
          child: ExcludeSemantics(excluding: covered, child: widget.child),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 550),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          // The intro opens towards the viewer; the next stage settles in.
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 1.06, end: 1).animate(animation),
              child: child,
            ),
          ),
          layoutBuilder: (current, previous) =>
              Stack(fit: StackFit.expand, children: [...previous, ?current]),
          child: switch (_stage) {
            _Stage.splash => const _Splash(),
            _Stage.slides => OnboardingSlides(onDone: _finish),
            _Stage.done => const SizedBox.shrink(),
          },
        ),
      ],
    );
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) =>
      const AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: ColoredBox(
          color: Color(0xFF202C61),
          child: Image(
            image: AssetImage('assets/onboarding/splash.webp'),
            fit: BoxFit.cover,
            excludeFromSemantics: true,
          ),
        ),
      );
}
