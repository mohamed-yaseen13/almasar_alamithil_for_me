import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarNameRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarNameRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          car.name,
          style: context.text.bodyMedium,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        Spacer(),
        SvgWidget(svg: AppImages.starIcon),
        SizedBox(width: 4.w),
        Text(
          car.rate.toString(),
          style: context.text.bodyMedium!.copyWith(
            fontSize: 12.sp,
            color: Color(0xFF795900),
          ),
        ),
      ],
    );
  }
}
