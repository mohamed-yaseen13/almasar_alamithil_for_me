import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderConditionWidget extends StatelessWidget {
  final OrderConditionEntity condition;

  const OrderConditionWidget({super.key, required this.condition});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start  ,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 4.h),
          child: SvgWidget(svg: condition.icon),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            LanguageProvider.translate('car', condition.name),
            style: context.text.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class OrderConditionEntity {
  String icon;
  String name;

  OrderConditionEntity({required this.icon, required this.name});
}
