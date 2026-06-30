import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/order_details_entity.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/payment_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderPaymentSummaryWidget extends StatelessWidget {
  final OrderDetailsEntity order;

  const OrderPaymentSummaryWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('order', 'payment_summary'),
          style: context.text.titleMedium,
        ),
        SizedBox(height: 12.h),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Color(0xFFE2E2E5)),
            boxShadow: [
              BoxShadow(
                color: context.colors.primary.withAlpha(2),
                blurRadius: 20.r,
                spreadRadius: 0,
                offset: Offset(0.w, 4.h),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(order.paymentList.length, (index) {
                final entity = order.paymentList[index];
                if (index == order.paymentList.length - 1) {
                  return Column(
                    children: [
                      Divider(color: Color(0xFFEDEDF3)), // to de dotted
                      PaymentRowWidget(
                        entity: entity,
                        style: context.text.headlineLarge!.copyWith(
                          color: context.colors.primary,
                        ),
                      ),
                    ],
                  );
                }
                return PaymentRowWidget(
                  entity: entity,
                  style: entity['value'] == order.deliveryFees
                      ? context.text.bodyMedium!.copyWith(
                          color: context.colors.primary,
                        )
                      : null,
                );
              }),
            ),
          ),
        ),
      ],
    );
  }
}
