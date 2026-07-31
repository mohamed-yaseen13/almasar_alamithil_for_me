import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_operations.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CouponWidget extends StatelessWidget {
  const CouponWidget({super.key, required this.carId});
  final int carId;
  @override
  Widget build(BuildContext context) {
    final couponProvider = context.watch<CouponProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          LanguageProvider.translate('car', 'coupon'),
          style: context.text.titleMedium,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 200.w,
              child: ListTextFieldWidget(inputs: couponProvider.inputs),
            ),
            ButtonWidget(
              onTap: () {
                FocusScope.of(context).unfocus();
                couponProvider.applyCoupon(carId);
              },
              text: 'apply',
              width: 101.h,
            ),
          ],
        ),
        SizedBox(height: 12.h),
        if (couponProvider.data != null)
          Container(
            width: double.infinity,
            height: 50.h,
            decoration: BoxDecoration(
              color: Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 12.w),
              child: Row(
                children: [
                  SvgWidget(svg: AppImages.successIcon),
                  SizedBox(width: 12.w),
                  Builder(
                    builder: (context) {
                      final fullText =
                          LanguageProvider.translate(
                            'car',
                            'saved_money',
                          ).replaceAll(
                            'num',
                            couponProvider.data!.discount.toString(),
                          );

                      final parts = fullText.split('ريال');
                      final textStyle = context.text.bodyMedium!.copyWith(
                        fontSize: 12.sp,
                        color: Color(0xFF15803D),
                      );

                      return Text.rich(
                        TextSpan(
                          style: textStyle,
                          children: [
                            TextSpan(text: parts[0]),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Padding(
                                padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 2.w,
                                ),
                                child: SvgWidget(
                                  svg: AppImages.walletCurrencyIcon,
                                  height: 12.h,
                                  width: 20.w,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ),
                            if (parts.length > 1) TextSpan(text: parts[1]),
                          ],
                        ),
                      );
                    },
                  ),
                  Spacer(),
                  ButtonWidget(
                    onTap: () {
                      couponProvider.cancelCoupon();
                    },
                    text: 'cancel',
                    width: 70.w,
                    height: 30.h,
                    borderRadius: 8.r,
                    color: Color(0xFFDC2626),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
