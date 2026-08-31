import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_rate_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarNameAndRateRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarNameAndRateRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LanguageProvider.translate('car', car.name),
              style: context.text.titleMedium!.copyWith(fontSize: 22.sp),
            ),
            SizedBox(height: 4.h),
            Text(
              car.modelString,
              style: context.text.bodyMedium!.copyWith(
                fontSize: 12.sp,
                color: Color(0xFF747878),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              LanguageProvider.translate('car', 'delivery_availability_note'),
              style: context.text.bodyMedium!.copyWith(
                fontSize: 12.sp,
                color: Color(0xFF747878),
              ),
            ),

          ],
        ),
        Spacer(),
        // if((car.rate??0)>0)Container(
        //   width: 45.w,
        //   height: 24.h,
        //   decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(1000.r),
        //     color: Color(0xFFFCC340).withAlpha(40),
        //   ),
        //   child: CarRateWidget(rate: car.rate.toString()),
        // ),
      ],
    );
  }
}
