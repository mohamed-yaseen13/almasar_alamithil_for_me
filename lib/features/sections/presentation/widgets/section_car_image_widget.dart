import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/sections/presentation/widgets/favorite_icon_widget.dart';
import 'package:almasar_alamithil/features/sections/presentation/widgets/new_price_widget.dart';
import 'package:almasar_alamithil/features/sections/presentation/widgets/old_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionCarImageWidget extends StatelessWidget {
  final CarEntity car;

  const SectionCarImageWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 164.w,
      height: 102.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
        image: DecorationImage(
          image: AssetImage(
            // car.image!.image
            AppImages.car1,
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          FavoriteIconWidget(isFavorited: car.isFavorited),
          if (car.price != car.finalPrice) OldPriceWidget(car: car),
          NewPriceWidget(car: car),
        ],
      ),
    );
  }
}
