import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/favorite/presentation/providers/favorite_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class FavoriteIconWidget extends StatelessWidget {
  final CarEntity car;

  const FavoriteIconWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FavoriteProvider>();

    return Positioned.directional(
      textDirection: Directionality.of(context),
      top: 4.h,
      start: 4.w,
      child: InkWell(
        onTap: () {
          provider.toggleFavorite(car);
        },
        child: Container(
          width: 28.w,
          height: 28.h,
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(40),
            shape: BoxShape.circle,
          ),
          child: Icon(
            provider.favoriteIds.contains(car.id)
                ? Icons.favorite
                : Icons.favorite_border,
            color: provider.favoriteIds.contains(car.id)
                ? Colors.red
                : Colors.white,
            size: 18.sp,
          ),
        ),
      ),
    );
  }
}
