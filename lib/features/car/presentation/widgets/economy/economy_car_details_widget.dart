import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_rate_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_spec_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EconomyCarDetailsWidget extends StatelessWidget {
  final CarEntity car;

  const EconomyCarDetailsWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                LanguageProvider.translate('car', car.name),
                style: context.text.titleMedium!.copyWith(fontSize: 12.sp),
              ),
              Spacer(),
              CarRateWidget(rate: car.rate.toString()),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: List.generate(car.specs.length, (index) {
              return Padding(
                padding: EdgeInsetsDirectional.only(
                  end: index == car.specs.length - 1 ? 0 : 24.w,
                ),
                child: CarSpecWidget(spec: car.specs[index]),
              );
            }),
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
