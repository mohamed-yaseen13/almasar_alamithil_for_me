import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewPriceWidget extends StatelessWidget {
  final CarEntity car;
  const NewPriceWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 8.sp,
      color: Color(0xFF6F5100),
    );
    return Positioned.directional(
      textDirection: Directionality.of(context),
      bottom: 4.h,
      end: 7.w,
      child: Container(
        width: 75.w,
        height: 18.h,
        decoration: BoxDecoration(
          color: Color(0xFFFCC340),
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(car.finalPrice.toStringAsFixed(0), style: style),
            SizedBox(width: 2.w),
            SvgWidget(
              svg: AppImages.walletCurrencyIcon,
              width: 20.w,
              height: 8.h,
              color: Color(0xFF6F5100),
            ),
            Text(car.perText, style: style),
          ],
        ),
      ),
    );
  }
}
