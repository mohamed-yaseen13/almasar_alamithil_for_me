import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/order/domain/entities/all_orders_page/order_entity.dart';
import 'package:flutter/material.dart';

class AllOrdersProvider extends ChangeNotifier {
  List<OrderEntity> nowList = [
    OrderEntity(
      carImage: AppImages.orderCar1,
      carName: 'مرسيدس S-Class',
      carModel: 'موديل 2026',
      status: 'on_going',
      rentDateFrom: '24 مايو 2024',
      rentDateTo: '30 مايو 2024',
      location: 'شارع العليا، الرياض، المملكة العربية السعودية',
      totalPrice: 800,
      color: Constants.globalContext().colors.primary,
    ),
    OrderEntity(
      carImage: AppImages.orderCar2,
      carName: 'مرسيدس S-Class',
      carModel: 'موديل 2026',
      status: 'revision',
      rentDateFrom: '24 مايو 2024',
      rentDateTo: '30 مايو 2024',
      location: 'حي الياسمين، الرياض',
      totalPrice: 800,
      color: Color(0xFF15803D),
    ),
  ];

  List<OrderEntity> pastList = [
    OrderEntity(
      carImage: AppImages.orderCar3,
      carName: 'مرسيدس S-Class',
      carModel: 'موديل 2026',
      status: 'finished',
      rentDateFrom: '24 مايو 2024',
      rentDateTo: '30 مايو 2024',
      location: 'شارع العليا، الرياض، المملكة العربية السعودية',
      totalPrice: 0,
      color: Constants.globalContext().colors.primary,
    ),
    OrderEntity(
      carImage: AppImages.orderCar4,
      carName: 'مرسيدس S-Class',
      carModel: 'موديل 2026',
      status: 'cancelled',
      rentDateFrom: '24 مايو 2024',
      rentDateTo: '30 مايو 2024',
      location: 'حي الياسمين، الرياض',
      totalPrice: 800,
      color: Color(0xFF93000A),
    ),
  ];

  bool isNow = true;

  void rebuild() {
    notifyListeners();
  }
}
