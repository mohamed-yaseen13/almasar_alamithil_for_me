import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_status.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_details_button_and_price_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrderDetailsButtonWidget extends StatelessWidget {
  final OrderEntity order;

  const OrderDetailsButtonWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return
      // order.status == OrderStatus.completed?:
      //   ? Expanded(
      //       child: ButtonWidget(
      //         onTap: () {},
      //         text: 're_order',
      //         color: Colors.white,
      //         borderColor: context.colors.primary,
      //         textStyle: context.text.bodyMedium!.copyWith(
      //           color: context.colors.primary,
      //         ),
      //       ),
      //     )
      //   : order.status.text == "cancelled"
      //   ? Expanded(
      //       child: ButtonWidget(
      //         onTap: () {
      //           context.read<OrderDetailsProvider>().goToPage({
      //             'reservation_id': order.id,
      //           });
      //         },
      //         text: 'show_details',
      //         color: Colors.white,
      //         borderColor: Color(0xFFE2E8F0),
      //         textStyle: context.text.bodyMedium!.copyWith(
      //           color: Color(0xFF3F4940),
      //         ),
      //       ),
      //     )
      //   :
    OrderDetailsButtonAndPriceRowWidget(order: order);
  }
}
