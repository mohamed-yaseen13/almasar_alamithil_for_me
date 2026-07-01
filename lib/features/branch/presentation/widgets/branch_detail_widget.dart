import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BranchDetailWidget extends StatelessWidget {
  final Map<String, String> detail;

  const BranchDetailWidget({super.key, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgWidget(svg: detail['icon'] ?? AppImages.addressIcon),
        SizedBox(width: 12.w),
        Text(
          detail['text'] ?? "",
          style: context.text.bodyMedium!.copyWith(color: Color(0xFF6B7280)),
        ),
      ],
    );
  }
}
