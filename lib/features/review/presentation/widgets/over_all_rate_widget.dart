import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_operations.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/rate_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OverAllRateWidget extends StatelessWidget {
  const OverAllRateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final reviewProvider = context.watch<ReviewProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        children: [
          RateWidget(
            size: 40,
            onTap: (index) {
              reviewProvider.setOverAllRate(index);
            },
            rateFromProvider: reviewProvider.overAllRate,
          ),
          SizedBox(height: 12.h),
          Text(
            LanguageProvider.translate('review', 'click_to_rate'),
            style: context.text.bodyMedium,
          ),
        ],
      ),
    );
  }
}
