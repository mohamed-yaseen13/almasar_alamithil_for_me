import 'package:almasar_alamithil/features/review/presentation/providers/review_operations.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/small_rate_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SmallRatesListWidget extends StatelessWidget {
  const SmallRatesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final reviewProvider = context.watch<ReviewProvider>();

    List<Map<String, dynamic>> list = [
      {
        'text': "car_clean",
        "on_tap": (index) {
          reviewProvider.setCleanRate(index);
        },
        "rate_from_provider": reviewProvider.cleanRate,
      },
      {
        'text': "date",
        "on_tap": (index) {
          reviewProvider.setDateRate(index);
        },
        "rate_from_provider": reviewProvider.dateRate,
      },
      {
        'text': "quality",
        "on_tap": (index) {
          reviewProvider.setQualityRate(index);
        },
        "rate_from_provider": reviewProvider.qualityRate,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(list.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: SmallRateWidget(entity: list[index]),
        );
      }),
    );
  }
}
