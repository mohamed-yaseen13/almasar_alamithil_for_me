import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_delivery_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrderDeliveryListWidget extends StatelessWidget {
  const OrderDeliveryListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final receiptMethodProvider = context.watch<DeliveryProvider>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(receiptMethodProvider.list.length, (index) {
        return OrderDeliveryWidget(entity: receiptMethodProvider.list[index]);
      }),
    );
  }
}
