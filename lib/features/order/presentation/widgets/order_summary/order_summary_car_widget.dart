import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_spec_widget.dart';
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
              image: AssetImage(car.image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(height: 18.h),
        Row(
          children: [
            ...List.generate(car.specs2.length, (index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: CarSpecWidget(spec: car.specs2[index]),
              );
            }),
            Spacer(),
            Text(
              car.newPriceString,
              style: context.text.titleMedium!.copyWith(
                color: context.colors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
