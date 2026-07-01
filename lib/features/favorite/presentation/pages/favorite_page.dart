import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final carProvider = context.read<CarProvider>();

    return Scaffold(
      appBar: AppBarWidget(title: 'favorites'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              Wrap(
                spacing: 12.w,
                children: List.generate(carProvider.list2.length, (index) {
                  return CarWidget(car: carProvider.list2[index]);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
