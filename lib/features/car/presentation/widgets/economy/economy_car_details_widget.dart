import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EconomyCarDetailsWidget extends StatelessWidget {
  final CarEntity car;

  const EconomyCarDetailsWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 11.sp,
      color: Color(0xFF444650),
    );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                car.name,
                style: context.text.titleMedium!.copyWith(fontSize: 12.sp),
              ),
              Spacer(),
              SvgWidget(svg: AppImages.starIcon),
              SizedBox(width: 8.w),
              Text(
                car.rate.toString(),
                style: context.text.bodyMedium!.copyWith(
                  fontSize: 12.sp,
                  color: Color(0xFF795900),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              SvgWidget(svg: AppImages.personIcon),
              SizedBox(width: 4.w),
              Text('${car.passengers.toString()} ', style: style),
              Text(
                LanguageProvider.translate('home', 'passengers'),
                style: style,
              ),
              SizedBox(width: 24.w),
              SvgWidget(svg: AppImages.engineIcon),
              SizedBox(width: 4.w),
              Text(car.engineType, style: style),
            ],
          ),
          SizedBox(height: 8.h),
          ButtonWidget(
            width: 140.w,
            height: 30.h,
            borderRadius: 7.r,
            onTap: () {},
            text: 'order_now',
          ),
        ],
      ),
    );
  }
}
