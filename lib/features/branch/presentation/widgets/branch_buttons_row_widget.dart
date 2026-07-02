import 'package:almasar_alamithil/core/Theme/app_color.dart';
import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BranchButtonsRowWidget extends StatelessWidget {
  const BranchButtonsRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ButtonWidget(
          onTap: () {},
          text: 'get_directions',
          width: 142.w,
          height: 50.h,
          color: Colors.white,
          borderRadius: 20.r,
          borderColor: context.colors.primary,
          textStyle: context.text.headlineLarge!.copyWith(
            fontSize: 14.sp,
            color: context.colors.primary,
          ),
        ),
        Material(
          elevation: 5,
          shadowColor: context.colors.primary,
          borderRadius: BorderRadius.circular(20.r),
          child: ButtonWidget(
            onTap: () {},
            text: 'select_branch',
            width: 142.w,
            height: 50.h,
            borderRadius: 20.r,
            textStyle: context.text.headlineLarge!.copyWith(
              fontSize: 14.sp,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
