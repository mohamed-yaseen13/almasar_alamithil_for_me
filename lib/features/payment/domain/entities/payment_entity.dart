import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/rent_period_entity.dart';

class PaymentEntity {
  RentPeriodEntity rentPeriod;
  double rentPrice;
  double discount;
  double tax;
  double additionsCost;

  PaymentEntity({
    required this.rentPeriod,
    required this.rentPrice,
    required this.discount,
    required this.tax,
    required this.additionsCost,
  });

  double get total {
    return rentPrice * rentPeriod.value - discount;
  }

  double get totalPerDay {
    return total / rentPeriod.value;
  }

  String get currencyString {
    return LanguageProvider.translate('car', 'currency');
  }

  String get rentPriceString {
    return "${LanguageProvider.translate('car', 'rent_price')} (${LanguageProvider.translate('rent_periods', rentPeriod.name)})";
  }

  String getString(double value, {bool isDiscount = false}) {
    return "${isDiscount ? '-' : ''}$value $currencyString";
  }

  String get totalString {
    return "${LanguageProvider.translate('order', 'total')} ${getString(total)}";
  }
}
