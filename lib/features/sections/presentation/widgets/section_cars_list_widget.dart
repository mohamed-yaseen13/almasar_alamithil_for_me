import 'package:almasar_alamithil/core/widgets/see_all_widget.dart';
import 'package:almasar_alamithil/features/sections/domain/entities/section_entity.dart';
import 'package:almasar_alamithil/features/sections/presentation/widgets/section_car_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../car/presentation/providers/cars_provider.dart';

class SectionCarsListWidget extends StatelessWidget {
  final SectionEntity section;

  const SectionCarsListWidget({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SeeAllWidget(text: section.name,onTap: (){
          context.read<CarsProvider>().goToPage({'section_id': section.id});
        },),
        SizedBox(height: 12.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 10.w,
            children: List.generate(section.cars.length, (index) {
              return SectionCarWidget(car: section.cars[index]);
            }),
          ),
        ),
      ],
    );
  }
}
