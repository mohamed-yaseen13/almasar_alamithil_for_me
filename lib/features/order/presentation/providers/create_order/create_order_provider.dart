import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/duration_formatter.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/usecases/order_use_cases.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CreateOrderProvider extends ChangeNotifier {
  DateTime? deliveryDate;
  String? deliveryTime;
  String? deliveryTimeRaw;
  final formKey = GlobalKey<FormState>();
  List<TextFieldModel> orderInputs = [];
  List<TextFieldModel> orderInputs2 = [];
  bool isAcceptTerms = false;

  OrderUseCases useCase;
  CreateOrderProvider(this.useCase);
  OrderEntity? order;

  void rebuild() {
    notifyListeners();
  }

  num? subtotal;
  num? baseRental;
  num openKilometerTotal = 0;
  num childSeatTotal = 0;
  num addonsTotal = 0;
  bool openKilometer = false;
  bool childSeat = false;
  num? discount;
  num? tax;
  num? deliveryCost;
  num? total;
  num? totalPerDay;

  void calculatePrices() {
    if (rentPeriodProvider.selectedPeriod != null) {
      CarEntity car = Constants.globalContext()
          .read<CarDetailsProvider>()
          .data!;
      final duration = rentPeriodProvider.value();
      baseRental = car.finalPrice * duration;
      final settingsEntity = settingsProvider.data!;
      openKilometerTotal = openKilometer
          ? settingsEntity.openKilometerPrice * duration
          : 0;
      childSeatTotal = childSeat ? settingsEntity.childSeatPrice * duration : 0;
      addonsTotal = openKilometerTotal + childSeatTotal;
      subtotal = baseRental! + addonsTotal;
      if (couponProvider.data != null) {
        discount = couponProvider.data!.discount;
      }
      tax = (subtotal! - (discount ?? 0)) * (settingsEntity.tax / 100);
      deliveryCost = 0;
      if (branchSelectorProvider.selectedEntity == null) {
        deliveryCost = settingsEntity.delivery ?? 0;
      }

      total = subtotal! + tax! - (discount ?? 0) + (deliveryCost ?? 0);

      totalPerDay = total! / rentPeriodProvider.value();
    }

    notifyListeners();
  }

  String get rentDuration {
    final value = rentPeriodProvider.value();
    final type = Constants.globalContext()
        .read<CarDetailsProvider>()
        .data!
        .type;
    return rentPeriodProvider.selectedPeriod != null
        ? "(${ArabicPeriodFormatter.format(type, value)})"
        : '';
  }

  String get rentPriceString {
    return "${LanguageProvider.translate('car', 'rent_price')} $rentDuration";
  }

  TextStyle get style {
    return Constants.globalContext().text.bodyMedium!;
  }

  String getString(num value, {bool isDiscount = false}) {
    return "${isDiscount ? '-' : ''}${value.toStringAsFixed(2)} {currency}";
  }

  List<Map<String, dynamic>> get createOrderList {
    return [
      {
        'text': rentPriceString,
        "value": getString(baseRental ?? 0),
        "style": style,
      },
      if (openKilometer)
        {
          'text':
              '${LanguageProvider.translate('car', 'open_kilometer')} '
              '(${settingsProvider.data!.openKilometerPrice.toStringAsFixed(2)} × ${rentPeriodProvider.value()})',
          "value": getString(openKilometerTotal),
          "style": style,
        },
      if (childSeat)
        {
          'text':
              '${LanguageProvider.translate('car', 'child_seat')} '
              '(${settingsProvider.data!.childSeatPrice.toStringAsFixed(2)} × ${rentPeriodProvider.value()})',
          "value": getString(childSeatTotal),
          "style": style,
        },
      if (addonsTotal > 0)
        {
          'text': LanguageProvider.translate('car', 'addons_total'),
          "value": getString(addonsTotal),
          "style": style,
        },
      if (couponProvider.data != null)
        {
          'text': LanguageProvider.translate('car', 'discount'),
          "value": getString(discount!, isDiscount: true),
          "style": style.copyWith(color: Color(0xFF16A34A)),
        },
      {
        'text': LanguageProvider.translate(
          'order',
          'tax',
        ).replaceAll('*num*', settingsProvider.data!.tax.toString()),
        "value": getString(tax ?? 0),
        "style": style,
      },
      if (deliveryCost != null && deliveryCost! > 0)
        {
          'text': LanguageProvider.translate('car', 'delivery_cost'),
          'value': getString(deliveryCost!),
          'style': style,
        },
      {
        'text': LanguageProvider.translate('car', 'total'),
        "value": getString(total ?? 0),
        "style": style.copyWith(fontSize: 16.sp, color: Color(0xFF1A1C1E)),
      },
    ];
  }

  // providers Manager
  final rentPeriodProvider = Constants.globalContext()
      .read<RentPeriodProvider>();
  final couponProvider = Constants.globalContext().read<CouponProvider>();
  final addressSelectorProvider = Constants.globalContext()
      .read<AddressSelectorProvider>();
  final stationSelectorProvider = Constants.globalContext()
      .read<StationSelectorProvider>();
  final branchSelectorProvider = Constants.globalContext()
      .read<BranchSelectorProvider>();
  final profileProvider = Constants.globalContext().read<ProfileProvider>();
  final otpProvider = Constants.globalContext().read<OtpProvider>();
  final paymentMethodProvider = Constants.globalContext()
      .read<PaymentMethodProvider>();
  final settingsProvider = Constants.globalContext().read<SettingsProvider>();
}
