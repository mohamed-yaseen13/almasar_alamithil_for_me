import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/all_orders_page/order_filter_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_filter_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderFilterWidget extends StatelessWidget {
  final OrderFilterEntity entity;

  const OrderFilterWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final allOrdersFilterProvider = context.read<AllOrdersFilterProvider>();
    final isSelected = allOrdersFilterProvider.isSelected(entity);

    return GestureDetector(
      onTap: () {
        allOrdersFilterProvider.onSelect(entity);
      },
      child: Container(
        width: 150.w,
        height: 44.h,
        decoration: BoxDecoration(
          color: isSelected ? context.colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child: Text(
            LanguageProvider.translate('order', entity.name),
            style: context.text.bodyMedium!.copyWith(
              color: isSelected ? Colors.white : Color(0xFF3F4940),
            ),
          ),
        ),
      ),
    );
  }
}
