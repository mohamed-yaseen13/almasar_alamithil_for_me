import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_delivery_widget.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrderDeliveryListWidget extends StatelessWidget {
  const OrderDeliveryListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final deliveryProvider = context.watch<DeliveryProvider>();
    final settingsProvider = context.watch<SettingsProvider>();

    final list = settingsProvider.data!.showBranches
        ? deliveryProvider.list
        : deliveryProvider.list2;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(list.length, (index) {
        return OrderDeliveryWidget(entity: list[index]);
      }),
    );
  }
}
