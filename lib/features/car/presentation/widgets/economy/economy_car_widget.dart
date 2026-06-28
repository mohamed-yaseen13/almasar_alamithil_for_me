import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_operations.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/economy/economy_car_details_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/economy/economy_car_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class EconomyCarWidget extends StatelessWidget {
  final CarEntity car;

  const EconomyCarWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<CarProvider>().goToCarPage(car);
      },
      child: Container(
        width: 164.w,
        height: 205.h,
        decoration: BoxDecoration(
          border: Border.all(color: context.colors.primary),
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Column(
          children: [
            EconomyCarImageWidget(car: car),
            SizedBox(height: 8.h),
            EconomyCarDetailsWidget(car: car),
          ],
        ),
      ),
    );
  }
}
