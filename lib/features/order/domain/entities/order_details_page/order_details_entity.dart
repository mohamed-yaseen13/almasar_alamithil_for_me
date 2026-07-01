import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
  double? discount;
  String? couponCode;
  double rentCost;
  String deliveryFees;
  double totalCost;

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
    this.discount,
    this.couponCode,
    required this.rentCost,
    required this.deliveryFees,
    required this.totalCost,
  });

  String get couponString {
    return LanguageProvider.translate('order', 'coupon')
        .replaceAll('num', discount!.toString())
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

  List<Map<String, dynamic>> get paymentList {
    return [
      {
        'text': LanguageProvider.translate('order', 'rent_cost'),
        "value": getString(rentCost),
        "style": style,
      },
      {
        'text': LanguageProvider.translate('order', 'discount'),
        "value": getString(discount ?? 0, isDiscount: true),
        "style": style.copyWith(color: Color(0xFFBA1A1A)),
      },
      {
        'text': LanguageProvider.translate('order', 'delivery_fees'),
        "value": deliveryFees,
        "style": style,
      },
      {
        'text': LanguageProvider.translate('car', 'total'),
        "value": getString(totalCost),
        "style": style.copyWith(
          fontSize: 20.sp,
          color: Color(0xFF1A1C1E),
          fontWeight: FontWeight.bold,
        ),
      },
    ];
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
