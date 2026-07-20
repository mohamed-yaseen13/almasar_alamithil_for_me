import 'dart:math';

import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_spec_widget.dart';
import 'package:almasar_alamithil/features/favorite/presentation/providers/favorite_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarSpecsRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarSpecsRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FavoriteProvider>();

    final specs = car.features.where((e) => e.isOption == false).toList();
    return SizedBox(
      height: 15.h,
      child: Row(
        children: [
          Expanded(
            child: FittedBox(
              alignment: AlignmentDirectional.centerStart,
              child: Row(
                spacing: 4.w,
                // runSpacing: 4.h,
                children: List.generate(min(specs.length, 2), (index) {
                  return CarSpecWidget(spec: specs[index]);
                }),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              provider.toggleFavorite(car);
            },
            child: Icon(
              provider.favoriteIds.contains(car.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: provider.favoriteIds.contains(car.id)
                  ? Colors.red
                  : Colors.black,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
