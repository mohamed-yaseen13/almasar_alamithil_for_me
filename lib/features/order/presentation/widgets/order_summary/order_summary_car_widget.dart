import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderSummaryCarWidget extends StatelessWidget {
  final CarEntity car;

  const OrderSummaryCarWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 192.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
            ),
            image: DecorationImage(
              image: AssetImage(
                // car.image!.image
                AppImages.car1,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacer(),
                Container(
                  height: 24.h,
                  decoration: BoxDecoration(
                    color: Color(0xFFFCC340),
                    borderRadius: BorderRadius.circular(9999.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          car.modelString,
                          style: context.text.bodyMedium!.copyWith(
                            color: Color(0xFF6F5100),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  LanguageProvider.translate('car', car.name),
                  style: context.text.titleMedium!.copyWith(
                    fontSize: 24.sp,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 12.h),
              ],
            ),
          ),
        ),
        SizedBox(height: 18.h),
        // Row(
        //   children: [
        //     ...List.generate(car.specs2.length, (index) {
        //       return Padding(
        //         padding: EdgeInsets.symmetric(horizontal: 8.w),
        //         child: CarSpecWidget(spec: car.specs2[index]),
        //       );
        //     }),
        //     Spacer(),
        //     Text(
        //       car.newPrice.toStringAsFixed(0),
        //       style: context.text.titleMedium!.copyWith(
        //         color: context.colors.primary,
        //       ),
        //     ),
        //     SizedBox(width: 2.w),
        //     SvgWidget(
        //       svg: AppImages.walletCurrencyIcon,
        //       width: 20.w,
        //       height: 14.h,
        //       color: context.colors.primary,
        //     ),
        //     Text(
        //       car.perDayText,
        //       style: context.text.bodySmall!.copyWith(
        //         fontWeight: FontWeight.w500,
        //       ),
        //     ),
        //   ],
        // ),
      ],
    );
  }
}
