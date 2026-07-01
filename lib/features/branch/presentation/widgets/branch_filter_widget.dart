import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/branch/domain/entities/branch_filter_entity.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_filter_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BranchFilterWidget extends StatelessWidget {
  final BranchFilterEntity entity;

  const BranchFilterWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final branchFilterProvider = context.watch<BranchFilterProvider>();
    final isSelected = branchFilterProvider.isSelected(entity);

    return GestureDetector(
      onTap: () {
        branchFilterProvider.onSelect(entity);
      },
      child: Container(
        height: 38.h,
        decoration: BoxDecoration(
          color: isSelected ? context.colors.primary : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: !isSelected ? Border.all(color: Color(0xFFE5E7EB)) : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: context.colors.primary.withAlpha(20),
                    blurRadius: 6.r,
                    spreadRadius: -4,
                    offset: Offset(0.w, 4.h),
                  ),
                  BoxShadow(
                    color: context.colors.primary.withAlpha(20),
                    blurRadius: 15.r,
                    spreadRadius: -3,
                    offset: Offset(0.w, 10.h),
                  ),
                ]
              : [],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                LanguageProvider.translate('branch', entity.name),
                style: context.text.bodyMedium!.copyWith(
                  color: isSelected ? Colors.white : Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
