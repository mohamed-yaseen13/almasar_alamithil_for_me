import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/questions/domain/entities/faq_category_entity.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/faq_categories_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class FaqCategoryWidget extends StatelessWidget {
  final FaqCategoryEntity entity;
  final Color color;
  final String icon;

  const FaqCategoryWidget({
    super.key,
    required this.entity,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FaqCategoriesProvider>();

    return InkWell(
      onTap: () {
        provider.onSelect(entity);
      },
      child: Container(
        width: 115.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: color,
        ),
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgWidget(svg: icon),
            SizedBox(height: 14.h),
            Text(
              LanguageProvider.translate('question', 'about'),
              style: context.text.bodyMedium!.copyWith(
                color: Color(0xFF616161),
              ),
            ),
            Text(
              entity.name,
              style: context.text.titleMedium!.copyWith(fontSize: 14.sp),
            ),
          ],
        ),
      ),
    );
  }
}
