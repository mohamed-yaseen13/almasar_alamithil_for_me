import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/sections/presentation/widgets/section_car_details_widget.dart';
import 'package:almasar_alamithil/features/sections/presentation/widgets/section_car_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SectionCarWidget extends StatelessWidget {
  final CarEntity car;

  const SectionCarWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<CarDetailsProvider>().goToPage({'car_id': car.id});
      },
      child: Container(
        width: 164.w,
        // height: 205.h,
        decoration: BoxDecoration(
          border: Border.all(color: context.colors.primary),
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Column(
          children: [
            SectionCarImageWidget(car: car),
            SizedBox(height: 8.h),
            SectionCarDetailsWidget(car: car),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}
