import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_operations.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_name_row_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_price_row_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_specs_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarWidget extends StatelessWidget {
  final CarEntity car;

  const CarWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<CarProvider>().goToCarPage(car);
      },
      child: SizedBox(
        width: 163.w,
        height: 200.h,
        child: Stack(
          children: [
            Positioned(
              top: 52.h,
              child: Container(
                width: 163.w,
                height: 140.h,
                decoration: BoxDecoration(
                  border: Border.all(color: context.colors.primary),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 42.h),
                      CarPriceRowWidget(car: car),
                      SizedBox(height: 12.h),
                      CarNameRowWidget(car: car),
                      Spacer(),
                      CarSpecsRowWidget(car: car),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                width: 130.w,
                height: 120.h,
                child: Image.asset(car.image, fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
