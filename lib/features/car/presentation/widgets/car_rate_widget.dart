import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarRateWidget extends StatelessWidget {
  final String rate;
  const CarRateWidget({super.key, required this.rate});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgWidget(svg: AppImages.starIcon),
        SizedBox(width: 4.w),
        Text(
          rate,
          style: context.text.bodyMedium!.copyWith(
            fontSize: 12.sp,
            color: Color(0xFF795900),
          ),
        ),
      ],
    );
  }
}
