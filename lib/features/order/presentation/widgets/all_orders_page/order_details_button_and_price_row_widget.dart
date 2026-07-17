import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderDetailsButtonAndPriceRowWidget extends StatelessWidget {
  final OrderEntity order;

  const OrderDetailsButtonAndPriceRowWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12.w,
      children: [
        Expanded(
          child: ButtonWidget(
            onTap: () {
              context.read<OrderDetailsProvider>().goToPage({
                'reservation_id': order.id,
              });
            },
            text: 'show_details',
            borderRadius: 8.r,
            width: 215.w,
            height: 42.h,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LanguageProvider.translate('car', 'total'),
                style: context.text.bodyMedium!.copyWith(
                  fontSize: 12.sp,
                  color: Color(0xFF444650),
                ),
              ),
              Row(
                children: [
                  Text(
                    order.finalTotal.toString(),
                    style: context.text.headlineLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 22.sp,
                      color: context.colors.primary,
                    ),
                  ),
                  SizedBox(width: 4.w),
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
        ),
      ],
    );
  }
}
