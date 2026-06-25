import 'package:almasar_alamithil/core/widgets/see_all_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarsListWidget extends StatelessWidget {
  const CarsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final carProvider = context.watch<CarProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SeeAllWidget(text: 'default_cars'),
        Wrap(
          spacing: 12.w,
          children: List.generate(carProvider.list2.length, (index) {
            return CarWidget(car: carProvider.list2[index]);
          }),
        ),
      ],
    );
  }
}
