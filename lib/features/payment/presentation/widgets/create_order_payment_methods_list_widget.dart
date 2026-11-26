import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/create_order_payment_method_widget.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pay/pay.dart';
import 'package:provider/provider.dart';

class CreateOrderPaymentMethodsListWidget extends StatelessWidget {
  const CreateOrderPaymentMethodsListWidget({super.key, this.isWallet = false});
  final bool isWallet;
  @override
  Widget build(BuildContext context) {
    final paymentMethodProvider = context.watch<PaymentMethodProvider>();
    final SettingsEntity settingsEntity = context
        .read<SettingsProvider>()
        .data!;
    String defaultApplePay = '''{
  "provider": "apple_pay",
  "data": {
    "merchantIdentifier": "as.asd.asd",
    "displayName": "المسار الامثل",
    "merchantCapabilities": ["3DS", "debit", "credit"],
    "supportedNetworks": ["amex", "visa", "discover", "masterCard", "mada"],
    "countryCode": "SA",
    "currencyCode": "SAR",
    "requiredBillingContactFields": ["name", "phoneNumber"],
    "requiredShippingContactFields": []
  }
}''';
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
            ...List.generate(
              paymentMethodProvider.list(isWallet, settingsEntity).length,
              (index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: CreateOrderPaymentMethodWidget(
                    entity: paymentMethodProvider.list(
                      isWallet,
                      settingsEntity,
                    )[index],
                  ),
                );
              },
            ),
            SizedBox(height: 24.h),
            if (!paymentMethodProvider.isApplePay)
              ButtonWidget(
                onTap: () {
                  navPop(true);
                },
                text: 'pay_now',
              )
            else
              ApplePayButton(
                paymentConfiguration: PaymentConfiguration.fromJsonString(
                  defaultApplePay,
                ),
                paymentItems: [
                  PaymentItem(
                    label: 'Reservation',
                    amount: 1.toString(),
                    status: PaymentItemStatus.final_price,
                  ),
                ],
                width: double.infinity,
                height: 40.h,
                onPressed: () {
                  navPop(true);
                },
              ),
          ],
        ),
      ),
    );
  }
}
