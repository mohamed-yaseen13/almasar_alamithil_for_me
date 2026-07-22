import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OldPriceWidget extends StatelessWidget {
  final CarEntity car;
  const OldPriceWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 8.sp,
      color: Colors.white,
    );
    return Positioned.directional(
      textDirection: Directionality.of(context),
      top: 0,
      end: 0,
      child: Container(
        width: 60.w,
        height: 17.h,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadiusDirectional.only(
            topEnd: Radius.circular(14.r),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: AlignmentDirectional.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(car.price.toStringAsFixed(0), style: style),
                    SizedBox(width: 2.w),
                    SvgWidget(
                      svg: AppImages.walletCurrencyIcon,
                      width: 20.w,
                      height: 8.h,
                    ),
                    Text(car.perText, style: style),
                  ],
                ),
                Positioned.directional(
                  textDirection: Directionality.of(context),
                  start: 0,
                  end: 0,
                  child: Container(height: 0.9.h, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
