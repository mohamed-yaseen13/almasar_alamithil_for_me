import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_entity.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/constants.dart';

class OrderDetailsEntity {
  String carImage;
  String carName;
  List<String> carSpecs;
  String deliveryMethod;
  String rentPeriod;
  String deliveryTime;
  String address;
  String paymentMethod;
  bool isCouponApplied;
  String? couponCode;
  PaymentEntity payment;

  OrderDetailsEntity({
    required this.carImage,
    required this.carName,
    required this.carSpecs,
    required this.deliveryMethod,
    required this.rentPeriod,
    required this.deliveryTime,
    required this.address,
    required this.paymentMethod,
    required this.isCouponApplied,
    required this.payment,
    this.couponCode,
  });

  String get couponString {
    return LanguageProvider.translate('order', 'coupon')
        .replaceAll('num', payment.discount.toString())
        .replaceAll('code', couponCode!.toString());
  }

  List<Map<String, String>> get orderDetailsList {
    return [
      {
        'icon': AppImages.deliveryIcon2,
        "text": deliveryMethod,
        'title': LanguageProvider.translate('car', 'receipt_method'),
      },
      {
        'icon': AppImages.dateIcon2,
        "text": rentPeriod,
        'title': LanguageProvider.translate('car', 'rent_period'),
      },
      {
        'icon': AppImages.timeIcon2,
        "text": deliveryTime,
        'title': LanguageProvider.translate('car', 'delivery_time'),
      },
      {
        'icon': AppImages.locationIcon2,
        "text": address,
        'title': LanguageProvider.translate('order', 'address'),
      },
      {
        'icon': AppImages.cashIcon2,
        "text": paymentMethod,
        'title': LanguageProvider.translate('order', 'payment_method'),
      },
      if (isCouponApplied)
        {
          'icon': AppImages.couponIcon,
          "text": couponString,
          'title': LanguageProvider.translate('order', 'used_coupon'),
        },
    ];
  }

  TextStyle get style {
    return Constants.globalContext().text.bodyMedium!;
  }

  String get currencyString {
    return LanguageProvider.translate('car', 'currency');
  }

  String getString(double value, {bool isDiscount = false}) {
    return "${isDiscount ? '-' : ''}$value $currencyString";
  }

  List<Map<String, String>> get reviewList {
    return [
      {"icon": AppImages.reviewCarIcon, "text": carName},
      {"icon": AppImages.reviewDateIcon, "text": rentPeriod},
    ];
  }
}
