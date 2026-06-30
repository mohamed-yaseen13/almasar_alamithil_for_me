import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrdersListWidget extends StatelessWidget {
  const OrdersListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final allOrdersProvider = context.watch<AllOrdersProvider>();
    final list = allOrdersProvider.isNow
        ? allOrdersProvider.nowList
        : allOrdersProvider.pastList;

    return Column(
      children: List.generate(list.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 18.h),
          child: OrderWidget(order: list[index]),
        );
      }),
    );
  }
}
