import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/utils/formatters/labels.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/motion.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/rewards_entities.dart';
import '../widgets/rewards_widgets.dart';

class AchievementsPage extends StatelessWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    return LoadedPage<RewardsSummary>(
      title: l10n.achievements,
      create: () => getIt(),
      children: (context, data) {
        final level = data.level;
        final need = level.nextNeed;
        final ends = data.season.endsAt;
        return [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.levelLabel(level.level),
                            style: context.text.bodySm,
                          ),
                          Text(level.name, style: context.text.h1),
                        ],
                      ),
                    ),
                    LevelBadge(level.level, size: 72),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                GrowingBar(
                  level.top || need == null || need == 0
                      ? 1
                      : level.count / need,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  level.top || level.next == null
                      ? l10n.levelTop
                      : l10n.levelToNext(level.next!, level.left ?? 0),
                  style: context.text.bodySm.copyWith(color: c.textSecondary),
                ),
                if (ends != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.seasonEnds(
                      l10n.longDate(ends),
                      l10n.durationDays(data.season.daysLeft),
                    ),
                    style: context.text.bodySm,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            onTap: () => context.push(AppRoute.coins.path),
            child: InfoRow(
              leading: const CoinIcon(size: 32),
              title: l10n.coinsCount(data.coins.balance),
              subtitle: '= ${data.coins.value.format()}',
              trailing: HugeIcon(
                icon: AppIcons.chevronRight,
                size: 18,
                color: c.textSecondary,
              ),
            ),
          ),
          SectionTitle(l10n.myTickets),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (data.latestTickets.isEmpty)
                  Text(l10n.ticketsEmpty, style: context.text.bodySm)
                else
                  for (final ticket in data.latestTickets.take(3))
                    TicketRow(ticket),
                const SizedBox(height: AppSpacing.sm),
                AppButton(
                  label: l10n.allTickets,
                  size: AppButtonSize.md,
                  variant: AppButtonVariant.secondary,
                  onPressed: () => context.push(AppRoute.tickets.path),
                ),
              ],
            ),
          ),
          SectionTitle(l10n.levelsTitle),
          AppCard(
            child: Column(
              children: [
                for (final step in data.levels)
                  InfoRow(
                    leading: LevelBadge(step.level, locked: !step.reached),
                    onTap: () => _showLevel(context, step, data),
                    title: '${step.level}. ${step.name}',
                    subtitle: l10n.levelNeed(step.need),
                    trailing: step.coins == 0
                        ? null
                        : StatusBadge(
                            label: '+${l10n.coinsCount(step.coins)}',
                            tone: step.reached
                                ? StatusTone.success
                                : StatusTone.neutral,
                          ),
                  ),
              ],
            ),
          ),
          SectionTitle(l10n.rulesTitle),
          _Rules(data.rules),
        ];
      },
    );
  }
}

Future<void> _showLevel(
  BuildContext context,
  LevelStep step,
  RewardsSummary data,
) {
  final l10n = context.l10n;
  final reachedAt = step.reachedAt;
  return showAppSheet<void>(
    context,
    title: '${l10n.levelLabel(step.level)}: ${step.name}',
    closeLabel: l10n.actionClose,
    builder: (sheet) => SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        0,
        AppSpacing.page,
        AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: LevelBadge(step.level, locked: !step.reached, size: 112),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.levelNeed(step.need),
            style: context.text.h3,
            textAlign: TextAlign.center,
          ),
          if (step.reached && reachedAt != null)
            Text(
              l10n.longDate(reachedAt),
              style: context.text.bodySm,
              textAlign: TextAlign.center,
            ),
          if (!step.reached && step.need > 0) ...[
            const SizedBox(height: AppSpacing.md),
            GrowingBar(data.level.count / step.need),
            const SizedBox(height: AppSpacing.sm),
            Text(
              '${data.level.count} / ${step.need}',
              style: context.text.bodySm,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.ruleLevel(data.rules.levelMin.format()),
              style: context.text.bodySm,
              textAlign: TextAlign.center,
            ),
          ],
          if (step.coins > 0) ...[
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CoinIcon(),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  '+${l10n.coinsCount(step.coins)}',
                  style: context.text.h3.copyWith(
                    color: context.colors.successText,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    ),
  );
}

class _Rules extends StatelessWidget {
  const _Rules(this.rules);

  final RewardsRules rules;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lines = [
      l10n.ruleLevel(rules.levelMin.format()),
      l10n.ruleGift(l10n.coinsCount(rules.giftCoins), rules.giftMin.format()),
      l10n.ruleInvite(
        l10n.coinsCount(rules.refInviterCoins),
        l10n.coinsCount(rules.refInviteeCoins),
        rules.refMin.format(),
        rules.refPerYear,
      ),
      l10n.ruleCountry(
        l10n.coinsCount(rules.countryCoins),
        rules.countryMin.format(),
      ),
      l10n.ruleCoins(rules.coinValue.format()),
      if (!rules.coinOrderEarns) l10n.ruleOrder,
      l10n.ruleRefund,
      l10n.ruleReset,
    ];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Text(line, style: context.text.bodySm),
            ),
        ],
      ),
    );
  }
}

class TicketRow extends StatelessWidget {
  const TicketRow(this.ticket, {super.key});

  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final installed = ticket.installedAt;
    final from = ticket.giftFrom;
    return InfoRow(
      icon: AppIcons.qrCode,
      title: ticket.title,
      subtitle: [
        if (installed != null) l10n.longDate(installed),
        if (from != null) l10n.giftFrom(from.nickname),
      ].join(' · '),
    );
  }
}

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LoadedPage<TicketCollection>(
      title: l10n.myTickets,
      create: () => getIt(),
      children: (context, data) => [
        AppCard(
          child: Row(
            children: [
              _Stat('${data.trips}', l10n.statTrips),
              _Stat(
                data.unlimited > 0 && data.dataBytes == 0
                    ? l10n.dataUnlimited
                    : l10n.dataSize(data.dataBytes),
                l10n.statData,
              ),
              _Stat('${data.daysOnline}', l10n.statDays),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        for (final ticket in data.tickets) ...[
          AppCard(child: TicketRow(ticket)),
          const SizedBox(height: AppSpacing.md),
        ],
        Text(l10n.ticketsEmpty, style: context.text.bodySm),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        FittedBox(child: Text(value, style: context.text.h2)),
        Text(label, style: context.text.caption, textAlign: TextAlign.center),
      ],
    ),
  );
}

String _coinTitle(AppLocalizations l10n, CoinEntry entry) =>
    switch (entry.kind) {
      CoinKind.level => l10n.coinKindLevel,
      CoinKind.gift => l10n.coinKindGift,
      CoinKind.referralInviter ||
      CoinKind.referralInvitee => l10n.coinKindReferral,
      CoinKind.country => l10n.coinKindCountry,
      CoinKind.spend => l10n.coinKindSpend,
      CoinKind.spendReturn => l10n.coinKindReturn,
      CoinKind.clawback || CoinKind.refundCover => l10n.coinKindClawback,
      CoinKind.adjustment => l10n.coinKindAdjustment,
      CoinKind.unknown => entry.title,
    };

class CoinsPage extends StatelessWidget {
  const CoinsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    return LoadedPage<(RewardsSummary, List<CoinEntry>)>(
      title: 'Way Coin',
      create: () => getIt(),
      children: (context, data) {
        final (summary, entries) = data;
        return [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: CoinIcon(size: 88)),
                const SizedBox(height: AppSpacing.sm),
                CountUp(
                  summary.coins.balance,
                  builder: (shown) => Text(
                    l10n.coinsCount(shown),
                    style: context.text.display,
                    textAlign: TextAlign.center,
                  ),
                ),
                Text(
                  '= ${summary.coins.value.format()}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.ruleCoins(summary.rules.coinValue.format()),
                  style: context.text.caption.copyWith(color: c.textSecondary),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: l10n.coinSpend,
            onPressed: () => context.go(AppRoute.home.path),
          ),
          SectionTitle(l10n.coinHistory),
          if (entries.isEmpty)
            Text(l10n.coinHistoryEmpty, style: context.text.bodySm)
          else
            AppCard(
              child: Column(
                children: [
                  for (final entry in entries)
                    InfoRow(
                      leading: const CoinIcon(),
                      title: _coinTitle(l10n, entry),
                      subtitle: [
                        if (entry.friend != null) entry.friend!.nickname,
                        if (entry.createdAt != null)
                          l10n.longDate(entry.createdAt!),
                      ].join(' · '),
                      trailing: Text(
                        entry.coins > 0 ? '+${entry.coins}' : '${entry.coins}',
                        style: context.text.bodyMed.copyWith(
                          fontWeight: FontWeight.w700,
                          color: entry.coins > 0 ? c.successText : null,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ];
      },
    );
  }
}
