import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/review/domain/entities/review_tab_entity.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_operations.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ReviewTabWidget extends StatelessWidget {
  final ReviewTabEntity entity;

  const ReviewTabWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReviewProvider>();

    return InkWell(
      onTap: () {
        provider.toggleTab(entity);
      },
      child: Container(
        height: 34.h,
        decoration: BoxDecoration(
          color: entity.isSelected ? context.colors.primary : Colors.white,
          border: Border.all(
            color: entity.isSelected
                ? context.colors.primary
                : Color(0xFFC4C6D2),
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(9999.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              LanguageProvider.translate('review', entity.name),
              style: context.text.bodyMedium!.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 12.sp,
                color: entity.isSelected ? Colors.white : Color(0xFF1A1C1E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
