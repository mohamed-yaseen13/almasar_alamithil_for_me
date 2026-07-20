import 'package:almasar_alamithil/core/widgets/see_all_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/home_car_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../providers/cars_provider.dart';

class CarsListWidget extends StatelessWidget {
  const CarsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeCarProvider>();

    return Builder(
      builder: (context) {
        if (provider.data == null) {
          return Center(child: CircularProgressIndicator());
        } else if (provider.data!.isEmpty) {
          return SizedBox();
        } else {
          return Column(
            spacing: 12.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SeeAllWidget(text: 'default_cars',onTap: (){
                context.read<CarsProvider>().goToPage({'type': 'day'});
              },),
              Wrap(
                spacing: 12.w,
                runSpacing: 16.h,
                children: List.generate(provider.data!.length, (index) {
                  return CarWidget(car: provider.data![index]);
                }),
              ),
            ],
          );
        }
      },
    );
  }
}
