import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionWidget extends StatelessWidget {
  final String text;
  final Widget child;
  final double? borderRedius;
  final double? height;

  const SectionWidget({
    super.key,
    required this.text,
    required this.child,
    this.borderRedius,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('car', text),
          style: context.text.titleMedium!.copyWith(
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xFFEDEDF3), width: 1.w),
            borderRadius: BorderRadius.circular(borderRedius ?? 32.r),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Color(0xFF000000).withAlpha(20),
                blurRadius: 2.r,
                spreadRadius: 0,
                offset: Offset(0.w, 2.h),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 24.w),
            child: child,
          ),
        ),
      ],
    );
  }
}
