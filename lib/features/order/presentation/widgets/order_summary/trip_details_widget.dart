import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_summary_page/order_summary_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TripDetailsWidget extends StatelessWidget {
  final TripDetailsEntity entity;

  const TripDetailsWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32.w,
          height: 36.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: context.colors.primary.withAlpha(25),
          ),
          child: SvgWidget(svg: entity.icon),
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LanguageProvider.translate('order', entity.title),
              style: context.text.bodyMedium!.copyWith(
                fontSize: 12.sp,
                color: Color(0xFF444650),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              LanguageProvider.translate('order', entity.subTitle),
              style: context.text.titleMedium,
            ),
          ],
        ),
      ],
    );
  }
}
