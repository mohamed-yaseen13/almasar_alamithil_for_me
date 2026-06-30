import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_summary_page/order_summary_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/order_summary_car_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/trip_details_list_widget.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/order_summary/order_summary_payment_methods_list_widget.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/order_summary/order_summary_payment_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderSummaryPage extends StatelessWidget {
  final OrderSummaryEntity order;

  const OrderSummaryPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'order_summary'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              OrderSummaryCarWidget(car: order.car),
              SizedBox(height: 24.h),
              TripDetailsListWidget(order: order),
              SizedBox(height: 24.h),
              OrderSummaryPaymentMethodsListWidget(order: order),
              SizedBox(height: 24.h),
              OrderSummaryPaymentWidget(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBarWidget(
        child: ButtonWidget(
          onTap: () {
            context.read<NavBarProvider>().goTo();
          },
          text: 'confirm',
          borderRadius: 24.r,
        ),
      ),
    );
  }
}
