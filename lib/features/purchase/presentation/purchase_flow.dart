import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/auth_gate.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/di/injector.dart';
import '../../../core/services/analytics_service.dart';
import '../../../core/services/esim_compatibility.dart';
import '../../../core/services/esim_support_cubit.dart';
import '../../../core/utils/extensions/context_extensions.dart';
import '../../../core/widgets/app_toast.dart';
import '../../auth/presentation/cubit/auth_cubit.dart';
import '../../catalog/presentation/widgets/compat_banner.dart';
import '../../config/presentation/cubit/config_cubit.dart';
import '../../wallet/presentation/cubit/wallet_cubit.dart';
import '../domain/entities/order_entities.dart';
import 'cubit/quote_cubit.dart';
import 'purchase_subject.dart';
import 'widgets/confirm_sheet.dart';

/// The confirm sheet is not a route, so the reward screens watch this.
final checkoutSheetOpen = ValueNotifier(false);

/// Set while the catalog is open from a friend's profile: a checkout there
/// starts as a gift for them, until one is paid.
String? giftFriendId;

Future<bool> startPurchase(
  BuildContext context,
  PurchaseSubject subject,
) async {
  final l10n = context.l10n;
  final support = context.read<EsimSupportCubit>().state;
  final config = context.read<ConfigCubit>().state;

  if (config.maintenance) {
    AppToast.show(context, l10n.maintenanceBanner, isError: true);
    return false;
  }
  if (support != EsimSupport.yes && !await confirmBuyWithoutEsim(context)) {
    return false;
  }
  if (!context.mounted) return false;
  if (!await requireSignIn(context)) return false;
  if (!context.mounted) return false;

  unawaited(getIt<WalletCubit>().refresh());

  // Kept across a top-up detour, so the choices in the sheet survive it.
  final quotes =
      !subject.isTopUp &&
          (context.read<AuthCubit>().state.user?.rewards.enabled ?? false)
      ? getIt<QuoteCubit>(
          param1: subject.package.id,
          param2: subject.package.purchaseDays,
        )
      : null;

  if (giftFriendId case final id? when quotes != null) {
    quotes.extras = OrderExtras(gift: GiftRequest(to: id));
  }
  while (true) {
    if (!context.mounted) return false;
    checkoutSheetOpen.value = true;
    final ConfirmResult? result;
    try {
      result = await showConfirmSheet(context, subject, quotes: quotes);
    } finally {
      checkoutSheetOpen.value = false;
    }
    if (!context.mounted) return false;
    switch (result) {
      case ConfirmPay(:final extras, :final quote):
        giftFriendId = null;
        unawaited(quotes?.close());
        getIt<AnalyticsService>().startedCheckout(
          packageId: subject.package.id,
          price: quote?.amount ?? subject.package.price,
          addOn: subject.isTopUp,
        );
        final done = await context.push<bool>(
          AppRoute.purchase.path,
          extra: quote == null ? subject : subject.withOrder(extras, quote),
        );
        return done ?? false;
      case ConfirmTopUp(:final missing):
        final topped = await context.push<bool>(
          AppRoute.balanceTopUp.path,
          extra: missing.cents,
        );
        if (topped != true || !context.mounted) return false;

      case null:
        return false;
    }
  }
}
