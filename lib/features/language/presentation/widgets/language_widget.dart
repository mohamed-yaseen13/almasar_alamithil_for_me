import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/checkbox_widget.dart';
import 'package:almasar_alamithil/features/language/domain/entities/language_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_selector_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LanguageWidget extends StatelessWidget {
  final LanguageEntity entity;

  const LanguageWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final languageSelectorProvider = context.watch<LanguageSelectorProvider>();
    final isSelected = languageSelectorProvider.isSelected(entity);

    return Container(
      width: double.infinity,
      height: 56.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Color(0xFFA1A4A7).withAlpha(25), width: 2.w),
      ),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: Text(
              entity.name,
              style: context.text.bodyMedium!.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          CheckBoxWidget(
            width: 20.w,
            height: 40.h,
            check: isSelected,
            onChange: (value) {
              languageSelectorProvider.onSelect(entity);
            },
          ),
        ],
      ),
    );
  }
}
