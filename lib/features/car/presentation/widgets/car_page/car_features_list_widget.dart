import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/car_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarFeaturesListWidget extends StatelessWidget {
  final CarEntity car;

  const CarFeaturesListWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(car.features.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: CarFeatureWidget(entity: car.features[index]),
        );
      }),
    );
  }
}
