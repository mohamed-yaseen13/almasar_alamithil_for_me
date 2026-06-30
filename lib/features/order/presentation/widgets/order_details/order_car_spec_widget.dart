import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderCarSpecWidget extends StatelessWidget {
  final String spec;

  const OrderCarSpecWidget({super.key, required this.spec});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: Color(0xFFE8E8EA),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              spec,
              style: context.text.bodyMedium!.copyWith(
                color: Color(0xFF444650),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
