import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/rent_period_entity.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_entity.dart';
import 'package:flutter/material.dart';

class PaymentProvider extends ChangeNotifier {
  PaymentEntity payment = PaymentEntity(
    rentPeriod: RentPeriodEntity(value: 3, id: 2, name: '3_day'),
    rentPrice: 2400,
    discount: 50,
    tax: 10,
    additionsCost: 195,
  );
}
