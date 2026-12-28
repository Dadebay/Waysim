import 'package:equatable/equatable.dart';

import '../../../core/utils/formatters/money.dart';
import '../../catalog/domain/entities/esim_package.dart';
import '../domain/entities/order_entities.dart';

class PurchaseSubject extends Equatable {
  const PurchaseSubject({
    required this.package,
    required this.title,
    required this.planLine,
    this.flagCode,
    this.esimId,
    this.extras = const OrderExtras(),
    this.quote,
  });

  final EsimPackage package;

  final String title;

  final String planLine;

  final String? flagCode;

  final String? esimId;

  final OrderExtras extras;

  /// The server's quote for [extras].
  final OrderQuote? quote;

  bool get isTopUp => esimId != null;

  /// Before coins, both eSIMs of an `alsoGift` included.
  Money get total => quote?.amount ?? package.price;

  PurchaseSubject withOrder(OrderExtras extras, OrderQuote quote) =>
      PurchaseSubject(
        package: package,
        title: title,
        planLine: planLine,
        flagCode: flagCode,
        esimId: esimId,
        extras: extras,
        quote: quote,
      );

  @override
  List<Object?> get props => [
    package,
    title,
    planLine,
    flagCode,
    esimId,
    extras,
    quote,
  ];
}
