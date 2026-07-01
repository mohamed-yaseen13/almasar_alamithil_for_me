import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RateWidget extends StatelessWidget {
  final double size;
  final Function(int) onTap;
  final int rateFromProvider;

  const RateWidget({
    super.key,
    required this.size,
    required this.onTap,
    required this.rateFromProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final starPosition = index + 1;
        final isFilled = starPosition <= rateFromProvider;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.w),
          child: GestureDetector(
            onTap: () {
              onTap(starPosition);
            },
            child: isFilled
                ? Icon(Icons.star, size: size.sp, color: Color(0xFFFF5A00))
                : SvgWidget(
                    svg: AppImages.reviewStarIcon,
                    width: size.w,
                    height: size.h,
                  ),
          ),
        );
      }),
    );
  }
}
