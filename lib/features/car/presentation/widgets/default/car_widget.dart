import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_name_row_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_price_row_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_specs_row_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarWidget extends StatelessWidget {
  final CarEntity car;
  final Map<String,dynamic>? extraData;
  const CarWidget({super.key, required this.car, this.extraData});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Map<String,dynamic> data = {'car_id': car.id};
        if(extraData!=null){
          data.addAll(extraData!);
        }
        context.read<CarDetailsProvider>().goToPage(data);
      },
      child: SizedBox(
        width: 163.w,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 52.h),
              child: Container(
                width: 163.w,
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
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 42.h),
                      CarPriceRowWidget(car: car),
                      SizedBox(height: 12.h),
                      CarNameRowWidget(car: car),
                      SizedBox(height: 8.h),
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
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.vertical(
                  top: Radius.circular(15.r),
                ),
                child: CachedNetworkImage(
                  imageUrl: car.image!.image,
                  fit: BoxFit.cover,
                  width: 130.w,
                  height: 90.h,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
