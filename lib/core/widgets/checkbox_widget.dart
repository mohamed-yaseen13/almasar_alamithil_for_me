import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckBoxWidget extends StatelessWidget {
  final bool check;
  final void Function(bool val) onChange;
  final double? width;
  final double? height;

  const CheckBoxWidget({
    super.key,
    required this.check,
    required this.onChange,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () => onChange(!check),
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: check
                ? colors.primary
                : colors.onSurface.withValues(alpha: 0.3),
            width: 2.w,
          ),
        ),
        child: Container(
          width: width ?? 24.w,
          height: height ?? 24.w,
          decoration: BoxDecoration(
            color: check ? colors.primary : Colors.white,
            borderRadius: BorderRadius.circular(5.r),
          ),
          child: check
              ? Icon(Icons.done, size: 16.sp, color: colors.onPrimary)
              : null,
        ),
      ),
    );
  }
}
