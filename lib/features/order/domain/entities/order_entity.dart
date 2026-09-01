import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/helper_function/duration_formatter.dart';
import 'package:almasar_alamithil/core/models/user_info_class.dart';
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
  String? ino;
  String? coupon;
  num price;
  num subTotal;
  num? discount;
  num tax;
  num? deliveryCost;
  num total;
  bool openKilometer;
  num openKilometerPrice;
  num openKilometerTotal;
  bool childSeat;
  num childSeatPrice;
  num childSeatTotal;
  num addonsTotal;
  String paymentMethod;
  bool paid;
  OrderStatus status;
  int? extendDuration;
  num? extraPrice;
  num? extraSubTotal;
  num? extraTax;
  num? extraTotal;
  num extraOpenKilometerTotal;
  num extraChildSeatTotal;
  num extraAddonsTotal;
  num finalSubTotal;
  num finalTax;
  num finalTotal;
  num finalAddonsTotal;
  CarEntity car;
  StationEntity? station;
  AddressEntity? address;
  BranchEntity? branch;
  bool? rate;
  DateTime startAt, endAt;
  List<String> features;
  UserInfoClass? userInfoClass;

  OrderEntity({
    required this.id,
    required this.userId,
    required this.carId,
    required this.addressId,
    required this.stationId,
    required this.ino,
    required this.features,
    required this.branchId,
    required this.date,
    required this.duration,
    required this.startAt,
    required this.endAt,
    required this.type,
    required this.time,
    required this.coupon,
    required this.userInfoClass,
    required this.price,
    required this.subTotal,
    required this.discount,
    required this.tax,
    required this.deliveryCost,
    required this.total,
    required this.openKilometer,
    required this.openKilometerPrice,
    required this.openKilometerTotal,
    required this.childSeat,
    required this.childSeatPrice,
    required this.childSeatTotal,
    required this.addonsTotal,
    required this.paymentMethod,
    required this.paid,
    required this.status,
    required this.extendDuration,
    required this.extraPrice,
    required this.extraSubTotal,
    required this.extraTax,
    required this.extraTotal,
    required this.extraOpenKilometerTotal,
    required this.extraChildSeatTotal,
    required this.extraAddonsTotal,
    required this.finalSubTotal,
    required this.finalTax,
    required this.finalTotal,
    required this.finalAddonsTotal,
    required this.car,
    required this.station,
    required this.address,
    required this.branch,
    required this.rate,
  });

  String? get location {
    return station?.name ??
        // address?.streetName ??
        branch?.address;
  }

  // LocationClass get locationClass {
  //   return (station??branch??address)!;
  // }

  String get couponString {
    return LanguageProvider.translate('order', 'coupon')
        .replaceAll('num', discount.toString())
        .replaceAll('code', coupon.toString());
  }

  String? get deliveryMethod {
    if (station != null) {
      if (station!.type == 'airport') {
        return LanguageProvider.translate('delivery', 'air_port');
      } else {
        return LanguageProvider.translate('delivery', 'station');
      }
    } else if (branch != null) {
      return LanguageProvider.translate('delivery', 'branch');
    }
    return null;
  }

  List<Map<String, String>> get orderDetailsList {
    return [
      if (deliveryMethod != null)
        {
          'icon': AppImages.deliveryIcon2,
          "text": deliveryMethod!,
          'title': LanguageProvider.translate('car', 'receipt_method'),
        },
      {
        'icon': AppImages.dateIcon2,
        "text":
            '${convertDateToStringDMMMY(startAt)} - ${convertDateToStringDMMMY(endAt)} (${ArabicPeriodFormatter.format(type, duration)})',
        'title': LanguageProvider.translate('car', 'rent_period'),
      },
      if (time != null)
        {
          'icon': AppImages.timeIcon2,
          "text": convertStringToTime(time),
          'title': LanguageProvider.translate('car', 'delivery_time'),
        },
      if (location != null)
        {
          'icon': AppImages.locationIcon2,
          "text": location!,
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
            '${convertDateToStringDMMMY(startAt)} - ${convertDateToStringDMMMY(endAt)}',
      },
    ];
  }

  String get rentPriceString {
    return "${LanguageProvider.translate('car', 'rent_price')} (${ArabicPeriodFormatter.format(type, duration)})";
  }

  String getString(double value, {bool isDiscount = false}) {
    return "${isDiscount ? '-' : ''}${value.toStringAsFixed(2)} {currency}";
  }

  List<Map<String, dynamic>> get createOrderList {
    return [
      {
        'text': rentPriceString,
        "value": getString((finalSubTotal - finalAddonsTotal).toDouble()),
        "style": style,
      },
      if (openKilometer)
        {
          'text':
              '${LanguageProvider.translate('car', 'open_kilometer')} '
              '(${openKilometerPrice.toStringAsFixed(2)} × ${duration - (extendDuration ?? 0)})',
          "value": getString(openKilometerTotal.toDouble()),
          "style": style,
        },
      if (childSeat)
        {
          'text':
              '${LanguageProvider.translate('car', 'child_seat')} '
              '(${childSeatPrice.toStringAsFixed(2)} × ${duration - (extendDuration ?? 0)})',
          "value": getString(childSeatTotal.toDouble()),
          "style": style,
        },
      if (extraOpenKilometerTotal > 0)
        {
          'text':
              '${LanguageProvider.translate('car', 'open_kilometer')} '
              '(${LanguageProvider.translate('car', 'extension')})',
          "value": getString(extraOpenKilometerTotal.toDouble()),
          "style": style,
        },
      if (extraChildSeatTotal > 0)
        {
          'text':
              '${LanguageProvider.translate('car', 'child_seat')} '
              '(${LanguageProvider.translate('car', 'extension')})',
          "value": getString(extraChildSeatTotal.toDouble()),
          "style": style,
        },
      if (finalAddonsTotal > 0)
        {
          'text': LanguageProvider.translate('car', 'addons_total'),
          "value": getString(finalAddonsTotal.toDouble()),
          "style": style,
        },
      if (coupon != null)
        {
          'text': LanguageProvider.translate('car', 'discount'),
          "value": getString(discount!.toDouble(), isDiscount: true),
          "style": style.copyWith(color: Color(0xFF16A34A)),
        },
      {
        'text': LanguageProvider.translate('car', 'tax'),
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
    if (location != null)
      TripDetailsEntity(
        icon: AppImages.locationIcon,
        title: 'location',
        subTitle: location!,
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
      subTitle: convertDateToStringDMMMY(startAt),
    ),
    TripDetailsEntity(
      icon: AppImages.dateToIcon,
      title: 'date_to',
      subTitle: convertDateToStringDMMMY(endAt),
    ),
  ];

  String get totalRentPeriodString {
    return "${LanguageProvider.translate('order', 'total_period')} : "
        "${ArabicPeriodFormatter.format(type, duration)}";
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
