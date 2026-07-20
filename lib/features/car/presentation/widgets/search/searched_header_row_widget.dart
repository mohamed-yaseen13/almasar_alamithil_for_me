import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchedHeaderRowWidget extends StatelessWidget {
  final int carsCount;

  const SearchedHeaderRowWidget({super.key, required this.carsCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          LanguageProvider.translate('search', 'search_results'),
          style: context.text.headlineLarge,
        ),
        // Text(
        //   "${carsCount.toString()} ${LanguageProvider.translate('search', 'availabe_cars')}",
        //   style: context.text.bodyMedium!.copyWith(
        //     fontSize: 12.sp,
        //     color: Color(0xFF444650),
        //   ),
        // ),
      ],
    );
  }
}
