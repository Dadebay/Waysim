import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/auth_gate.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/bloc/async_cubit.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/motion.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';

/// Way Coin is shown to this user; false leaves the app as it always was.
bool rewardsEnabled(BuildContext context) => context.select<AuthCubit, bool>(
  (cubit) => cubit.state.user?.rewards.enabled ?? false,
);

/// Guards a program screen reached by a link or a push: a guest signs in first,
/// an account without the program goes Home.
class RewardsGate extends StatefulWidget {
  const RewardsGate({super.key, required this.child});

  final Widget child;

  @override
  State<RewardsGate> createState() => _RewardsGateState();
}

class _RewardsGateState extends State<RewardsGate> {
  bool _askedSignIn = false;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthCubit>().state;
    if (auth.user?.rewards.enabled ?? false) return widget.child;
    if (auth.status != AuthStatus.unknown &&
        (ModalRoute.of(context)?.isCurrent ?? true)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _leave());
    }
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }

  Future<void> _leave() async {
    if (!mounted) return;
    final auth = context.read<AuthCubit>().state;
    if (auth.user?.rewards.enabled ?? false) return;
    if (!auth.isSignedIn && !_askedSignIn) {
      _askedSignIn = true;
      final router = GoRouter.of(context);
      if (await requireSignIn(context) || !mounted) return;
      router.go(AppRoute.home.path);
      return;
    }
    context.go(AppRoute.home.path);
  }
}

class ProgramAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProgramAppBar({super.key, required this.title, this.actions});

  final String title;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AppBar(
      backgroundColor: c.surface,
      leading: IconButton(
        tooltip: context.l10n.searchBack,
        onPressed: () =>
            context.canPop() ? context.pop() : context.go(AppRoute.home.path),
        icon: HugeIcon(icon: AppIcons.back, size: 24, color: c.textPrimary),
      ),
      title: Text(title, style: context.text.h2),
      centerTitle: true,
      actions: actions,
    );
  }
}

/// A screen over one `AsyncCubit`: loading, error with retry, pull to refresh.
class LoadedPage<T> extends StatelessWidget {
  const LoadedPage({
    super.key,
    required this.create,
    required this.title,
    required this.children,
    this.actions,
  });

  final AsyncCubit<T> Function() create;
  final String title;
  final List<Widget> Function(BuildContext context, T data) children;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) => BlocProvider<AsyncCubit<T>>(
    create: (_) => create()..load(),
    child: Scaffold(
      backgroundColor: context.colors.surface,
      appBar: ProgramAppBar(title: title, actions: actions),
      body: BlocBuilder<AsyncCubit<T>, AsyncState<T>>(
        builder: (context, state) => switch (state) {
          AsyncLoading() => const Padding(
            padding: EdgeInsets.all(AppSpacing.page),
            child: Skeleton(child: SkeletonBox(height: 220, radius: 22)),
          ),
          AsyncFailure(:final failure) => ErrorView(
            failure: failure,
            onRetry: () => context.read<AsyncCubit<T>>().load(),
          ),
          AsyncData(:final data) => Appear(
            child: RefreshIndicator(
              onRefresh: () => context.read<AsyncCubit<T>>().load(silent: true),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppSpacing.page),
                children: children(context, data),
              ),
            ),
          ),
        },
      ),
    ),
  );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xl, bottom: AppSpacing.sm),
    child: Semantics(header: true, child: Text(text, style: context.text.h3)),
  );
}

/// Icon, two lines and an optional value; the row of every program list.
class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    this.icon,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final AppIconData? icon;
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Row(
            children: [
              if (leading != null || icon != null) ...[
                leading ?? HugeIcon(icon: icon!, size: 24, color: c.primary),
                const SizedBox(width: AppSpacing.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.text.bodyMed),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: context.text.bodySm.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppSpacing.sm),
                trailing!,
              ],
              if (onTap != null) ...[
                const SizedBox(width: AppSpacing.sm),
                HugeIcon(
                  icon: AppIcons.chevronRight,
                  size: 18,
                  color: c.textSecondary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Color wrapColor(BuildContext context, String? wrap) => switch (wrap) {
  'gold' => AppColors.brandAccent,
  'sky' => const Color(0xFF5BB8F0),
  _ => context.colors.primary,
};

/// The gift box: a still picture in the paper's colour.
class GiftArt extends StatelessWidget {
  const GiftArt({super.key, this.wrap, this.size = 120});

  final String? wrap;
  final double size;

  @override
  Widget build(BuildContext context) => _RewardArt(
    'gift_${const {'gold', 'sky'}.contains(wrap) ? wrap : 'blue'}',
    size,
  );
}

/// The metal pin of a level, 1 to 10.
class LevelBadge extends StatelessWidget {
  const LevelBadge(
    this.level, {
    super.key,
    this.locked = false,
    this.size = 44,
  });

  final int level;
  final bool locked;
  final double size;

  @override
  Widget build(BuildContext context) =>
      _RewardArt('level_${level.clamp(1, 10)}${locked ? '_locked' : ''}', size);
}

class CoinIcon extends StatelessWidget {
  const CoinIcon({super.key, this.size = 28});

  final double size;

  @override
  Widget build(BuildContext context) => _RewardArt('coin', size);
}

class _RewardArt extends StatelessWidget {
  const _RewardArt(this.name, this.size);

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/rewards/$name.svg',
    width: size,
    height: size,
    excludeFromSemantics: true,
  );
}
