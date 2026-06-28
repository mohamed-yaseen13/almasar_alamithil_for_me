import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_spec_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarSpecsRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarSpecsRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: List.generate(car.specs.length, (index) {
            return Padding(
              padding: EdgeInsetsDirectional.only(
                end: index == car.specs.length - 1 ? 0 : 24.w,
              ),
              child: CarSpecWidget(spec: car.specs[index]),
            );
          }),
        ),
        Spacer(),
        Icon(
          car.isFavorited ? Icons.favorite : Icons.favorite_border,
          color: car.isFavorited ? Colors.red : Colors.black,
          size: 12.sp,
        ),
      ],
    );
  }
}
