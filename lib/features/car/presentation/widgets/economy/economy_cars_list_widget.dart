import 'package:almasar_alamithil/core/widgets/see_all_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/economy/economy_car_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class EconomyCarsListWidget extends StatelessWidget {
  const EconomyCarsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final carProvider = context.watch<CarProvider>();

    return Column(
      children: [
        SeeAllWidget(text: 'economy_cars'),
        SizedBox(height: 12.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(carProvider.list1.length, (index) {
              return Padding(
                padding: EdgeInsetsDirectional.only(end: 8.w),
                child: EconomyCarWidget(car: carProvider.list1[index]),
              );
            }),
          ),
        ),
      ],
    );
  }
}
