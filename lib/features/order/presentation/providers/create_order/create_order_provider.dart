import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/usecases/order_use_cases.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CreateOrderProvider extends ChangeNotifier {
  DateTime? deliveryDate;
  String? deliveryTime;
  String? deliveryTimeRaw;
  final formKey = GlobalKey<FormState>();
  List<TextFieldModel> orderInputs = [];
  List<TextFieldModel> orderinputs2 = [];
  bool isAcceptTerms = false;

  late CarEntity car;
  OrderUseCases useCase;
  CreateOrderProvider(this.useCase);
  OrderEntity? order;

  void rebuild() {
    notifyListeners();
  }

  double? subtotal;
  double? discout;
  double? tax;
  double? total;
  double? totalPerDay;

  void calculatePrices() {
    if (rentPeriodProvider.selectedPeriod != null) {
      subtotal = car.finalPrice.toDouble() * rentPeriodProvider.value();
      tax = subtotal! * 0.15;
      total = subtotal! + tax! - (discout ?? 0);
      if (Constants.globalContext()
              .read<BranchSelectorProvider>()
              .selectedEntity ==
          null) {
        total = total! + 50;
      }
      totalPerDay = total! / rentPeriodProvider.value();
    }
    if (couponProvider.data != null) {
      discout = couponProvider.data!.discount.toDouble();
    }

    notifyListeners();
  }

  final rentPeriodProvider = Constants.globalContext()
      .read<RentPeriodProvider>();

  final couponProvider = Constants.globalContext().read<CouponProvider>();

  String get rentDuration {
    return rentPeriodProvider.selectedPeriod != null
        ? "(${LanguageProvider.translate('rent_periods', rentPeriodProvider.value() > 1 ? '${rentPeriodProvider.value()}_day' : "day")})"
        : '';
  }

  String get rentPriceString {
    return "${LanguageProvider.translate('car', 'rent_price')} $rentDuration";
  }

  TextStyle get style {
    return Constants.globalContext().text.bodyMedium!;
  }

  String getString(double value, {bool isDiscount = false}) {
    return "${isDiscount ? '-' : ''}${value.toStringAsFixed(2)} {currency}";
  }

  List<Map<String, dynamic>> get createOrderList {
    return [
      {
        'text': rentPriceString,
        "value": getString(subtotal ?? 0),
        "style": style,
      },
      if (couponProvider.data != null)
        {
          'text': LanguageProvider.translate('car', 'discount'),
          "value": getString(discout!, isDiscount: true),
          "style": style.copyWith(color: Color(0xFF16A34A)),
        },
      {
        'text': LanguageProvider.translate('order', 'tax'),
        "value": getString(tax ?? 0),
        "style": style,
      },
      if (Constants.globalContext()
              .read<BranchSelectorProvider>()
              .selectedEntity ==
          null)
        {
          'text': LanguageProvider.translate('car', 'delivery_cost'),
          'value': getString(50), // todo get tis from settings
          'style': style,
        },
      {
        'text': LanguageProvider.translate('car', 'total'),
        "value": getString(total ?? 0),
        "style": style.copyWith(fontSize: 16.sp, color: Color(0xFF1A1C1E)),
      },
    ];
  }
}
