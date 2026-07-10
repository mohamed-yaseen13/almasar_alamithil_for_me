import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentRowWidget extends StatelessWidget {
  final Map<String, dynamic> entity;
  final TextStyle? style;

  const PaymentRowWidget({super.key, required this.entity, this.style});

  static const _currencyToken = '{currency}';

  @override
  Widget build(BuildContext context) {
    final valueText = entity['value'] as String? ?? '';
    final valueStyle = style ?? entity['style'];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(entity['text'], style: entity['style']),
          _buildCurrencyValue(valueText, valueStyle),
        ],
      ),
    );
  }

  Widget _buildCurrencyValue(String valueText, TextStyle style) {
    final parts = valueText.split(_currencyToken);

    return Text.rich(
      TextSpan(
        style: style,
        children: [
          TextSpan(text: parts[0]),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: 2.w),
              child: SvgWidget(
                svg: AppImages.walletCurrencyIcon,
                height: style.fontSize,
                width: 12.h,
                color: style.color,
              ),
            ),
          ),
          if (parts.length > 1) TextSpan(text: parts[1]),
        ],
      ),
    );
  }
}
