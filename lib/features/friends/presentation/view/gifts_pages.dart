import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/bloc/async_cubit.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/localization/failure_localizer.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/utils/formatters/labels.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/segmented_tabs.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../rewards/presentation/widgets/rewards_widgets.dart';
import '../../domain/entities/friends_entities.dart';
import '../../domain/repositories/friends_repository.dart';

StatusBadge? _status(AppLocalizations l10n, GiftStatus status) =>
    switch (status) {
      GiftStatus.pending => StatusBadge(
        label: l10n.giftStatusPending,
        tone: StatusTone.warning,
      ),
      GiftStatus.installed => StatusBadge(
        label: l10n.statusInstalled,
        tone: StatusTone.success,
      ),
      GiftStatus.failed => StatusBadge(
        label: l10n.statusFailed,
        tone: StatusTone.error,
      ),
      GiftStatus.refunded => StatusBadge(
        label: l10n.paymentRefunded,
        tone: StatusTone.neutral,
      ),
      GiftStatus.unknown => null,
    };

class GiftRow extends StatelessWidget {
  const GiftRow(this.gift, {super.key});

  final Gift gift;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = gift.friend?.nickname ?? l10n.someFriend;
    final date = gift.createdAt;
    return InfoRow(
      leading: GiftArt(wrap: gift.wrap, size: 44),
      title: gift.title,
      subtitle: [
        gift.direction == GiftDirection.sent
            ? l10n.giftTo(name)
            : l10n.giftFrom(name),
        if (date != null) l10n.shortDate(date),
      ].join(' · '),
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 132),
        child: _status(l10n, gift.status) ?? const SizedBox.shrink(),
      ),
      onTap: () => context.push(AppRoute.gift.withParams({'id': gift.id})),
    );
  }
}

class GiftsPage extends StatefulWidget {
  const GiftsPage({super.key});

  @override
  State<GiftsPage> createState() => _GiftsPageState();
}

class _GiftsPageState extends State<GiftsPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LoadedPage<List<Gift>>(
      title: l10n.myGifts,
      create: () => getIt(param1: GiftBox.all),
      children: (context, gifts) {
        final shown = [
          for (final gift in gifts)
            if ((gift.direction == GiftDirection.sent) == (_tab == 0)) gift,
        ];
        return [
          SegmentedTabs(
            labels: [l10n.giftsSent, l10n.giftsReceived],
            selectedIndex: _tab,
            onChanged: (i) => setState(() => _tab = i),
          ),
          const SizedBox(height: AppSpacing.md),
          if (shown.isEmpty)
            Text(l10n.giftsEmpty, textAlign: TextAlign.center)
          else
            AppCard(
              child: Column(
                children: [for (final gift in shown) GiftRow(gift)],
              ),
            ),
        ];
      },
    );
  }
}

/// A received gift is opened here; a sent one shows where it is.
class GiftPage extends StatelessWidget {
  const GiftPage({super.key, required this.id});

  final String id;

  Future<void> _openGift(BuildContext context) async {
    final cubit = context.read<AsyncCubit<Gift>>();
    final result = await getIt<FriendsRepository>().openGift(id);
    switch (result) {
      case Success(:final data):
        if (!cubit.isClosed) cubit.put(data);
      case Error(:final failure):
        if (context.mounted) {
          AppToast.show(context, failure.localize(context.l10n), isError: true);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    return LoadedPage<Gift>(
      title: l10n.myGifts,
      create: () => getIt(param1: id),
      children: (context, gift) {
        final sent = gift.direction == GiftDirection.sent;
        final name = gift.friend?.nickname ?? l10n.someFriend;
        final closed =
            !sent && gift.openedAt == null && gift.status == GiftStatus.pending;
        final esimId = gift.esimId;
        final status = _status(l10n, gift.status);
        return [
          Center(child: GiftArt(wrap: gift.wrap, size: 160)),
          const SizedBox(height: AppSpacing.lg),
          Text(
            sent ? l10n.giftTo(name) : l10n.giftSentYou(name),
            style: context.text.h2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          if (closed)
            AppButton(label: l10n.giftOpen, onPressed: () => _openGift(context))
          else ...[
            Text(
              gift.title,
              style: context.text.h3,
              textAlign: TextAlign.center,
            ),
            if (status != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Center(child: status),
            ],
            if (gift.message?.isNotEmpty ?? false) ...[
              const SizedBox(height: AppSpacing.md),
              AppCard(child: Text(gift.message!)),
            ],
            if (gift.coinsAwarded > 0) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                '+${l10n.coinsCount(gift.coinsAwarded)}',
                style: context.text.bodyMed.copyWith(color: c.successText),
                textAlign: TextAlign.center,
              ),
            ],
            if (sent && gift.amount != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(gift.amount!.format(), textAlign: TextAlign.center),
            ],
            if (!sent) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.giftDaysStart,
                style: context.text.bodySm.copyWith(color: c.textSecondary),
                textAlign: TextAlign.center,
              ),
              if (esimId != null) ...[
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: l10n.esimInstall,
                  onPressed: () =>
                      context.push(AppRoute.esim.withParams({'id': esimId})),
                ),
              ],
            ],
          ],
        ];
      },
    );
  }
}
