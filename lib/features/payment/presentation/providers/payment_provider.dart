import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/rent_period_entity.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentProvider extends ChangeNotifier {
  PaymentEntity payment = PaymentEntity(
    rentPeriod: RentPeriodEntity(value: 3, id: 2, name: '3_day'),
    rentPrice: 2400,
    discount: 50,
    tax: 10,
    additionsCost: 195,
  );

  TextStyle get style {
    return Constants.globalContext().text.bodyMedium!;
  }
  // TODO change tax name and make it union take better one delete additions and add discount in summary
  List<Map<String, dynamic>> get createOrderList {
    return [
      {
        'text': payment.rentPriceString,
        "value": payment.getString(payment.rentPrice),
        "style": style,
      },
      {
        'text': LanguageProvider.translate('car', 'discount'),
        "value": payment.getString(payment.discount, isDiscount: true),
        "style": style.copyWith(color: Color(0xFF16A34A)),
      },
      {
        'text': LanguageProvider.translate('car', 'tax'),
        "value": payment.getString(payment.tax),
        "style": style,
      },
      {
        'text': LanguageProvider.translate('car', 'total'),
        "value": payment.total.toString(),
        "style": style.copyWith(fontSize: 16.sp, color: Color(0xFF1A1C1E)),
      },
    ];
  }

  List<Map<String, dynamic>> get orderSummaryList {
    return [
      {
        'text': payment.rentPriceString,
        "value": payment.getString(payment.rentPrice),
        "style": style,
      },
      {
        'text': LanguageProvider.translate('order', 'additions_cost'),
        "value": payment.getString(payment.additionsCost),
        "style": style,
      },
      {
        'text': LanguageProvider.translate('order', 'tax'),
        "value": payment.getString(payment.tax),
        "style": style,
      },
      // {
      //   'text': LanguageProvider.translate('order', 'total'),
      //   "value": payment.total.toString(),
      //   "style": style.copyWith(fontSize: 16.sp, color: Color(0xFF1A1C1E)),
      // },
    ];
  }
}
