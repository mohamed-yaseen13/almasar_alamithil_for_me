import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingDotsWidget extends StatelessWidget {
  final int count;
  final int currentIndex;

  const OnboardingDotsWidget({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: EdgeInsets.symmetric(horizontal: 1.w),
          width: isActive ? 24.w : 4.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: isActive ? context.colors.primary : context.colors.secondary,
            borderRadius: BorderRadius.circular(4.r),
          ),
        );
      }),
    );
  }
}
