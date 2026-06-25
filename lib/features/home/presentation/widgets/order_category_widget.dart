import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/order_categories_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderCategoryWidget extends StatelessWidget {
  final OrderCategoryEntity entity;

  const OrderCategoryWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105.w,
      height: 96.h,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFAAAAAA)),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgWidget(svg: entity.icon),
            SizedBox(height: 8.h),
            Text(
              LanguageProvider.translate('home', entity.name),
              style: context.text.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
