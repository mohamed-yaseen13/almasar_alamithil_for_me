import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/cars_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_lotties.dart';
import '../../../../../core/widgets/loading_animation_widget.dart';

class SearchedCarsListWidget extends StatelessWidget {
  const SearchedCarsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CarsProvider>();

    return Builder(
      builder: (context) {
        if (provider.data == null) {
          return Center(child: LoadingAnimationWidget(gif: AppLottie.loading));
        } else if (provider.data!.isEmpty) {
          return Center(
            child: Text(
              LanguageProvider.translate('car', 'no_result'),
              style: context.text.titleMedium!.copyWith(
                color: context.colors.primary,
              ),
            ),
          );
        } else {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LanguageProvider.translate('search', 'search_results'),
                style: context.text.headlineLarge,
              ),
              SizedBox(height: 8.h),
              Wrap(
                spacing: 12.w,
                runSpacing: 16.h,
                children: List.generate(provider.data!.length, (index) {
                  return CarWidget(
                    car: provider.data![index],
                    extraData: provider.inputs!,
                  );
                }),
              ),
            ],
          );
        }
      },
    );
  }
}
