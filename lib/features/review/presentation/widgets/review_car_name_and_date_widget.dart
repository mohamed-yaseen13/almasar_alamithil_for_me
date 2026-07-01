import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/order_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewCarNameAndDateWidget extends StatelessWidget {
  final OrderDetailsEntity order;

  const ReviewCarNameAndDateWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('review', 'experience'),
          style: context.text.titleMedium!.copyWith(
            color: context.colors.primary,
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(order.reviewList.length, (index) {
            final entity = order.reviewList[index];
            return Row(
              children: [
                SvgWidget(svg: entity['icon'] ?? AppImages.ageIcon),
                SizedBox(width: 8.w),
                Text(entity['text'] ?? "", style: context.text.bodyMedium),
              ],
            );
          }),
        ),
      ],
    );
  }
}
