import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_filter_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_filter_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderFiltersListWidget extends StatelessWidget {
  const OrderFiltersListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final allOrdersFilterProvider = context.watch<AllOrdersFilterProvider>();

    return Container(
      width: double.infinity,
      height: 56.h,
      decoration: BoxDecoration(
        color: Color(0xFFF0F5ED),
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF000000).withAlpha(20),
            blurRadius: 2.r,
            spreadRadius: 0,
            offset: Offset(0.w, 1.h),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(allOrdersFilterProvider.filters.length, (
            index,
          ) {
            return OrderFilterWidget(
              entity: allOrdersFilterProvider.filters[index],
            );
          }),
        ),
      ),
    );
  }
}
