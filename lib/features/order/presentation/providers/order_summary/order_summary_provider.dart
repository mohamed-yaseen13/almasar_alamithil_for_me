import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_summary_page/order_summary_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/pages/order_summary_page.dart';
import 'package:flutter/material.dart';

class OrderSummaryProvider extends ChangeNotifier {
  late CarEntity car;
  late OrderSummaryEntity order;

  void goTo(CarEntity car) {
    this.car = car;
    navP(OrderSummaryPage(order: order));
  }
}
