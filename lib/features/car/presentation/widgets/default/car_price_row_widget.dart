import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarPriceRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarPriceRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final style1 = context.text.bodyMedium!.copyWith(
      fontSize: 8.sp,
      color: Colors.white,
      decoration: TextDecoration.lineThrough,
      decorationColor: Colors.white,
    );

    final style2 = context.text.bodyMedium!.copyWith(
      fontSize: 8.sp,
      color: Colors.white,
    );
    return Row(
      children: [
        Spacer(),
        Container(
          width: 99.w,
          height: 18.h,
          decoration: BoxDecoration(
            color: context.colors.primary,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${car.oldPrice.toStringAsFixed(0)} ${LanguageProvider.translate('home', 'riyal')} ',
                style: style1,
              ),
              Text(
                '${car.newPrice.toStringAsFixed(0)} ${LanguageProvider.translate('home', 'riyal')} ${LanguageProvider.translate('home', 'per_day')}',
                style: style2,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
