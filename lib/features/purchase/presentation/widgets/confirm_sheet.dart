import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/utils/formatters/money.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/country_row.dart';
import '../../../../core/widgets/flag_icon.dart';
import '../../../wallet/presentation/cubit/wallet_cubit.dart';
import '../../../../core/bloc/async_cubit.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/localization/failure_localizer.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../friends/domain/entities/friends_entities.dart';
import '../../../friends/domain/repositories/friends_repository.dart';
import '../../../rewards/presentation/widgets/rewards_widgets.dart';
import '../../domain/entities/order_entities.dart';
import '../cubit/quote_cubit.dart';
import '../purchase_subject.dart';

sealed class ConfirmResult {
  const ConfirmResult();
}

class ConfirmPay extends ConfirmResult {
  const ConfirmPay({this.extras = const OrderExtras(), this.quote});

  final OrderExtras extras;

  /// Null without Way Coin: the plain package price applies.
  final OrderQuote? quote;
}

class ConfirmTopUp extends ConfirmResult {
  const ConfirmTopUp(this.missing);

  final Money missing;
}

Future<ConfirmResult?> showConfirmSheet(
  BuildContext context,
  PurchaseSubject subject, {
  QuoteCubit? quotes,
}) {
  final l10n = context.l10n;
  return showAppSheet<ConfirmResult>(
    context,
    title: l10n.confirmTitle,
    closeLabel: l10n.actionClose,
    builder: (_) => quotes == null
        ? _Confirm(subject: subject)
        : BlocProvider.value(
            value: quotes,
            child: _ProgramConfirm(subject: subject),
          ),
  );
}

class _Confirm extends StatelessWidget {
  const _Confirm({required this.subject});

  final PurchaseSubject subject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    final balance = context.watch<WalletCubit>().state.balance;
    final price = subject.package.price;
    final after = balance == null ? null : balance - price;
    final short = after != null && after.isNegative;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        0,
        AppSpacing.page,
        AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Item(subject),
          const SizedBox(height: AppSpacing.lg),
          _Line(l10n.confirmPrice, price.format()),
          const SizedBox(height: AppSpacing.sm),
          _Line(l10n.confirmBalanceNow, balance?.format() ?? '—'),
          const SizedBox(height: AppSpacing.sm),
          Divider(color: c.border),
          const SizedBox(height: AppSpacing.sm),
          _Line(
            l10n.confirmBalanceAfter,
            after?.format() ?? '—',
            strong: true,
            color: short ? c.error : null,
          ),
          const SizedBox(height: AppSpacing.lg),
          if (short) ...[
            DecoratedBox(
              decoration: BoxDecoration(
                color: c.errorSubtle,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HugeIcon(icon: AppIcons.error, size: 20, color: c.error),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.insufficientTitle,
                            style: context.text.bodyMed.copyWith(
                              color: c.errorText,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            l10n.insufficientBody((-after).format()),
                            style: context.text.bodySm.copyWith(
                              color: c.errorText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: l10n.insufficientAction((-after).format()),
              onPressed: () => Navigator.of(context).pop(ConfirmTopUp(-after)),
            ),
          ] else ...[
            Text(
              l10n.confirmConsent,
              style: context.text.caption.copyWith(color: c.textSecondary),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: l10n.confirmPay(price.format()),

              onPressed: balance == null
                  ? null
                  : () => Navigator.of(context).pop(const ConfirmPay()),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item(this.subject);

  final PurchaseSubject subject;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            subject.flagCode == null
                ? const RegionIcon(size: 40)
                : FlagIcon(subject.flagCode!, size: 40),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(subject.title, style: context.text.h3),
                  Text(
                    subject.planLine,
                    style: context.text.bodySm.copyWith(color: c.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, {this.strong = false, this.color});

  final String label;
  final String value;
  final bool strong;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final weight = strong ? FontWeight.w700 : FontWeight.w500;
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: context.text.bodyMed.copyWith(
              color: strong ? c.textPrimary : c.textSecondary,
              fontWeight: weight,
            ),
          ),
        ),
        Text(
          value,
          style: context.text.bodyMed.copyWith(
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}

enum _For { me, friend, both }

/// The Way Coin checkout: every number on it comes from the server's quote.
class _ProgramConfirm extends StatefulWidget {
  const _ProgramConfirm({required this.subject});

  final PurchaseSubject subject;

  @override
  State<_ProgramConfirm> createState() => _ProgramConfirmState();
}

class _ProgramConfirmState extends State<_ProgramConfirm> {
  static const _wraps = ['blue', 'gold', 'sky'];

  late final QuoteCubit _quotes = context.read<QuoteCubit>();
  late final _message = TextEditingController(text: _initial?.message);
  late _For _for = _quotes.extras.gift != null
      ? _For.friend
      : _quotes.extras.alsoGift != null
      ? _For.both
      : _For.me;
  late String? _to = _initial?.to;
  late String _wrap = _initial?.wrap ?? _wraps.first;
  late bool _useCoins = _quotes.extras.coins > 0;
  late int _balance =
      context.read<AuthCubit>().state.user?.rewards.coinBalance ?? 0;
  List<Friend>? _friends;
  bool _friendsFailed = false;

  GiftRequest? get _initial => _quotes.extras.gift ?? _quotes.extras.alsoGift;

  @override
  void initState() {
    super.initState();
    _quotes.load();
    _loadFriends();
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _loadFriends() async {
    setState(() => _friendsFailed = false);
    final result = await getIt<FriendsRepository>().overview();
    if (!mounted) return;
    setState(() {
      _friends = result.dataOrNull?.friends;
      _friendsFailed = _friends == null;
    });
  }

  OrderExtras get _extras {
    final to = _to;
    final message = _message.text.trim();
    final gift = _for == _For.me || to == null
        ? null
        : GiftRequest(
            to: to,
            wrap: _wrap,
            message: message.isEmpty ? null : message,
          );
    return OrderExtras(
      coins: _useCoins ? _balance : 0,
      gift: _for == _For.friend ? gift : null,
      alsoGift: _for == _For.both ? gift : null,
    );
  }

  void _change(VoidCallback update) {
    setState(update);
    _quotes.load(_extras);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    final state = context.watch<QuoteCubit>().state;
    final quote = state.dataOrNull;
    if (quote != null) _balance = quote.coinBalance;
    final needsFriend = _for != _For.me && _to == null;
    final ready = needsFriend ? null : quote;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        0,
        AppSpacing.page,
        AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Item(widget.subject),
          const SizedBox(height: AppSpacing.sm),
          for (final (mode, label) in [
            (_For.friend, l10n.checkoutForFriend),
            (_For.both, l10n.checkoutOneMore),
          ])
            SwitchListTile.adaptive(
              key: ValueKey('checkout-${mode.name}'),
              contentPadding: EdgeInsets.zero,
              title: Text(label, style: context.text.bodyMed),
              value: _for == mode,
              onChanged: (on) => _change(() => _for = on ? mode : _For.me),
            ),
          if (_for != _For.me) ..._gift(context),
          if (_balance > 0)
            SwitchListTile.adaptive(
              key: const ValueKey('checkout-coins'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n.checkoutUseCoins(
                  _useCoins && quote != null ? quote.coinsSpent : _balance,
                ),
                style: context.text.bodyMed,
              ),
              subtitle: _useCoins && quote != null
                  ? Text(
                      l10n.checkoutCoinsCover(
                        quote.coinsValue.format(),
                        quote.amount.format(),
                      ),
                    )
                  : null,
              value: _useCoins,
              onChanged: (on) => _change(() => _useCoins = on),
            ),
          const SizedBox(height: AppSpacing.sm),
          if (state case AsyncFailure(:final failure)) ...[
            Text(
              failure.localize(l10n),
              style: context.text.bodySm.copyWith(color: c.errorText),
            ),
            AppButton(
              label: l10n.actionRetry,
              variant: AppButtonVariant.ghost,
              size: AppButtonSize.sm,
              onPressed: _quotes.load,
            ),
          ],
          if (ready != null) ..._numbers(context, ready),
          const SizedBox(height: AppSpacing.lg),
          if (ready != null && !ready.enoughBalance)
            AppButton(
              key: const ValueKey('checkout-top-up'),
              label: l10n.insufficientAction(
                (ready.cash - ready.balance).format(),
              ),
              onPressed: () {
                // Paper and message do not reload the quote, so keep them here.
                _quotes.extras = _extras;
                Navigator.of(
                  context,
                ).pop(ConfirmTopUp(ready.cash - ready.balance));
              },
            )
          else ...[
            Text(
              l10n.confirmConsent,
              style: context.text.caption.copyWith(color: c.textSecondary),
            ),
            const SizedBox(height: AppSpacing.md),
            AppButton(
              key: const ValueKey('checkout-pay'),
              label: ready == null
                  ? l10n.actionContinue
                  : ready.cash.isZero && ready.coinsSpent > 0
                  ? l10n.checkoutPayCoins(ready.coinsSpent)
                  : l10n.confirmPay(ready.cash.format()),
              loading: !needsFriend && state is AsyncLoading,
              onPressed: ready == null
                  ? null
                  : () => Navigator.of(
                      context,
                    ).pop(ConfirmPay(extras: _extras, quote: ready)),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  List<Widget> _gift(BuildContext context) {
    final l10n = context.l10n;
    final friends = _friends;
    if (_friendsFailed) {
      return [
        AppButton(
          label: l10n.actionRetry,
          variant: AppButtonVariant.ghost,
          size: AppButtonSize.sm,
          onPressed: _loadFriends,
        ),
      ];
    }
    if (friends == null) {
      return const [Center(child: CircularProgressIndicator())];
    }
    if (friends.isEmpty) {
      return [
        Text(l10n.checkoutNoFriends, style: context.text.bodySm),
        AppButton(
          label: l10n.addFriend,
          variant: AppButtonVariant.secondary,
          size: AppButtonSize.sm,
          onPressed: () {
            final router = GoRouter.of(context);
            Navigator.of(context).pop();
            router.push(AppRoute.addFriend.path);
          },
        ),
      ];
    }
    return [
      Text(l10n.checkoutChooseFriend, style: context.text.bodySm),
      const SizedBox(height: AppSpacing.sm),
      Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final friend in friends)
            Semantics(
              selected: _to == friend.person.id,
              child: AppButton(
                label: friend.person.nickname,
                size: AppButtonSize.sm,
                expand: false,
                variant: _to == friend.person.id
                    ? AppButtonVariant.primary
                    : AppButtonVariant.secondary,
                onPressed: () => _change(() => _to = friend.person.id),
              ),
            ),
        ],
      ),
      const SizedBox(height: AppSpacing.sm),
      Row(
        children: [
          for (final (i, wrap) in _wraps.indexed)
            Semantics(
              button: true,
              selected: _wrap == wrap,
              label: l10n.giftPaper(i + 1),
              child: InkResponse(
                onTap: () => setState(() => _wrap = wrap),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: wrapColor(context, wrap),
                      shape: BoxShape.circle,
                      border: Border.all(
                        width: 3,
                        color: _wrap == wrap
                            ? context.colors.textPrimary
                            : Colors.transparent,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      AppTextField(
        label: l10n.giftMessage,
        controller: _message,
        maxLength: 140,
        textCapitalization: TextCapitalization.sentences,
      ),
      const SizedBox(height: AppSpacing.sm),
    ];
  }

  List<Widget> _numbers(BuildContext context, OrderQuote quote) {
    final l10n = context.l10n;
    final c = context.colors;
    final gifts = quote.items.where((i) => i.kind == QuoteItemKind.gift);
    final notes = <(String, bool)>[
      for (final gift in gifts)
        if (gift.esimSupported == false)
          (l10n.checkoutNoEsim(gift.to?.nickname ?? l10n.someFriend), true),
      if (quote.coinsSpent > 0)
        (l10n.ruleOrder, false)
      else ...[
        if (quote.items.any((i) => i.levelStep))
          (l10n.checkoutLevelStep, false),
        for (final gift in gifts)
          if (gift.giftCoins > 0)
            (
              l10n.giftCoinsWhenInstalled(
                l10n.coinsCount(gift.giftCoins),
                gift.to?.nickname ?? l10n.someFriend,
              ),
              false,
            ),
        if (quote.items.any((i) => i.tooCheap)) (l10n.checkoutTooCheap, false),
      ],
    ];
    Widget line(String label, String value, {bool strong = false}) => Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: _Line(label, value, strong: strong),
    );
    return [
      for (final item in quote.items)
        line(
          item.kind == QuoteItemKind.gift
              ? l10n.checkoutGiftLine(item.to?.nickname ?? l10n.someFriend)
              : l10n.checkoutYourEsim,
          item.amount.format(),
        ),
      if (quote.coinsSpent > 0)
        line(
          l10n.coinsCount(quote.coinsSpent),
          '-${quote.coinsValue.format()}',
        ),
      line(l10n.checkoutToPay, quote.cash.format(), strong: true),
      line(l10n.confirmBalanceNow, quote.balance.format()),
      if (quote.enoughBalance)
        line(l10n.confirmBalanceAfter, (quote.balance - quote.cash).format()),
      for (final (text, warning) in notes)
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.sm),
          child: Text(
            text,
            style: context.text.bodySm.copyWith(
              color: warning ? c.errorText : c.textSecondary,
            ),
          ),
        ),
    ];
  }
}
