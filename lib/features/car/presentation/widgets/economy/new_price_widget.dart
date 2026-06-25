import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewPriceWidget extends StatelessWidget {
  final double newPrice;
  const NewPriceWidget({super.key, required this.newPrice});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 8.sp,
      color: Color(0xFF6F5100),
    );
    return Positioned(
      bottom: 4.h,
      left: 7.w,
      child: Container(
        width: 75.w,
        height: 18.h,
        decoration: BoxDecoration(
          color: Color(0xFFFCC340),
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${newPrice.toStringAsFixed(0)} ', style: style),
            Text(
              "${LanguageProvider.translate('home', 'riyal')} ",
              style: style,
            ),
            Text(LanguageProvider.translate('home', 'per_day'), style: style),
          ],
        ),
      ),
    );
  }
}
