import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/orders_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_filters_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/orders_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AllOrdersPage extends StatelessWidget {
  const AllOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrdersProvider>();

    return Scaffold(
      appBar: AppBarWidget(title: 'orders'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Column(
          spacing: 24.h,
          children: [
            OrderFiltersListWidget(),
            Expanded(
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                controller: provider.controller,
                child: Column(
                  spacing: 24.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [OrdersListWidget()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
