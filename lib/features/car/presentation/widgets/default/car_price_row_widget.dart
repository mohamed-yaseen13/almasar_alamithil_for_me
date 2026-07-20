import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarPriceRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarPriceRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 12.sp,
      color: Colors.white,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Spacer(),
        Container(
          // width: 105.w,
          height: 18.h,
          decoration: BoxDecoration(
            color: context.colors.primary,
            borderRadius: BorderRadius.circular(6.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 7.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (car.offerPrice!=null)
                ...[
                  Stack(
                    alignment: AlignmentDirectional.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(car.price.toStringAsFixed(0), style: style),
                          SizedBox(width: 2.w),
                          SvgWidget(
                            svg: AppImages.walletCurrencyIcon,
                            height: 8.h,
                            width: 20.w,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),
                      Positioned.directional(
                        textDirection: TextDirection.rtl,
                        start: 0,
                        end: 0,
                        child: Transform.rotate(
                          angle: -0.4,
                          child: Container(height: 0.9.h, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 8.w),
                ],
              Text(car.finalPrice.toStringAsFixed(0), style: style),
              SizedBox(width: 2.w),
              SvgWidget(
                svg: AppImages.walletCurrencyIcon,
                height: 8.h,
                width: 20.w,
                fit: BoxFit.cover,
              ),
              Text(car.perText, style: style),
            ],
          ),
        ),
      ],
    );
  }
}
