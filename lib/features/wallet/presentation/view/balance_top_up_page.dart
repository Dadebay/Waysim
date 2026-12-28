import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/localization/failure_localizer.dart';
import '../../../../core/services/store_purchases.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/success_check.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../config/presentation/cubit/config_cubit.dart';
import '../cubit/top_up_cubit.dart';
import '../cubit/wallet_cubit.dart';

class BalanceTopUpPage extends StatelessWidget {
  const BalanceTopUpPage({super.key, this.initialCents});

  final int? initialCents;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<TopUpCubit>(param1: initialCents)..initialize(),
    child: const _View(),
  );
}

class _View extends StatefulWidget {
  const _View();

  @override
  State<_View> createState() => _ViewState();
}

class _ViewState extends State<_View> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();

    _lifecycle = AppLifecycleListener(
      onResume: () => context.read<TopUpCubit>().setVisible(true),
      onPause: () => context.read<TopUpCubit>().setVisible(false),
      onInactive: () => context.read<TopUpCubit>().setVisible(false),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phase = context.select((TopUpCubit c) => c.state.phase);
    final l10n = context.l10n;
    final c = context.colors;

    return PopScope(
      canPop: true,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: l10n.searchBack,
            onPressed: () => context.pop(phase == TopUpPhase.credited),
            icon: HugeIcon(icon: AppIcons.back, size: 24, color: c.textPrimary),
          ),
          title: Text(l10n.topUpTitle, style: context.text.h2),
          centerTitle: true,
        ),
        body: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: switch (phase) {
              TopUpPhase.form ||
              TopUpPhase.buying => const _Form(key: ValueKey('form')),
              TopUpPhase.paying => const _Paying(key: ValueKey('paying')),
              TopUpPhase.credited => const _Credited(key: ValueKey('ok')),
            },
          ),
        ),
      ),
    );
  }
}

class _Form extends StatelessWidget {
  const _Form({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    final state = context.watch<TopUpCubit>().state;
    final cubit = context.read<TopUpCubit>();
    final config = context.watch<ConfigCubit>().state;
    final balance = context.watch<WalletCubit>().state.balance;
    final selected = state.selected;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.page),
            children: [
              AppCard(
                color: c.primarySubtle,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xl,
                  vertical: AppSpacing.lg,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: c.background,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      alignment: Alignment.center,
                      child: HugeIcon(
                        icon: AppIcons.wallet,
                        size: 23,
                        color: c.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.topUpCurrentBalance,
                            style: context.text.bodySm.copyWith(
                              color: c.textSecondary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            balance?.format() ?? '—',
                            style: context.text.h1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(l10n.topUpChooseAmount, style: context.text.h3),
              const SizedBox(height: AppSpacing.md),
              if (state.loading)
                const SkeletonList(count: 3)
              else if (state.options.isEmpty)
                Text(
                  l10n.topUpUnavailable,
                  style: context.text.body.copyWith(color: c.textSecondary),
                )
              else
                for (final option in state.options)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _AmountCard(
                      option: option,
                      selected: option.id == selected?.id,
                      onTap: () => cubit.select(option),
                    ),
                  ),
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                color: c.surface,
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HugeIcon(
                      icon: AppIcons.info,
                      size: 18,
                      color: c.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.topUpNote,
                        style: context.text.caption.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (state.failure != null)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.md),
                  child: Text(
                    state.failure!.localize(l10n),
                    style: context.text.bodySm.copyWith(color: c.error),
                  ),
                ),
              if (config.maintenance)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: Text(
                    l10n.maintenanceBanner,
                    textAlign: TextAlign.center,
                    style: context.text.bodySm.copyWith(color: c.warning),
                  ),
                ),
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: c.background,
            border: Border(top: BorderSide(color: c.border)),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.page,
              AppSpacing.md,
              AppSpacing.page,
              AppSpacing.lg,
            ),
            child: AppButton(
              label: state.options.isEmpty && !state.loading
                  ? l10n.actionTryAgain
                  : selected == null
                  ? l10n.topUpTitle
                  : l10n.topUpButton(selected.credit.format(withCents: false)),
              loading: state.loading || state.phase == TopUpPhase.buying,
              onPressed: state.options.isEmpty
                  ? cubit.initialize
                  : selected != null && !config.maintenance
                  ? cubit.submit
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

class _AmountCard extends StatelessWidget {
  const _AmountCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final StoreTopUp option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final credit = option.credit.format(withCents: false);
    final price = context.l10n.topUpStorePrice(option.price);
    return Semantics(
      button: true,
      selected: selected,
      label: '$credit. $price',
      excludeSemantics: true,
      child: AppCard(
        selected: selected,
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Text(
                credit,
                style: context.text.h2.copyWith(
                  color: selected ? c.primary : c.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Flexible(
              child: Text(
                price,
                textAlign: TextAlign.end,
                style: context.text.bodySm.copyWith(color: c.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Paying extends StatelessWidget {
  const _Paying({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    final state = context.watch<TopUpCubit>().state;
    final waiting = !state.slow;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.page),
      child: Column(
        children: [
          const Spacer(),
          SizedBox.square(
            dimension: 64,
            child: waiting
                ? const CircularProgressIndicator(strokeWidth: 4)
                : HugeIcon(icon: AppIcons.info, size: 56, color: c.primary),
          ),
          const SizedBox(height: AppSpacing.xxl),
          Text(
            waiting ? l10n.cardWaitingTitle : l10n.cardProcessingTitle,
            style: context.text.h2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            waiting ? l10n.cardWaitingBody : l10n.cardProcessingBody,
            style: context.text.body.copyWith(color: c.textSecondary),
            textAlign: TextAlign.center,
          ),
          const Spacer(),
          if (!waiting)
            AppButton(
              label: l10n.actionDone,
              onPressed: () => context.pop(false),
            ),
        ],
      ),
    );
  }
}

class _Credited extends StatelessWidget {
  const _Credited({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    final state = context.read<TopUpCubit>().state;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.page),
      child: Column(
        children: [
          const Spacer(),
          const SuccessCheck(key: ValueKey('top-up-success-check')),
          const SizedBox(height: AppSpacing.xxl),
          Text(
            l10n.topUpDoneTitle,
            style: context.text.h1,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.topUpDoneBody(state.selected!.credit.format()),
            style: context.text.body.copyWith(color: c.textSecondary),
            textAlign: TextAlign.center,
          ),
          const Spacer(),
          AppButton(label: l10n.actionDone, onPressed: () => context.pop(true)),
        ],
      ),
    );
  }
}
