import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/payment_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderSummaryPaymentWidget extends StatelessWidget {
  const OrderSummaryPaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentProvider = context.watch<PaymentProvider>();
    final list = paymentProvider.payment.createOrderList;
    final style = context.text.titleMedium!.copyWith(fontSize: 20.sp);

    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF3F3F6),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LanguageProvider.translate('order', 'payment_summary'),
              style: style,
            ),
            SizedBox(height: 12.h),
            ...List.generate(list.length - 1, (index) {
              final entity = list[index];
              return PaymentRowWidget(entity: entity);
            }),
            SizedBox(height: 12.h),
            Divider(color: Color(0xFFC4C6D2)),
            SizedBox(height: 12.h),
            Row(
              children: [
                Text(
                  paymentProvider.payment.totalString,
                  style: style.copyWith(color: context.colors.primary),
                ),
                SizedBox(width: 4.w),
                SvgWidget(
                  svg: AppImages.walletCurrencyIcon,
                  height: 24.h,
                  color: context.colors.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
