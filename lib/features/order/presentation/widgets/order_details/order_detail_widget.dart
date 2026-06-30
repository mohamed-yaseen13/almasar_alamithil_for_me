import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderDetailWidget extends StatelessWidget {
  final Map<String, String> detail;
  final Color? color;
  final double? radiusTop;
  final double? radiusBottom;

  const OrderDetailWidget({
    super.key,
    required this.detail,
    this.color,
    this.radiusTop,
    this.radiusBottom,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: color?.withAlpha(20),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radiusTop ?? 0),
          topRight: Radius.circular(radiusTop ?? 0),
          bottomLeft: Radius.circular(radiusBottom ?? 0),
          bottomRight: Radius.circular(radiusBottom ?? 0),
        ),
        border: Border.all(color: Color(0xFFE2E2E5)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
        child: Row(
          children: [
            SvgWidget(svg: detail['icon'] ?? AppImages.ageIcon),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  detail['title'] ?? '',
                  style: context.text.bodyMedium!.copyWith(
                    fontSize: 12.sp,
                    color: color ?? Color(0xFF444650),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  detail['text'] ?? "",
                  style: context.text.bodyMedium!.copyWith(color: color),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
