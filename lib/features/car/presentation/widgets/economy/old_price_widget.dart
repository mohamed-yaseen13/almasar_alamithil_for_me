import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OldPriceWidget extends StatelessWidget {
  final double oldPrice;

  const OldPriceWidget({super.key, required this.oldPrice});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 8.sp,
      color: Colors.white,
      decoration: TextDecoration.lineThrough,
      decorationColor: Colors.white,
    );
    return Positioned(
      top: 0,
      left: 0,
      child: Container(
        width: 60.w,
        height: 17.h,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadiusDirectional.only(
            topEnd: Radius.circular(14.r),
          ),
        ),
        child: Center(
          child: Text(
            '${oldPrice.toStringAsFixed(0)} ${LanguageProvider.translate('home', 'riyal')} ${LanguageProvider.translate('home', 'per_day')}',
            style: style,
          ),
        ),
      ),
    );
  }
}
