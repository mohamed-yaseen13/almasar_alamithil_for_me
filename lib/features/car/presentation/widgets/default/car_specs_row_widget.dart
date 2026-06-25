import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarSpecsRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarSpecsRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 11.sp,
      color: Color(0xFF444650),
    );
    return Row(
      children: [
        SvgWidget(svg: AppImages.personIcon),
        SizedBox(width: 4.w),
        Text('${car.passengers.toString()} ', style: style),
        Text(LanguageProvider.translate('home', 'passengers'), style: style),
        SizedBox(width: 24.w),
        SvgWidget(svg: AppImages.engineIcon),
        SizedBox(width: 4.w),
        Text(car.engineType, style: style),
        Spacer(),
        Icon(
          car.isFavorited ? Icons.favorite : Icons.favorite_border,
          color: car.isFavorited ? Colors.red : Colors.black,
          size: 12.sp,
        ),
      ],
    );
  }
}
