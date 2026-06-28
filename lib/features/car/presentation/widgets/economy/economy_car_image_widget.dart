import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/economy/favorite_icon_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/economy/new_price_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/economy/old_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EconomyCarImageWidget extends StatelessWidget {
  final CarEntity car;

  const EconomyCarImageWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 164.w,
      height: 102.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15.r),
          topRight: Radius.circular(15.r),
        ),
        image: DecorationImage(image: AssetImage(car.image), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          FavoriteIconWidget(isFavorited: car.isFavorited),
          OldPriceWidget(oldPrice: car.oldPriceString2),
          NewPriceWidget(newPrice: car.newPriceString),
        ],
      ),
    );
  }
}
