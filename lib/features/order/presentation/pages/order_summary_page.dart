import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/order_summary_car_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/order_summary_header_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/trip_details_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/order_summary_payment_methods_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/order_summary_payment_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderSummaryPage extends StatelessWidget {
  final OrderEntity order;

  const OrderSummaryPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            spacing: 24.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderSummaryHeaderWidget(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 24.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OrderSummaryCarWidget(car: order.car),
                      TripDetailsListWidget(order: order),
                      // OrderSummaryPaymentMethodsListWidget(order: order),
                      OrderSummaryPaymentWidget(order: order),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
