import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/widgets/see_all_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/home_car_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarsListWidget extends StatelessWidget {
  const CarsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeCarProvider>();

    if (provider.data.isNullOrEmpty()) {
      return const Center(child: SizedBox());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SeeAllWidget(text: 'default_cars'),
        Wrap(
          spacing: 12.w,
          children: List.generate(provider.data!.length, (index) {
            return CarWidget(car: provider.data![index]);
          }),
        ),
      ],
    );
  }
}
