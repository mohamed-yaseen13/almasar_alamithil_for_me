import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_car_specs_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_details_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_details_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_payment_summary_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_status_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderDetailsPage extends StatelessWidget {
  final OrderEntity order;

  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'order_details'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              // order.car.image!.image,
              AppImages.car1,
              width: double.infinity,
              height: 236.h,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.car.name, style: context.text.headlineLarge),
                  SizedBox(height: 24.h),
                  OrderCarSpecsListWidget(order: order),
                  SizedBox(height: 24.h),
                  OrderDetailsListWidget(order: order),
                  SizedBox(height: 24.h),
                  OrderPaymentSummaryWidget(order: order),
                  SizedBox(height: 24.h),
                  OrderStatusListWidget(order: order),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBarWidget(
        child: OrderDetailsBottomNavBarWidget(order: order),
      ),
    );
  }
}
