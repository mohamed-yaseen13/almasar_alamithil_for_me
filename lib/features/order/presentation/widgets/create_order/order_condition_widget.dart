import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderConditionWidget extends StatelessWidget {
  final String icon;
  final String name;

  const OrderConditionWidget({
    super.key,
    required this.icon,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 4.h),
          child: SvgWidget(svg: icon),
        ),
        SizedBox(width: 12.w),
        Expanded(child: Text(name, style: context.text.bodyMedium)),
      ],
    );
  }
}
