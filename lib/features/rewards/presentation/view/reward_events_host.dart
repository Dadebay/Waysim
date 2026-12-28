import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/motion.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../purchase/presentation/purchase_flow.dart';
import '../../domain/entities/rewards_entities.dart';
import '../cubit/reward_events_cubit.dart';
import '../../../friends/presentation/widgets/person_avatar.dart';
import '../widgets/rewards_widgets.dart';

/// Shows the one-time reward screens over the app. It sits inside the
/// connection and update gates, so it does not exist while they block.
class RewardEventsHost extends StatefulWidget {
  const RewardEventsHost({
    super.key,
    required this.router,
    required this.child,
  });

  final GoRouter router;
  final Widget child;

  @override
  State<RewardEventsHost> createState() => _RewardEventsHostState();
}

class _RewardEventsHostState extends State<RewardEventsHost>
    with WidgetsBindingObserver {
  static const _quiet = {'/login', '/purchase', '/balance/top-up'};

  final _auth = getIt<AuthCubit>();
  StreamSubscription<AuthState>? _authSubscription;
  StreamSubscription<List<RewardEvent>>? _eventSubscription;
  RewardEventsCubit? _events;
  String? _user;
  String? _heldAt;
  bool _showing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.router.routerDelegate.addListener(_schedule);
    checkoutSheetOpen.addListener(_schedule);
    _authSubscription = _auth.stream.listen(_follow);
    _follow(_auth.state);
  }

  void _follow(AuthState state) {
    final user = state.user;
    final id = user != null && user.rewards.enabled ? user.publicId : null;
    if (id == _user) return;
    _user = id;
    _heldAt = null;
    _eventSubscription?.cancel();
    _events?.close();
    _events = null;
    if (id == null) return;
    final events = getIt<RewardEventsCubit>();
    _events = events;
    _eventSubscription = events.stream.listen((_) => _schedule());
    events.load();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _events?.load();
  }

  void _schedule() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _present());
    WidgetsBinding.instance.scheduleFrame();
  }

  Future<void> _present() async {
    final events = _events;
    if (!mounted || _showing || events == null || events.state.isEmpty) return;
    final location = widget
        .router
        .routerDelegate
        .currentConfiguration
        .lastOrNull
        ?.matchedLocation;
    final navigator = widget.router.routerDelegate.navigatorKey.currentState;
    if (location == null ||
        navigator == null ||
        _quiet.contains(location) ||
        location == _heldAt ||
        checkoutSheetOpen.value) {
      return;
    }
    _heldAt = null;
    _showing = true;
    final route = MaterialPageRoute<String>(
      fullscreenDialog: true,
      builder: (_) => RewardEventScreen(event: events.state.first),
    );
    unawaited(navigator.push(route));
    // `completed` also fires when navigation removes the screen.
    final next = await route.completed;
    _showing = false;
    if (!mounted || events != _events) return;
    if (next != null) {
      // Let the chosen screen be seen before the next event covers it.
      _heldAt = Uri.parse(next).path;
      unawaited(widget.router.push(next));
    }
    await events.dismiss();
    _schedule();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.router.routerDelegate.removeListener(_schedule);
    checkoutSheetOpen.removeListener(_schedule);
    // A sheet torn down with the app never reports that it closed.
    checkoutSheetOpen.value = false;
    _authSubscription?.cancel();
    _eventSubscription?.cancel();
    _events?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Pops with the route the person chose, or null.
class RewardEventScreen extends StatelessWidget {
  const RewardEventScreen({super.key, required this.event});

  final RewardEvent event;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    final name = event.friend?.nickname ?? l10n.someFriend;
    final coins = event.coins ?? event.countryCoins ?? 0;
    final balance = event.coinBalance;
    final giftId = event.giftId;

    final art = switch (event.type) {
      RewardEventType.levelUp => LevelBadge(event.level ?? 1, size: 190),
      RewardEventType.giftReceived => const GiftArt(size: 220),
      RewardEventType.giftInstalled => PersonAvatar(
        url: event.friend?.avatarUrl,
        name: name,
        size: 116,
      ),
      RewardEventType.ticketNew => HugeIcon(
        icon: AppIcons.qrCode,
        size: 96,
        color: c.primary,
      ),
      RewardEventType.seasonReset || RewardEventType.unknown => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LevelBadge(event.previousLevel ?? 1, size: 96),
          const SizedBox(width: AppSpacing.md),
          HugeIcon(icon: AppIcons.chevronRight, size: 32, color: c.primary),
          const SizedBox(width: AppSpacing.md),
          const LevelBadge(1, size: 96),
        ],
      ),
    };
    final (title, body, action, route) = switch (event.type) {
      RewardEventType.levelUp => (
        l10n.levelLabel(event.level ?? 0),
        l10n.eventLevelUpBody(event.levelName ?? ''),
        l10n.achievements,
        AppRoute.achievements.path,
      ),
      RewardEventType.ticketNew => (
        l10n.eventTicket(event.ticket?.title ?? ''),
        l10n.ticketsEmpty,
        l10n.allTickets,
        AppRoute.tickets.path,
      ),
      RewardEventType.giftReceived => (
        l10n.giftSentYou(name),
        '',
        l10n.giftOpen,
        giftId == null
            ? AppRoute.gifts.path
            : AppRoute.gift.withParams({'id': giftId}),
      ),
      RewardEventType.giftInstalled => (
        l10n.eventGiftInstalled(name),
        '',
        l10n.myGifts,
        AppRoute.gifts.path,
      ),
      RewardEventType.seasonReset || RewardEventType.unknown => (
        l10n.eventSeasonTitle,
        '${l10n.eventSeasonBody(event.previousLevel ?? 1)} '
            '${l10n.eventSeasonKeep}',
        l10n.achievements,
        AppRoute.achievements.path,
      ),
    };

    return Scaffold(
      key: const ValueKey('reward-event'),
      backgroundColor: c.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.page),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    clipBehavior: Clip.none,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _Celebration(
                          rays: event.type != RewardEventType.seasonReset,
                          confetti: event.type == RewardEventType.levelUp,
                          child: art,
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        Appear(
                          delay: const Duration(milliseconds: 350),
                          child: Text(
                            title,
                            style: context.text.h1,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        if (body.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          Appear(
                            delay: const Duration(milliseconds: 350),
                            child: Text(body, textAlign: TextAlign.center),
                          ),
                        ],
                        if (coins > 0) ...[
                          const SizedBox(height: AppSpacing.lg),
                          Appear(
                            delay: const Duration(milliseconds: 550),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const CoinIcon(size: 40),
                                const SizedBox(width: AppSpacing.sm),
                                CountUp(
                                  coins,
                                  delay: const Duration(milliseconds: 550),
                                  builder: (shown) => Text(
                                    '+${l10n.coinsCount(shown)}',
                                    style: context.text.h2.copyWith(
                                      color: c.successText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (balance != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Appear(
                            delay: const Duration(milliseconds: 700),
                            child: Text(
                              l10n.eventCoinBalance(l10n.coinsCount(balance)),
                              style: context.text.bodySm,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              AppButton(
                label: action,
                onPressed: () => Navigator.of(context).pop(route),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                key: const ValueKey('reward-event-close'),
                label: event.type == RewardEventType.giftReceived
                    ? l10n.actionLater
                    : l10n.actionClose,
                variant: AppButtonVariant.ghost,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The picture drops in and lands with a small spring, on rays of light that
/// turn to a stop; a new level also throws confetti. It plays once, and shows
/// the final picture at once when the phone asks for less motion.
class _Celebration extends StatefulWidget {
  const _Celebration({
    required this.child,
    required this.rays,
    required this.confetti,
  });

  final Widget child;
  final bool rays;
  final bool confetti;

  @override
  State<_Celebration> createState() => _CelebrationState();
}

class _CelebrationState extends State<_Celebration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _play = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  // The drop takes 0.7 s of it.
  late final _drop = CurvedAnimation(
    parent: _play,
    curve: const Interval(0, 0.29, curve: Curves.easeOutBack),
  );
  late final _fade = CurvedAnimation(
    parent: _play,
    curve: const Interval(0, 0.1),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _play.value = 1;
    } else if (_play.value == 0 && !_play.isAnimating) {
      _play.forward();
      if (widget.confetti) unawaited(HapticFeedback.mediumImpact());
    }
  }

  @override
  void dispose() {
    _drop.dispose();
    _fade.dispose();
    _play.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _CelebrationPainter(
      _play,
      rays: widget.rays ? context.colors.link.withValues(alpha: 0.16) : null,
      confetti: widget.confetti,
    ),
    child: FadeTransition(
      opacity: _fade,
      child: AnimatedBuilder(
        animation: _drop,
        child: widget.child,
        builder: (_, child) => Transform.translate(
          offset: Offset(0, -110 * (1 - _drop.value)),
          child: Transform.scale(scale: 0.6 + 0.4 * _drop.value, child: child),
        ),
      ),
    ),
  );
}

class _CelebrationPainter extends CustomPainter {
  _CelebrationPainter(this.play, {required this.rays, required this.confetti})
    : super(repaint: play);

  final Animation<double> play;
  final Color? rays;
  final bool confetti;

  static const _colors = [
    AppColors.brandAccent,
    Color(0xFF4A6CB8),
    Color(0xFFE5564B),
    Color(0xFF2FA36F),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final t = play.value;
    if (rays case final color?) {
      final shown = const Interval(
        0.12,
        0.5,
        curve: Curves.easeOutCubic,
      ).transform(t);
      final radius = 210 * (0.6 + 0.4 * shown);
      final turn = 0.6 * Curves.easeOutCubic.transform(t);
      final rect = Rect.fromCircle(center: center, radius: radius);
      final light = Path();
      for (var i = 0; i < 12; i++) {
        light
          ..moveTo(center.dx, center.dy)
          ..arcTo(rect, turn + i * math.pi / 6, math.pi / 12, false)
          ..close();
      }
      canvas.drawPath(
        light,
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: color.a * shown),
              color.withValues(alpha: 0),
            ],
          ).createShader(rect),
      );
    }
    // Thrown when the picture lands, gone before the end.
    final flight = ((t - 0.2) / 0.8).clamp(0.0, 1.0);
    if (!confetti || flight == 0 || flight == 1) return;
    final random = math.Random(7);
    final reach = Curves.easeOutCubic.transform(flight);
    for (var i = 0; i < 44; i++) {
      final angle = random.nextDouble() * 2 * math.pi;
      final distance = 90 + random.nextDouble() * 150;
      final spin = random.nextDouble() * 8 - 4;
      final length = 6 + random.nextDouble() * 6;
      canvas
        ..save()
        ..translate(
          center.dx + math.cos(angle) * distance * reach,
          center.dy +
              math.sin(angle) * distance * reach +
              140 * flight * flight,
        )
        ..rotate(angle + spin * flight)
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: length, height: 5),
            const Radius.circular(2),
          ),
          Paint()
            ..color = _colors[i % _colors.length].withValues(
              alpha: 1 - Curves.easeInCubic.transform(flight),
            ),
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_CelebrationPainter old) =>
      old.rays != rays || old.confetti != confetti;
}
