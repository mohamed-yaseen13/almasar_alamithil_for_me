import 'dart:math';
import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_rate_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_spec_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SectionCarDetailsWidget extends StatelessWidget {
  final CarEntity car;

  const SectionCarDetailsWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final specs = car.features.where((e) => e.isOption == false).toList();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                LanguageProvider.translate('car', car.name),
                style: context.text.titleMedium!.copyWith(fontSize: 12.sp),
              ),
              Spacer(),
              // if ((car.rate ?? 0) > 0) CarRateWidget(rate: car.rate.toString()),
            ],
          ),
          SizedBox(height: 12.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 4.w,
              children: List.generate(min(specs.length, 2), (index) {
                return CarSpecWidget(spec: specs[index]);
              }),
            ),
          ),
          SizedBox(height: 8.h),
          ButtonWidget(
            width: 140.w,
            height: 35.h,
            borderRadius: 7.r,
            onTap: () {
              context.read<CarDetailsProvider>().goToPage({'car_id': car.id});
            },
            text: 'order_now',
          ),
        ],
      ),
    );
  }
}
