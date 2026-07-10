import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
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
    final textStyle = context.text.bodyMedium!.copyWith(color: color);
    final rawText = detail['text'] ?? "";
    const currencyToken = 'ر.س';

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
                if (rawText.contains(currencyToken))
                  _buildCurrencyText(rawText, currencyToken, textStyle)
                else
                  Text(rawText, style: textStyle),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildCurrencyText(String rawText, String token, TextStyle style) {
  final parts = rawText.split(token);
  return Text.rich(
    TextSpan(
      style: style,
      children: [
        TextSpan(text: parts[0]),
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 2.w),
            child: SvgWidget(
              svg: AppImages.walletCurrencyIcon,
              height: 12.h,
              width: 10.w,
              color: Constants.globalContext().colors.primary,
            ),
          ),
        ),
        if (parts.length > 1) TextSpan(text: parts[1]),
      ],
    ),
  );
}
