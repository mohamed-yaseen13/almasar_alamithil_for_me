import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarSpecWidget extends StatelessWidget {
  final Map<String, String> spec;

  const CarSpecWidget({super.key, required this.spec});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgWidget(svg: spec['icon']!),
        SizedBox(width: 4.w),
        Text(
          spec['text']!,
          style: context.text.bodyMedium!.copyWith(
            fontSize: 11.sp,
            color: Color(0xFF444650),
          ),
        ),
      ],
    );
  }
}
