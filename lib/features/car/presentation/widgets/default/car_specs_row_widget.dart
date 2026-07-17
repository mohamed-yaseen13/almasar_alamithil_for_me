import 'dart:math';

import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_spec_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarSpecsRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarSpecsRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final specs = car.features.where((e) => e.isOption == false).toList();
    return Row(
      children: [
        Expanded(
          child: Wrap(
            spacing: 4.w,
            runSpacing: 4.h,
            children: List.generate(min(specs.length, 2), (index) {
              return CarSpecWidget(spec: specs[index]);
            }),
          ),
        ),
        Icon(
          car.isFavorited ? Icons.favorite : Icons.favorite_border,
          color: car.isFavorited ? Colors.red : Colors.black,
          size: 12.sp,
        ),
      ],
    );
  }
}
