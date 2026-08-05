import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/feature_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarSpecWidget extends StatelessWidget {
  final FeatureEntity spec;

  const CarSpecWidget({super.key, required this.spec});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgWidget(
          svg:
              spec.icon??
              AppImages.engineIcon,
          width: 15.w,
          height: 15.w,
        ),
        SizedBox(width: 4.w),
        Text(
          spec.name,
          style: context.text.bodyMedium!.copyWith(
            fontSize: 11.sp,
            color: Color(0xFF444650),
          ),
        ),
      ],
    );
  }
}
