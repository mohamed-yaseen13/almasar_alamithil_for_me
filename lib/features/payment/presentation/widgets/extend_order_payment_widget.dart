import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/payment_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExtendOrderPaymentWidget extends StatelessWidget {
  const ExtendOrderPaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrderDetailsProvider>();
    final list = provider.extendOrderList;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(list.length, (index) {
        final entity = list[index];
        if (index == list.length - 1) {
          return Column(
            children: [
              Divider(color: Color(0xFFEDEDF3)),
              PaymentRowWidget(
                entity: entity,
                style: context.text.headlineLarge!.copyWith(
                  color: context.colors.primary,
                ),
              ),
            ],
          );
        }
        return PaymentRowWidget(entity: entity);
      }),
    );
  }
}
