import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/payment_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateOrderPaymentWidget extends StatelessWidget {
  const CreateOrderPaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentProvider = context.watch<PaymentProvider>();
    final list = paymentProvider.payment.createOrderList;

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
