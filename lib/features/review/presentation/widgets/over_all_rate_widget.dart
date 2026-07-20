import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/rating_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_operations.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/rate_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:simple_star_rating/simple_star_rating.dart';

class OverAllRateWidget extends StatelessWidget {
  const OverAllRateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final reviewProvider = context.watch<ReviewProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        children: [
          Center(
            child: RatingWidget(onRate: (index) {
              reviewProvider.setOverAllRate(index);
            },rate: reviewProvider.overAllRate,showText: false,),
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
