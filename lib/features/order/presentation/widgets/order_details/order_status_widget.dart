import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/step_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_status_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderStatusWidget extends StatelessWidget {
  final StepEntity step;

  const OrderStatusWidget({super.key, required this.step});

  @override
  Widget build(BuildContext context) {
    final orderStatusProvider = context.read<OrderStatusProvider>();

    return Padding(
      padding: EdgeInsetsDirectional.only(start: 12.w),
      child: Opacity(
        opacity: step.id > orderStatusProvider.activeStep ? 0.5 : 1,
        child: SizedBox(
          width: 263.w,
          height: 80.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LanguageProvider.translate('order', step.title),
                    style: context.text.bodyMedium!.copyWith(
                      color: step.id == orderStatusProvider.activeStep
                          ? context.colors.primary
                          : Color(0xFF1A1C1E),
                    ),
                  ),
                  // Text(
                  //   LanguageProvider.translate('order', step.date),
                  //   style: context.text.bodyMedium!.copyWith(
                  //     fontSize: 12.sp,
                  //     color: Color(0xFF747682),
                  //   ),
                  // ),
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                LanguageProvider.translate('order', step.subtitle),
                style: context.text.bodyMedium!.copyWith(
                  fontSize: 12.sp,
                  color: Color(0xFF444650),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
