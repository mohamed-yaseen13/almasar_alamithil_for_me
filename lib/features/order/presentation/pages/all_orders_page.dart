import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_filters_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/orders_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllOrdersPage extends StatelessWidget {
  const AllOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'orders'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              OrderFiltersListWidget(),
              SizedBox(height: 24.h),
              OrdersListWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
