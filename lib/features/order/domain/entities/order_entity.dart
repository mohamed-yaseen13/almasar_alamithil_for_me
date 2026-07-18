import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_status.dart';
import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/constants.dart';

class OrderEntity {
  int id;
  int userId;
  int carId;
  int? addressId;
  int? stationId;
  int? branchId;
  String date;
  int duration;
  String type;
  String? time;
  String? coupon;
  num price;
  num subTotal;
  num? discount;
  num tax;
  num? deliveryCost;
  num total;
  String paymentMethod;
  bool paid;
  OrderStatus status;
  int? extendDuration;
  num? extraPrice;
  num? extraSubTotal;
  num? extraTax;
  num? extraTotal;
  num finalSubTotal;
  num finalTax;
  num finalTotal;
  CarEntity car;
  StationEntity? station;
  AddressEntity? address;
  BranchEntity? branch;
  bool? rate;

  OrderEntity({
    required this.id,
    required this.userId,
    required this.carId,
    required this.addressId,
    required this.stationId,
    required this.branchId,
    required this.date,
    required this.duration,
    required this.type,
    required this.time,
    required this.coupon,
    required this.price,
    required this.subTotal,
    required this.discount,
    required this.tax,
    required this.deliveryCost,
    required this.total,
    required this.paymentMethod,
    required this.paid,
    required this.status,
    required this.extendDuration,
    required this.extraPrice,
    required this.extraSubTotal,
    required this.extraTax,
    required this.extraTotal,
    required this.finalSubTotal,
    required this.finalTax,
    required this.finalTotal,
    required this.car,
    required this.station,
    required this.address,
    required this.branch,
    required this.rate,
  });

  String get location {
    return station?.name ?? address?.addressName ?? branch?.address ?? '';
  }

  String get couponString {
    return LanguageProvider.translate('order', 'coupon')
        .replaceAll('num', discount.toString())
        .replaceAll('code', coupon.toString());
  }

  String get deliveryMethod {
    if (station != null) {
      if (station!.type == 'airport') {
        return LanguageProvider.translate('delivery', 'air_port');
      } else {
        return LanguageProvider.translate('delivery', 'station');
      }
    } else if (address != null) {
      return LanguageProvider.translate('delivery', 'address');
    } else {
      return LanguageProvider.translate('delivery', 'branch');
    }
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
        "text":
            '${convertDateToStringDMMMY(convertStringToDateTime(date)!)} - ${convertDateToStringDMMMY(dateTo)} (${LanguageProvider.translate('rent_periods', rentPeriodKey)})',
        'title': LanguageProvider.translate('car', 'rent_period'),
      },
      {
        'icon': AppImages.timeIcon2,
        "text": convertStringToTime(time),
        'title': LanguageProvider.translate('car', 'delivery_time'),
      },
      {
        'icon': AppImages.locationIcon2,
        "text": location,
        'title': LanguageProvider.translate('order', 'address'),
      },
      {
        'icon': AppImages.cashIcon2,
        "text": LanguageProvider.translate('payment', paymentMethod),
        'title': LanguageProvider.translate('order', 'payment_method'),
      },
      if (coupon != null)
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

  List<Map<String, String>> get reviewList {
    return [
      {"icon": AppImages.reviewCarIcon, "text": car.name},
      {
        "icon": AppImages.reviewDateIcon,
        "text":
            '${convertDateToStringDMMMY(convertStringToDateTime(date)!)} - ${convertDateToStringDMMMY(dateTo)}',
      },
    ];
  }

  String get rentPriceString {
    return "${LanguageProvider.translate('car', 'rent_price')} (${LanguageProvider.translate('rent_periods', duration > 1 ? '${duration}_day' : "day")})";
  }

  String getString(double value, {bool isDiscount = false}) {
    return "${isDiscount ? '-' : ''}${value.toStringAsFixed(2)} {currency}";
  }

  List<Map<String, dynamic>> get createOrderList {
    return [
      {
        'text': rentPriceString,
        "value": getString(finalSubTotal.toDouble()),
        "style": style,
      },
      if (coupon != null)
        {
          'text': LanguageProvider.translate('car', 'discount'),
          "value": getString(discount!.toDouble(), isDiscount: true),
          "style": style.copyWith(color: Color(0xFF16A34A)),
        },
      {
        'text': LanguageProvider.translate('order', 'tax'),
        "value": getString(finalTax.toDouble()),
        "style": style,
      },
      if (deliveryCost != null && deliveryCost! > 0)
        {
          'text': LanguageProvider.translate('car', 'delivery_cost'),
          'value': getString(deliveryCost!.toDouble()),
          'style': style,
        },
      {
        'text': LanguageProvider.translate('car', 'total'),
        "value": finalTotal.toStringAsFixed(2),
        "style": style.copyWith(fontSize: 16.sp, color: Color(0xFF1A1C1E)),
      },
    ];
  }

  List<TripDetailsEntity> get tripDetails => [
    TripDetailsEntity(
      icon: AppImages.locationIcon,
      title: 'location',
      subTitle: location,
    ),
    if (time != null)
      TripDetailsEntity(
        icon: AppImages.orderTimeIcon,
        title: 'delivery_time',
        subTitle: convertStringToTime(time),
      ),
    TripDetailsEntity(
      icon: AppImages.dateFromIcon,
      title: 'date_from',
      subTitle: convertDateToStringDMMMY(convertStringToDateTime(date)!),
    ),
    TripDetailsEntity(
      icon: AppImages.dateToIcon,
      title: 'date_to',
      subTitle: convertDateToStringDMMMY(dateTo),
    ),
  ];

  String get rentPeriodKey {
    final unit = type == 'month' ? 'month' : 'day';
    return duration > 1 ? '${duration}_$unit' : unit;
  }

  String get totalRentPeriodString {
    return "${LanguageProvider.translate('order', 'total_period')} : "
        "${LanguageProvider.translate('rent_periods', rentPeriodKey)}";
  }

  DateTime get dateTo {
    final startDate = convertStringToDateTime(date)!;
    if (type == 'month') {
      // add months, handling year rollover and day-overflow (e.g. Jan 31 + 1 month)
      final targetMonth = startDate.month + duration;
      final targetYear = startDate.year + (targetMonth - 1) ~/ 12;
      final normalizedMonth = ((targetMonth - 1) % 12) + 1;
      final lastDayOfTargetMonth = DateTime(
        targetYear,
        normalizedMonth + 1,
        0,
      ).day;
      final targetDay = startDate.day > lastDayOfTargetMonth
          ? lastDayOfTargetMonth
          : startDate.day;
      return DateTime(targetYear, normalizedMonth, targetDay);
    } else {
      // 'day' (or default)
      return startDate.add(Duration(days: duration));
    }
  }
}

class TripDetailsEntity {
  String icon;
  String title;
  String subTitle;

  TripDetailsEntity({
    required this.icon,
    required this.title,
    required this.subTitle,
  });
}
