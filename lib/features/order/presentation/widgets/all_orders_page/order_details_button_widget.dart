import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/all_orders_page/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_details_button_and_price_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderDetailsButtonWidget extends StatelessWidget {
  final OrderEntity order;

  const OrderDetailsButtonWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return order.status == "finished"
        ? ButtonWidget(
            onTap: () {},
            text: 're_order',
            color: Colors.white,
            borderColor: context.colors.primary,
            borderRadius: 12.r,
            textStyle: context.text.bodyMedium!.copyWith(
              color: context.colors.primary,
            ),
          )
        : order.status == "cancelled"
        ? ButtonWidget(
            onTap: () {
              context.read<OrderDetailsProvider>().goTo();
            },
            text: 'show_details',
            color: Colors.white,
            borderColor: Color(0xFFE2E8F0),
            textStyle: context.text.bodyMedium!.copyWith(
              color: Color(0xFF3F4940),
            ),
          )
        : OrderDetailsButtonAndPriceRowWidget(order: order);
  }
}
