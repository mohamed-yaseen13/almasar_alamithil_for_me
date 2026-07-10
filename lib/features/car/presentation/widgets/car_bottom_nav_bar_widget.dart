import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_submit_operations.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarBottomNavBarWidget extends StatelessWidget {
  const CarBottomNavBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentProvider = context.read<PaymentProvider>();
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 12.sp,
      fontWeight: FontWeight.w500,
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h),
      child: SizedBox(
        height: 56.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LanguageProvider.translate('car', 'total_per_day'),
                  style: style,
                ),
                Row(
                  spacing: 4.w,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      paymentProvider.payment.totalPerDay.toStringAsFixed(1),
                      style: context.text.headlineLarge!.copyWith(
                        color: context.colors.primary,
                      ),
                    ),
                    SvgWidget(
                      svg: AppImages.walletCurrencyIcon,
                      width: 22.w,
                      height: 16.h,
                      color: context.colors.primary,
                    ),
                  ],
                ),
              ],
            ),
            ButtonWidget(
              onTap: () {
                context.read<CreateOrderProvider>().submitCreatingOrder();
              },
              text: 'order',
              width: 230.w,
            ),
          ],
        ),
      ),
    );
  }
}
