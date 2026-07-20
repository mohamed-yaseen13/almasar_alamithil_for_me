import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/car_name_and_rate_row_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_spec_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarDetailsWidget extends StatelessWidget {
  final CarEntity car;

  const CarDetailsWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final allSpecs = car.features.where((e) => e.isOption == false).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CarNameAndRateRowWidget(car: car),
        Divider(color: Color(0xFFEDEDF3)),
        SizedBox(height: 4.h),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 3.5,
          children: List.generate(
            allSpecs.length,
                (index) => Center(child: CarSpecWidget(spec: allSpecs[index])),
          ),
        )
      ],
    );
  }
}
