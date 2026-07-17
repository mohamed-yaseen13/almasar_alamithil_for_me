import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/orders_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrdersListWidget extends StatelessWidget {
  const OrdersListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<OrdersProvider>();

    return Builder(
      builder: (context) {
        if (provider.data == null) {
          return Center(child: CircularProgressIndicator());
        } else if (provider.data!.isEmpty) {
          return Center(
            child: Text(
              LanguageProvider.translate('order', 'no_orders'),
              style: context.text.titleMedium!.copyWith(
                color: context.colors.primary,
              ),
            ),
          );
        } else {
          return Column(
            children: List.generate(provider.data!.length, (index) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 18.h),
                child: OrderWidget(order: provider.data![index]),
              );
            }),
          );
        }
      },
    );
  }
}
