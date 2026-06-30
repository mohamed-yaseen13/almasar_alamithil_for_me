import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_entity.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_method_entity.dart';

class OrderSummaryEntity {
  CarEntity car;
  String location;
  bool isAddress;
  String deliveryTime;
  String rentDateFrom;
  String rentDateTo;
  String rentPeriod;
  PaymentMethodEntity paymentMethod;
  PaymentEntity payment;

  OrderSummaryEntity({
    required this.car,
    required this.location,
    required this.isAddress,
    required this.deliveryTime,
    required this.rentDateFrom,
    required this.rentDateTo,
    required this.rentPeriod,
    required this.paymentMethod,
    required this.payment,
  });

  List<TripDetailsEntity> get tripDetails => [
    TripDetailsEntity(
      icon: AppImages.locationIcon,
      title: isAddress ? 'address' : 'station',
      subTitle: location,
    ),
    TripDetailsEntity(
      icon: AppImages.orderTimeIcon,
      title: 'delivery_time',
      subTitle: deliveryTime,
    ),
    TripDetailsEntity(
      icon: AppImages.dateFromIcon,
      title: 'date_from',
      subTitle: rentDateFrom,
    ),
    TripDetailsEntity(
      icon: AppImages.dateToIcon,
      title: 'date_to',
      subTitle: rentDateTo,
    ),
  ];

  String get totalRentPeriodString {
    return "${LanguageProvider.translate('order', 'total_period')} : $rentPeriod";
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
