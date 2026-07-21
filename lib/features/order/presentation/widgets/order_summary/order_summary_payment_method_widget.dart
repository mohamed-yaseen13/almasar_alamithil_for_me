import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_method_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderSummaryPaymentMethodWidget extends StatelessWidget {
  final PaymentMethodEntity entity;
  final bool isSelected;

  const OrderSummaryPaymentMethodWidget({
    super.key,
    required this.entity,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 110.w,
          height: 76.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isSelected ? context.colors.primary : Colors.white,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgWidget(svg: entity.icon),
              SizedBox(height: 4.h),
              Text(
                LanguageProvider.translate('order', entity.name),
                style: context.text.bodyMedium,
              ),
            ],
          ),
        ),
        if (isSelected)
          Positioned.directional(
            textDirection: Directionality.of(context),
            top: 4.h,
            end: 4.w,
            child: SvgWidget(svg: AppImages.selectedIcon),
          ),
      ],
    );
  }
}
