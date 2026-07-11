import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/create_order/create_order_payment_method_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CreateOrderPaymentMethodsListWidget extends StatelessWidget {
  const CreateOrderPaymentMethodsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentMethodProvider = context.watch<PaymentMethodProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LanguageProvider.translate('payment', 'select_payment_method'),
              style: context.text.titleMedium,
            ),
            SizedBox(height: 12.h),
            ...List.generate(paymentMethodProvider.list.length, (index) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: CreateOrderPaymentMethodWidget(
                  entity: paymentMethodProvider.list[index],
                ),
              );
            }),
            SizedBox(height: 24.h),
            ButtonWidget(
              onTap: () {
                navPop();
              },
              text: 'pay_now',
            ),
          ],
        ),
      ),
    );
  }
}
